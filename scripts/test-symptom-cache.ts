import {
  getSymptomsCache,
  getAllSymptoms,
  findSymptomByName,
  searchSymptoms,
  findSymptomsByCategory,
} from '../src/lib/cache/symptoms';
import { PrismaClient } from '@prisma/client';

const prisma = new PrismaClient({
  datasources: {
    db: {
      url: process.env.DIRECT_URL || process.env.DATABASE_URL,
    },
  },
});

interface TestResult {
  name: string;
  passed: boolean;
  error?: string;
  duration: number;
}

const results: TestResult[] = [];

async function test(name: string, fn: () => Promise<void>) {
  const start = Date.now();
  try {
    await fn();
    results.push({ name, passed: true, duration: Date.now() - start });
    console.log(`✅ ${name}`);
  } catch (error) {
    results.push({ name, passed: false, error: String(error), duration: Date.now() - start });
    console.log(`❌ ${name}: ${error}`);
  }
}

function assert(condition: boolean, message: string) {
  if (!condition) throw new Error(message);
}

async function main() {
  console.log('\n🧪 Testing Symptom Cache Functionality\n');
  console.log('='.repeat(50));

  // ============================================
  // CACHE LOADING TESTS
  // ============================================
  console.log('\n📦 CACHE LOADING TESTS\n');

  await test('CACHE: Load symptoms cache from database', async () => {
    const cache = await getSymptomsCache();
    assert(cache.size > 0, `Expected cache to have entries, got ${cache.size}`);
  });

  await test('CACHE: Get all symptoms', async () => {
    const symptoms = await getAllSymptoms();
    assert(symptoms.length >= 10, `Expected at least 10 symptoms, got ${symptoms.length}`);
    console.log(`   ℹ️  Loaded ${symptoms.length} symptoms`);
  });

  await test('CACHE: Cache entries have correct structure', async () => {
    const symptoms = await getAllSymptoms();
    const sample = symptoms[0];
    assert(sample.id !== undefined, 'Expected id field');
    assert(sample.name_en !== undefined, 'Expected name_en field');
    assert(sample.name_de !== undefined, 'Expected name_de field');
    assert(sample.name_he !== undefined, 'Expected name_he field');
    assert(sample.category !== undefined, 'Expected category field');
    assert(Array.isArray(sample.severity_levels), 'Expected severity_levels array');
    console.log(`   ℹ️  Sample symptom: ${sample.name_en} (${sample.category})`);
  });

  // ============================================
  // LOOKUP TESTS (MULTI-LANGUAGE)
  // ============================================
  console.log('\n🔍 LOOKUP TESTS (MULTI-LANGUAGE)\n');

  let testSymptom = '';

  await test('LOOKUP: Find symptom by English name', async () => {
    const symptoms = await getAllSymptoms();
    testSymptom = symptoms[0].name_en;
    const found = await findSymptomByName(testSymptom);
    assert(found !== null, `Failed to find symptom: ${testSymptom}`);
    assert(found!.name_en === testSymptom, 'Name mismatch');
    console.log(`   ℹ️  Found: ${found!.name_en}`);
  });

  await test('LOOKUP: Find symptom by German name', async () => {
    const symptoms = await getAllSymptoms();
    const germanName = symptoms[0].name_de;
    const found = await findSymptomByName(germanName);
    assert(found !== null, `Failed to find symptom by German name: ${germanName}`);
    assert(found!.name_de === germanName, 'German name mismatch');
    console.log(`   ℹ️  Found: ${found!.name_de} (German)`);
  });

  await test('LOOKUP: Find symptom by Hebrew name', async () => {
    const symptoms = await getAllSymptoms();
    const hebrewName = symptoms[0].name_he;
    const found = await findSymptomByName(hebrewName);
    assert(found !== null, `Failed to find symptom by Hebrew name: ${hebrewName}`);
    assert(found!.name_he === hebrewName, 'Hebrew name mismatch');
    console.log(`   ℹ️  Found: ${found!.name_he} (Hebrew)`);
  });

  await test('LOOKUP: Case-insensitive lookup', async () => {
    const found = await findSymptomByName(testSymptom.toUpperCase());
    assert(found !== null, 'Case-insensitive lookup failed');
    assert(found!.name_en === testSymptom, 'Name mismatch in case-insensitive lookup');
  });

  await test('LOOKUP: Partial match works', async () => {
    const symptoms = await getAllSymptoms();
    const fullName = symptoms[0].name_en;
    const partialName = fullName.split(' ')[0];
    if (partialName.length >= 3) {
      const found = await findSymptomByName(partialName);
      assert(found !== null, `Partial match failed for: ${partialName}`);
      console.log(`   ℹ️  Partial "${partialName}" matched: ${found!.name_en}`);
    }
  });

  await test('LOOKUP: Non-existent symptom returns null', async () => {
    const found = await findSymptomByName('NonExistentSymptomXYZ123');
    assert(found === null, 'Expected null for non-existent symptom');
  });

  // ============================================
  // SEARCH TESTS
  // ============================================
  console.log('\n🔎 SEARCH TESTS\n');

  await test('SEARCH: Search symptoms returns results', async () => {
    const symptoms = await getAllSymptoms();
    const searchTerm = symptoms[0].name_en.split(' ')[0];
    const results = await searchSymptoms(searchTerm);
    assert(results.length > 0, `Search for "${searchTerm}" returned no results`);
    console.log(`   ℹ️  Search "${searchTerm}" found ${results.length} results`);
  });

  await test('SEARCH: Search respects limit parameter', async () => {
    const symptoms = await getAllSymptoms();
    const searchTerm = symptoms[0].category;
    const results = await searchSymptoms(searchTerm, 3);
    assert(results.length <= 3, `Search returned ${results.length} results, expected max 3`);
  });

  await test('SEARCH: Search by category', async () => {
    const symptoms = await getAllSymptoms();
    const category = symptoms[0].category;
    const results = await findSymptomsByCategory(category);
    assert(results.length > 0, `Category search for "${category}" returned no results`);
    assert(results.every(s => s.category === category), 'Not all results match category');
    console.log(`   ℹ️  Category "${category}" has ${results.length} symptoms`);
  });

  // ============================================
  // PERFORMANCE TESTS
  // ============================================
  console.log('\n⚡ PERFORMANCE TESTS\n');

  await test('PERF: Cache hit is fast (< 10ms)', async () => {
    const start = Date.now();
    await getSymptomsCache();
    const duration = Date.now() - start;
    assert(duration < 10, `Cache hit took ${duration}ms, expected < 10ms`);
    console.log(`   ℹ️  Cache hit: ${duration}ms`);
  });

  await test('PERF: Lookup by name is fast (< 5ms)', async () => {
    const symptoms = await getAllSymptoms();
    const testName = symptoms[0].name_en;
    const start = Date.now();
    await findSymptomByName(testName);
    const duration = Date.now() - start;
    assert(duration < 5, `Lookup took ${duration}ms, expected < 5ms`);
    console.log(`   ℹ️  Lookup: ${duration}ms`);
  });

  await test('PERF: Concurrent cache access works correctly', async () => {
    const promises = Array(5).fill(0).map(() => getAllSymptoms());
    const results = await Promise.all(promises);
    assert(results.every(r => r.length === results[0].length), 'Concurrent access returned different results');
    console.log(`   ℹ️  5 concurrent requests all returned ${results[0].length} symptoms`);
  });

  // ============================================
  // SUMMARY
  // ============================================
  console.log('\n' + '='.repeat(50));
  console.log('\n📊 TEST SUMMARY\n');

  const passed = results.filter(r => r.passed).length;
  const failed = results.filter(r => !r.passed).length;
  const total = results.length;
  const avgDuration = Math.round(results.reduce((sum, r) => sum + r.duration, 0) / total);

  console.log(`Total Tests: ${total}`);
  console.log(`✅ Passed: ${passed}`);
  console.log(`❌ Failed: ${failed}`);
  console.log(`⏱️  Average Duration: ${avgDuration}ms`);

  if (failed > 0) {
    console.log('\n❌ FAILED TESTS:\n');
    results.filter(r => !r.passed).forEach(r => {
      console.log(`  • ${r.name}`);
      console.log(`    Error: ${r.error}`);
    });
  }

  console.log('\n' + '='.repeat(50) + '\n');

  // Cleanup
  await prisma.$disconnect();

  // Exit with appropriate code
  process.exit(failed > 0 ? 1 : 0);
}

main().catch(async error => {
  console.error('Fatal error:', error);
  await prisma.$disconnect();
  process.exit(1);
});
