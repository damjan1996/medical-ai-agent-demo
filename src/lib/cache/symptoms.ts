import prisma from '@/lib/db/prisma';
import { Symptom } from '@prisma/client';

interface SymptomCache {
  data: Map<string, SymptomData>;
  allSymptoms: SymptomData[];
  lastUpdated: number;
  ttl: number; // Time to live in ms
  isLoading: boolean;
  loadPromise: Promise<void> | null;
}

// Interface that matches both Prisma and legacy format
export interface SymptomData {
  id: string;
  name_en: string;
  name_de: string;
  name_he: string;
  category: string;
  severity_levels: string[];
  common_causes_en: string[];
  common_causes_de: string[];
  common_causes_he: string[];
  when_to_see_doctor_en: string | null;
  when_to_see_doctor_de: string | null;
  when_to_see_doctor_he: string | null;
}

// Use globalThis to persist cache across module reloads and contexts
const globalForCache = globalThis as unknown as { symptomCache: SymptomCache | undefined };

// In-memory cache - survives across requests and hot reloads
const cache: SymptomCache = globalForCache.symptomCache ?? {
  data: new Map(),
  allSymptoms: [],
  lastUpdated: 0,
  ttl: 10 * 60 * 1000, // 10 minutes
  isLoading: false,
  loadPromise: null,
};

// Persist to globalThis
globalForCache.symptomCache = cache;

// Convert Prisma Symptom to our cache format
function toSymptomData(symptom: Symptom): SymptomData {
  return {
    id: symptom.id,
    name_en: symptom.nameEn,
    name_de: symptom.nameDe,
    name_he: symptom.nameHe,
    category: symptom.category,
    severity_levels: symptom.severityLevels || [],
    common_causes_en: symptom.commonCausesEn || [],
    common_causes_de: symptom.commonCausesDe || [],
    common_causes_he: symptom.commonCausesHe || [],
    when_to_see_doctor_en: symptom.whenToSeeDoctorEn,
    when_to_see_doctor_de: symptom.whenToSeeDoctorDe,
    when_to_see_doctor_he: symptom.whenToSeeDoctorHe,
  };
}

async function loadCache(): Promise<void> {
  try {
    // Load symptoms from database
    const symptoms = await prisma.symptom.findMany();

    // Build symptom cache
    cache.data.clear();
    cache.allSymptoms = symptoms.map(toSymptomData);

    for (const symptom of cache.allSymptoms) {
      const keys = [
        symptom.name_en?.toLowerCase(),
        symptom.name_de?.toLowerCase(),
        symptom.name_he?.toLowerCase(),
        symptom.id,
      ].filter(Boolean) as string[];

      for (const key of keys) {
        cache.data.set(key, symptom);
      }
    }

    cache.lastUpdated = Date.now();
    console.log(`[Cache] Loaded: ${cache.allSymptoms.length} symptoms`);
  } catch (error) {
    console.error('Failed to refresh symptom cache:', error);
    throw error;
  }
}

export async function getSymptomsCache(): Promise<Map<string, SymptomData>> {
  const now = Date.now();

  // Return cached data if still valid
  if (cache.data.size > 0 && now - cache.lastUpdated < cache.ttl) {
    return cache.data;
  }

  // Prevent multiple concurrent loads
  if (cache.isLoading && cache.loadPromise) {
    await cache.loadPromise;
    return cache.data;
  }

  // Load cache
  cache.isLoading = true;
  cache.loadPromise = loadCache().finally(() => {
    cache.isLoading = false;
    cache.loadPromise = null;
  });

  await cache.loadPromise;
  return cache.data;
}

// Get all symptoms (for searches)
export async function getAllSymptoms(): Promise<SymptomData[]> {
  await getSymptomsCache();
  return cache.allSymptoms;
}

// Fast lookup by name (any language)
export async function findSymptomByName(name: string): Promise<SymptomData | null> {
  const symptoms = await getSymptomsCache();
  const normalizedName = name.toLowerCase().trim();

  // Direct lookup (O(1))
  if (symptoms.has(normalizedName)) {
    return symptoms.get(normalizedName)!;
  }

  // Partial match in cached data (still fast, no DB)
  const allSymptoms = await getAllSymptoms();
  for (const symptom of allSymptoms) {
    const names = [
      symptom.name_en?.toLowerCase(),
      symptom.name_de?.toLowerCase(),
      symptom.name_he?.toLowerCase(),
    ].filter(Boolean);

    for (const symptomName of names) {
      if (symptomName.includes(normalizedName) || normalizedName.includes(symptomName)) {
        return symptom;
      }
    }
  }

  return null;
}

// Search symptoms by query - fully from cache
export async function searchSymptoms(query: string, limit = 5): Promise<SymptomData[]> {
  const allSymptoms = await getAllSymptoms();
  const normalizedQuery = query.toLowerCase().trim();
  const results: SymptomData[] = [];

  for (const symptom of allSymptoms) {
    if (results.length >= limit) break;

    const searchableFields = [
      symptom.name_en,
      symptom.name_de,
      symptom.name_he,
    ].filter(Boolean).map(s => s.toLowerCase());

    const matches = searchableFields.some(field =>
      field.includes(normalizedQuery) || normalizedQuery.includes(field)
    );

    if (matches) {
      results.push(symptom);
    }
  }

  return results;
}

// Find symptoms by category - fully from cache
export async function findSymptomsByCategory(category: string): Promise<SymptomData[]> {
  const allSymptoms = await getAllSymptoms();
  const normalizedCategory = category.toLowerCase().trim();

  return allSymptoms.filter(symptom =>
    symptom.category?.toLowerCase() === normalizedCategory
  );
}

// Search symptoms by severity level
export async function findSymptomsBySeverity(severity: string): Promise<SymptomData[]> {
  const allSymptoms = await getAllSymptoms();
  const normalizedSeverity = severity.toLowerCase().trim();

  return allSymptoms.filter((symptom) =>
    symptom.severity_levels.some(
      (level) => level.toLowerCase() === normalizedSeverity
    )
  );
}

// Force cache refresh (useful for admin operations)
export async function refreshSymptomCache(): Promise<void> {
  cache.lastUpdated = 0; // Invalidate cache
  await getSymptomsCache();
}
