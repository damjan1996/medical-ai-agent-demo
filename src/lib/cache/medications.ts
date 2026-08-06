/**
 * Medication Cache System
 *
 * This module provides a high-performance in-memory cache for medication data
 * to avoid expensive database queries on every request.
 *
 * Key Features:
 * - TTL-based caching: Data refreshes automatically after 10 minutes
 * - Hot reload survival: Uses globalThis to persist cache across Next.js hot reloads
 * - Concurrent load prevention: Multiple simultaneous requests share a single DB load
 * - Multi-language indexing: Supports lookups in English, German, and Hebrew
 * - O(1) lookups: Direct Map access for exact matches, O(n) for partial matches
 *
 * Performance: All exported functions serve from memory - no direct database queries.
 */
import prisma from '@/lib/db/prisma';
import { Medication, DrugInteraction } from '@prisma/client';

interface MedicationCache {
  data: Map<string, MedicationData>;
  allMedications: MedicationData[];
  interactions: DrugInteraction[];
  lastUpdated: number;
  ttl: number; // Time to live in ms
  isLoading: boolean;
  loadPromise: Promise<void> | null;
}

// Interface that matches both Prisma and legacy format
export interface MedicationData {
  id: string;
  name_en: string;
  name_de: string;
  name_he: string;
  active_ingredient_en: string;
  active_ingredient_de: string;
  active_ingredient_he: string;
  description_en: string | null;
  description_de: string | null;
  description_he: string | null;
  instructions_en: string | null;
  instructions_de: string | null;
  instructions_he: string | null;
  strength_mg: number | null;
  form: string | null;
  in_stock: boolean;
  stock_quantity: number;
  requires_prescription: boolean;
  price: number | null;
  category: string | null;
  symptom_keywords: string[];
  warnings: string[];
  side_effects: string[];
  max_daily_dose: string | null;
  age_restriction: number | null;
}

// ============================================================================
// Cache Initialization & Persistence
// ============================================================================

/**
 * Persist cache across module reloads in development (Next.js hot reload)
 *
 * During development, Next.js hot reloads can cause this module to re-execute.
 * Using globalThis ensures we don't lose the cached data and don't create
 * duplicate database connections or redundant cache loads.
 */
const globalForCache = globalThis as unknown as { medicationCache: MedicationCache | undefined };

/**
 * In-memory medication cache
 *
 * Structure:
 * - data: Map for O(1) lookups by name/ingredient in any language
 * - allMedications: Array for O(n) searches and iterations
 * - interactions: Preloaded drug interactions for safety checks
 * - lastUpdated: Timestamp for TTL invalidation
 * - ttl: Time-to-live of 10 minutes (600,000ms) before auto-refresh
 * - isLoading/loadPromise: Prevents concurrent database loads
 */
const cache: MedicationCache = globalForCache.medicationCache ?? {
  data: new Map(),
  allMedications: [],
  interactions: [],
  lastUpdated: 0,
  ttl: 10 * 60 * 1000, // 10 minutes - balances freshness with performance
  isLoading: false,
  loadPromise: null,
};

// Always cache to globalThis to survive hot reloads
globalForCache.medicationCache = cache;

// ============================================================================
// Internal Helpers
// ============================================================================

/**
 * Convert Prisma Medication model to our cache format
 *
 * Maps Prisma's camelCase fields to our snake_case interface for consistency
 * with legacy systems and API contracts.
 */
function toMedicationData(med: Medication): MedicationData {
  return {
    id: med.id,
    name_en: med.nameEn,
    name_de: med.nameDe,
    name_he: med.nameHe,
    active_ingredient_en: med.activeIngredientEn,
    active_ingredient_de: med.activeIngredientDe,
    active_ingredient_he: med.activeIngredientHe,
    description_en: med.descriptionEn,
    description_de: med.descriptionDe,
    description_he: med.descriptionHe,
    instructions_en: med.instructionsEn,
    instructions_de: med.instructionsDe,
    instructions_he: med.instructionsHe,
    strength_mg: med.strengthMg,
    form: med.form,
    in_stock: med.inStock,
    stock_quantity: med.stockQuantity,
    requires_prescription: med.requiresPrescription,
    price: med.price ? Number(med.price) : null,
    category: med.category,
    symptom_keywords: med.symptomKeywords || [],
    warnings: med.warnings || [],
    side_effects: med.sideEffects || [],
    max_daily_dose: med.maxDailyDose,
    age_restriction: med.ageRestriction,
  };
}

/**
 * Load all medication data from database into memory
 *
 * Multi-language indexing strategy:
 * - Creates Map entries for each medication using all name variations
 * - Languages: English (en), German (de), Hebrew (he)
 * - Indexed fields: name, active_ingredient, and ID
 * - All keys normalized to lowercase for case-insensitive matching
 *
 * This enables O(1) lookups regardless of which language the user queries in.
 * Example: "aspirin", "Aspirin", "Aspirin Bayer" all map to the same medication.
 */
async function loadCache(): Promise<void> {
  try {
    // Load medications and interactions in parallel for faster initial load
    const [medications, interactions] = await Promise.all([
      prisma.medication.findMany(),
      prisma.drugInteraction.findMany(),
    ]);

    // Build medication cache with multi-language indexing
    cache.data.clear();
    cache.allMedications = medications.map(toMedicationData);
    cache.interactions = interactions;

    // Create Map entries for all language variations of each medication.
    //
    // Indexed in three passes so that a product name always beats an active
    // ingredient. Many products share one ingredient ("Ibuprofen 200mg",
    // "Ibuprofen 600mg", "Ibuprofen Children Syrup" are all Ibuprofen), so a
    // single pass let the last-loaded product claim the key "ibuprofen" and
    // shadow the product actually named "Ibuprofen". That mis-resolution then
    // propagated into check_interactions, which looks interactions up by id and
    // so reported "no known interactions" for a pair that does interact.
    const indexIngredients = (med: MedicationData) => {
      const keys = [
        med.active_ingredient_en?.toLowerCase(),
        med.active_ingredient_de?.toLowerCase(),
        med.active_ingredient_he?.toLowerCase(),
      ].filter(Boolean) as string[];
      // First product wins, so the result stays stable across reloads.
      for (const key of keys) {
        if (!cache.data.has(key)) cache.data.set(key, med);
      }
    };

    const indexNames = (med: MedicationData) => {
      const keys = [
        med.name_en?.toLowerCase(),
        med.name_de?.toLowerCase(),
        med.name_he?.toLowerCase(),
      ].filter(Boolean) as string[];
      for (const key of keys) {
        cache.data.set(key, med);
      }
    };

    for (const med of cache.allMedications) indexIngredients(med);
    for (const med of cache.allMedications) indexNames(med);
    for (const med of cache.allMedications) cache.data.set(med.id, med);

    cache.lastUpdated = Date.now();
    console.log(`[Cache] Loaded: ${cache.allMedications.length} meds, ${interactions.length} interactions`);
  } catch (error) {
    console.error('Failed to refresh cache:', error);
    throw error;
  }
}

// ============================================================================
// Public API - All functions serve from in-memory cache (no DB queries)
// ============================================================================

/**
 * Get the medication cache Map (primary cache accessor)
 *
 * TTL Strategy:
 * - Cache is valid for 10 minutes (ttl = 600,000ms)
 * - After TTL expires, next request triggers a background refresh
 * - Stale data is served during refresh to maintain responsiveness
 *
 * Concurrent Load Prevention:
 * - If multiple requests arrive while cache is loading, they share the same Promise
 * - Prevents redundant database queries and race conditions
 * - Uses isLoading flag and loadPromise for coordination
 *
 * Performance: O(1) - Returns immediately if cache is valid
 */
export async function getMedicationsCache(): Promise<Map<string, MedicationData>> {
  const now = Date.now();

  // Return cached data if still valid (within TTL window)
  if (cache.data.size > 0 && now - cache.lastUpdated < cache.ttl) {
    return cache.data;
  }

  // Prevent multiple concurrent loads - wait for existing load to complete
  if (cache.isLoading && cache.loadPromise) {
    await cache.loadPromise;
    return cache.data;
  }

  // Initiate cache load and track with Promise
  cache.isLoading = true;
  cache.loadPromise = loadCache().finally(() => {
    cache.isLoading = false;
    cache.loadPromise = null;
  });

  await cache.loadPromise;
  return cache.data;
}

/**
 * Get all medications as an array
 *
 * Use case: Full list iteration, searches, filtering
 * Performance: O(1) - Direct array access from cache
 * Database queries: 0 - Serves from memory
 */
export async function getAllMedications(): Promise<MedicationData[]> {
  await getMedicationsCache();
  return cache.allMedications;
}

/**
 * Find medication by name in any language (English, German, Hebrew)
 *
 * Lookup strategy:
 * 1. Exact match: O(1) Map lookup (e.g., "aspirin" → direct hit)
 * 2. Partial match: O(n) array scan (e.g., "aspi" → finds "aspirin")
 *
 * Multi-language support: Searches all name fields automatically
 * Performance: Best case O(1), worst case O(n) where n = total medications
 * Database queries: 0 - Fully cached
 */
export async function findMedicationByName(name: string): Promise<MedicationData | null> {
  const medications = await getMedicationsCache();
  const normalizedName = name.toLowerCase().trim();

  // Try exact match first (O(1) via Map)
  if (medications.has(normalizedName)) {
    return medications.get(normalizedName)!;
  }

  // Fallback to partial match (O(n) but still from cache, no DB).
  // Keep the closest candidate rather than the first one scanned: a query for
  // "Ibuprofen" should land on "Ibuprofen", not on whichever of the dozen
  // Ibuprofen products happens to come first in the catalogue.
  const allMeds = await getAllMedications();
  let best: MedicationData | null = null;
  let bestLength = Infinity;

  for (const med of allMeds) {
    const names = [
      med.name_en?.toLowerCase(),
      med.name_de?.toLowerCase(),
      med.name_he?.toLowerCase(),
    ].filter(Boolean) as string[];

    for (const medName of names) {
      if (medName.includes(normalizedName) || normalizedName.includes(medName)) {
        if (medName.length < bestLength) {
          best = med;
          bestLength = medName.length;
        }
      }
    }
  }

  return best;
}

/**
 * Check medication stock availability by name
 *
 * Returns stock status with medication details
 * Performance: Same as findMedicationByName (O(1) best, O(n) worst)
 * Database queries: 0 - Fully cached
 */
export async function checkStockFast(name: string): Promise<{ found: boolean; inStock: boolean; name?: string; med?: MedicationData }> {
  const med = await findMedicationByName(name);

  if (!med) {
    return { found: false, inStock: false };
  }

  return {
    found: true,
    inStock: med.in_stock && med.stock_quantity > 0,
    name: med.name_de || med.name_en,
    med,
  };
}

/**
 * Search medications by partial text match across all languages
 *
 * Searched fields: name and active_ingredient in English, German, Hebrew
 * Performance: O(n) linear scan of all medications
 * Database queries: 0 - Fully cached
 * Optimization: Early termination once limit is reached
 */
export async function searchMedications(query: string, limit = 5): Promise<MedicationData[]> {
  const allMeds = await getAllMedications();
  const normalizedQuery = query.toLowerCase().trim();
  const results: MedicationData[] = [];

  for (const med of allMeds) {
    if (results.length >= limit) break;

    const searchableFields = [
      med.name_en,
      med.name_de,
      med.name_he,
      med.active_ingredient_en,
      med.active_ingredient_de,
      med.active_ingredient_he,
    ].filter(Boolean).map(s => s.toLowerCase());

    const matches = searchableFields.some(field =>
      field.includes(normalizedQuery) || normalizedQuery.includes(field)
    );

    if (matches) {
      results.push(med);
    }
  }

  return results;
}

/**
 * Find medications by symptom keyword
 *
 * Filters: Only returns medications that are in stock and don't require prescription
 * Performance: O(n × m) where n = medications, m = avg keywords per medication
 * Database queries: 0 - Fully cached
 */
export async function findBySymptom(symptom: string): Promise<MedicationData[]> {
  const allMeds = await getAllMedications();
  const normalizedSymptom = symptom.toLowerCase().trim();

  return allMeds.filter(med => {
    if (!med.symptom_keywords || !Array.isArray(med.symptom_keywords)) return false;
    return med.symptom_keywords.some(kw =>
      kw.toLowerCase().includes(normalizedSymptom) ||
      normalizedSymptom.includes(kw.toLowerCase())
    );
  }).filter(med => med.in_stock && !med.requires_prescription);
}

/**
 * Check for drug interactions between two medications
 *
 * Bidirectional check: Finds interaction regardless of medication order
 * Performance: O(k) where k = total interaction records (typically small)
 * Database queries: 0 - Interactions preloaded into cache
 */
export async function checkInteractionCached(
  medId1: string,
  medId2: string
): Promise<DrugInteraction | null> {
  await getMedicationsCache(); // Ensure cache and interactions are loaded

  return cache.interactions.find(
    i => (i.medication1Id === medId1 && i.medication2Id === medId2) ||
         (i.medication1Id === medId2 && i.medication2Id === medId1)
  ) || null;
}
