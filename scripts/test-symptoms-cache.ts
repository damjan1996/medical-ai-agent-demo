import {
  getSymptomsCache,
  getAllSymptoms,
  findSymptomByName,
  findSymptomsByCategory,
  findSymptomsBySeverity,
  refreshSymptomCache,
} from '../src/lib/cache/symptoms';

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
  console.log('\n🧪 Testing Symptoms Cache\n');
  console.log('='.repeat(50));

  // ============================================
  // CACHE LOADING TESTS
  // ============================================
  console.log('\n📦 CACHE LOADING TESTS\n');

  await test('Load cache and verify symptom count > 0', async () => {
    const cache = await getSymptomsCache();
    assert(cache.size > 0, `Expected cache size > 0, got ${cache.size}`);
  });

  await test('Get all symptoms returns array with data', async () => {
    const symptoms = await getAllSymptoms();
    assert(symptoms.length > 0, `Expected symptoms.length > 0, got ${symptoms.length}`);
    assert(symptoms[0].id !== undefined, 'Expected symptom to have id');
    assert(symptoms[0].name_en !== undefined, 'Expected symptom to have name_en');
  });

  // ============================================
  // EXACT MATCH TESTS
  // ============================================
  console.log('\n🔍 EXACT MATCH TESTS\n');

  let testSymptom: any = null;

  await test('Find symptom by exact English name', async () => {
    const allSymptoms = await getAllSymptoms();
    assert(allSymptoms.length > 0, 'Need at least one symptom for testing');

    testSymptom = allSymptoms[0];
    const found = await findSymptomByName(testSymptom.name_en);
    assert(found !== null, `Expected to find symptom by English name: ${testSymptom.name_en}`);
    assert(found.id === testSymptom.id, 'Expected same symptom ID');
  });

  await test('Find symptom by exact German name', async () => {
    if (!testSymptom || !testSymptom.name_de) {
      const allSymptoms = await getAllSymptoms();
      testSymptom = allSymptoms.find(s => s.name_de);
      if (!testSymptom || !testSymptom.name_de) {
        throw new Error('No symptom with German name found for testing');
      }
    }

    const found = await findSymptomByName(testSymptom.name_de);
    assert(found !== null, `Expected to find symptom by German name: ${testSymptom.name_de}`);
    assert(found.id === testSymptom.id, 'Expected same symptom ID');
  });

  await test('Find symptom by exact Hebrew name', async () => {
    if (!testSymptom || !testSymptom.name_he) {
      const allSymptoms = await getAllSymptoms();
      testSymptom = allSymptoms.find(s => s.name_he);
      if (!testSymptom || !testSymptom.name_he) {
        throw new Error('No symptom with Hebrew name found for testing');
      }
    }

    const found = await findSymptomByName(testSymptom.name_he);
    assert(found !== null, `Expected to find symptom by Hebrew name: ${testSymptom.name_he}`);
    assert(found.id === testSymptom.id, 'Expected same symptom ID');
  });

  await test('Find symptom by ID', async () => {
    const allSymptoms = await getAllSymptoms();
    const testId = allSymptoms[0].id;

    const found = await findSymptomByName(testId);
    assert(found !== null, `Expected to find symptom by ID: ${testId}`);
    assert(found.id === testId, 'Expected same symptom ID');
  });

  // ============================================
  // PARTIAL MATCH TESTS
  // ============================================
  console.log('\n🔎 PARTIAL MATCH TESTS\n');

  await test('Find symptom by partial name match', async () => {
    const allSymptoms = await getAllSymptoms();
    const firstSymptom = allSymptoms[0];
    const partialName = firstSymptom.name_en.substring(0, Math.max(3, firstSymptom.name_en.length - 2));

    const found = await findSymptomByName(partialName);
    assert(found !== null, `Expected to find symptom with partial match: ${partialName}`);
  });

  await test('Return null for non-existent symptom', async () => {
    const found = await findSymptomByName('NonExistentSymptomXYZ123');
    assert(found === null, 'Expected null for non-existent symptom');
  });

  // ============================================
  // CATEGORY SEARCH TESTS
  // ============================================
  console.log('\n📂 CATEGORY SEARCH TESTS\n');

  await test('Find symptoms by category', async () => {
    const allSymptoms = await getAllSymptoms();

    // Get a category that exists
    const categoryToTest = allSymptoms[0].category;
    const found = await findSymptomsByCategory(categoryToTest);

    assert(found.length > 0, `Expected to find symptoms in category: ${categoryToTest}`);
    assert(found.every(s => s.category.toLowerCase() === categoryToTest.toLowerCase()), 'All symptoms should match the category');
  });

  await test('Return empty array for non-existent category', async () => {
    const found = await findSymptomsByCategory('NonExistentCategoryXYZ');
    assert(Array.isArray(found), 'Expected array result');
    assert(found.length === 0, 'Expected empty array for non-existent category');
  });

  // ============================================
  // SEVERITY SEARCH TESTS
  // ============================================
  console.log('\n⚠️  SEVERITY SEARCH TESTS\n');

  await test('Find symptoms by severity level', async () => {
    const allSymptoms = await getAllSymptoms();

    // Find a symptom with severity levels
    const symptomWithSeverity = allSymptoms.find(s => s.severity_levels && s.severity_levels.length > 0);
    if (!symptomWithSeverity || !symptomWithSeverity.severity_levels.length) {
      throw new Error('No symptom with severity levels found for testing');
    }

    const severityToTest = symptomWithSeverity.severity_levels[0];
    const found = await findSymptomsBySeverity(severityToTest);

    assert(found.length > 0, `Expected to find symptoms with severity: ${severityToTest}`);
    assert(
      found.every(s => s.severity_levels.some(l => l.toLowerCase() === severityToTest.toLowerCase())),
      'All symptoms should have the specified severity level'
    );
  });

  // ============================================
  // CACHE TTL & CONCURRENCY TESTS
  // ============================================
  console.log('\n⏱️  CACHE TTL & CONCURRENCY TESTS\n');

  await test('Verify cache has lastUpdated timestamp', async () => {
    await getSymptomsCache();
    const cache = (globalThis as any).symptomCache;
    assert(cache !== undefined, 'Expected cache to exist in globalThis');
    assert(cache.lastUpdated > 0, 'Expected lastUpdated timestamp to be set');
    assert(typeof cache.ttl === 'number', 'Expected ttl to be a number');
  });

  await test('Verify concurrent load handling', async () => {
    // Force cache invalidation
    const cache = (globalThis as any).symptomCache;
    const originalTimestamp = cache.lastUpdated;
    cache.lastUpdated = 0;

    // Make two concurrent requests
    const [result1, result2] = await Promise.all([
      getSymptomsCache(),
      getSymptomsCache(),
    ]);

    assert(result1.size > 0, 'Expected first result to have data');
    assert(result2.size > 0, 'Expected second result to have data');
    assert(result1.size === result2.size, 'Expected both results to have same size');

    // Verify only one load occurred
    const newTimestamp = cache.lastUpdated;
    assert(newTimestamp > originalTimestamp, 'Expected cache to be refreshed');
  });

  await test('Verify cache refresh', async () => {
    const cache = (globalThis as any).symptomCache;
    const beforeRefresh = cache.lastUpdated;

    // Wait a bit to ensure timestamp difference
    await new Promise(resolve => setTimeout(resolve, 10));

    await refreshSymptomCache();

    const afterRefresh = cache.lastUpdated;
    assert(afterRefresh > beforeRefresh, 'Expected lastUpdated to be newer after refresh');
  });

  await test('Verify cache persists in globalThis', async () => {
    await getSymptomsCache();
    const cache = (globalThis as any).symptomCache;

    assert(cache !== undefined, 'Expected cache to persist in globalThis');
    assert(cache.data instanceof Map, 'Expected cache.data to be a Map');
    assert(Array.isArray(cache.allSymptoms), 'Expected cache.allSymptoms to be an array');
  });

  // ============================================
  // SUMMARY
  // ============================================
  console.log('\n' + '='.repeat(50));
  console.log('\n📊 Test Summary\n');

  const passed = results.filter(r => r.passed).length;
  const failed = results.filter(r => !r.passed).length;
  const total = results.length;

  console.log(`Total: ${total}`);
  console.log(`Passed: ${passed} ✅`);
  console.log(`Failed: ${failed} ${failed > 0 ? '❌' : ''}`);

  if (failed > 0) {
    console.log('\n❌ Failed Tests:\n');
    results.filter(r => !r.passed).forEach(r => {
      console.log(`  • ${r.name}`);
      console.log(`    ${r.error}`);
    });
  }

  console.log('\n' + '='.repeat(50));

  // Exit with error code if any tests failed
  if (failed > 0) {
    process.exit(1);
  }
}

main().catch(error => {
  console.error('\n💥 Fatal error:', error);
  process.exit(1);
});
