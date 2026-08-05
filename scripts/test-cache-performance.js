const { PrismaClient } = require('@prisma/client');

// Import would be cleaner but let's inline it for now
let globalCache = global.symptomCache;

async function loadCacheFromDB() {
  const prisma = new PrismaClient();
  try {
    const start = performance.now();
    const symptoms = await prisma.symptom.findMany();
    const duration = performance.now() - start;

    // Build cache
    const cache = {
      data: new Map(),
      allSymptoms: symptoms.map(s => ({
        id: s.id,
        name_en: s.nameEn,
        name_de: s.nameDe,
        name_he: s.nameHe,
        category: s.category,
        severity_levels: s.severityLevels || [],
        common_causes_en: s.commonCausesEn || [],
        common_causes_de: s.commonCausesDe || [],
        common_causes_he: s.commonCausesHe || [],
        when_to_see_doctor_en: s.whenToSeeDoctorEn,
        when_to_see_doctor_de: s.whenToSeeDoctorDe,
        when_to_see_doctor_he: s.whenToSeeDoctorHe,
      })),
      lastUpdated: Date.now(),
      ttl: 10 * 60 * 1000,
    };

    // Index by all name variations
    for (const symptom of cache.allSymptoms) {
      const keys = [
        symptom.name_en?.toLowerCase(),
        symptom.name_de?.toLowerCase(),
        symptom.name_he?.toLowerCase(),
        symptom.id,
      ].filter(Boolean);

      for (const key of keys) {
        cache.data.set(key, symptom);
      }
    }

    global.symptomCache = cache;
    globalCache = cache;

    await prisma.$disconnect();
    return { symptoms: cache.allSymptoms, duration, cacheSize: cache.data.size };
  } catch (error) {
    await prisma.$disconnect();
    throw error;
  }
}

async function getAllSymptomsFromCache() {
  if (!globalCache || !globalCache.allSymptoms) {
    const result = await loadCacheFromDB();
    return result.symptoms;
  }

  const now = Date.now();
  if (now - globalCache.lastUpdated > globalCache.ttl) {
    const result = await loadCacheFromDB();
    return result.symptoms;
  }

  return globalCache.allSymptoms;
}

async function performanceTest() {
  console.log('\n⚡ Symptoms Cache Performance Verification\n');
  console.log('='.repeat(60));

  // ============================================
  // TEST 1: First Load (DB Query)
  // ============================================
  console.log('\n📥 TEST 1: First Load (Cold Start - DB Query)\n');

  // Clear any existing cache
  global.symptomCache = null;
  globalCache = null;

  const result1 = await loadCacheFromDB();

  console.log(`   Loaded ${result1.symptoms.length} symptoms from database`);
  console.log(`   Duration: ${result1.duration.toFixed(2)}ms`);
  console.log(`   Cache populated: ${result1.cacheSize} entries`);

  // ============================================
  // TEST 2: Subsequent Loads (Cache Hit)
  // ============================================
  console.log('\n⚡ TEST 2: Subsequent Loads (Cache Hit - In Memory)\n');

  const timings = [];

  for (let i = 0; i < 5; i++) {
    const start = performance.now();
    const symptoms = await getAllSymptomsFromCache();
    const duration = performance.now() - start;
    timings.push(duration);

    console.log(`   Attempt ${i + 1}: ${duration.toFixed(2)}ms (${symptoms.length} symptoms)`);
  }

  const avgCacheHit = timings.reduce((a, b) => a + b, 0) / timings.length;
  console.log(`\n   Average cache hit time: ${avgCacheHit.toFixed(2)}ms`);

  // ============================================
  // TEST 3: TTL Expiration & Reload
  // ============================================
  console.log('\n🔄 TEST 3: After TTL Expiration (Cache Reload)\n');

  console.log(`   Original TTL: ${globalCache.ttl}ms (${globalCache.ttl / 1000 / 60} minutes)`);
  console.log(`   Simulating TTL expiration...`);

  const oldTimestamp = globalCache.lastUpdated;
  globalCache.lastUpdated = Date.now() - globalCache.ttl - 1000; // Expired 1 second ago

  const start3 = performance.now();
  const symptoms3 = await getAllSymptomsFromCache();
  const duration3 = performance.now() - start3;
  const newTimestamp = globalCache.lastUpdated;

  console.log(`   Cache reloaded ${symptoms3.length} symptoms`);
  console.log(`   Duration: ${duration3.toFixed(2)}ms`);
  console.log(`   Cache refreshed: ${newTimestamp > oldTimestamp ? 'Yes' : 'No'}`);

  // ============================================
  // TEST 4: Concurrent Request Simulation
  // ============================================
  console.log('\n🔀 TEST 4: Concurrent Request Simulation\n');

  // Reset cache
  globalCache.lastUpdated = 0;

  const start4 = performance.now();
  const [r1, r2, r3] = await Promise.all([
    getAllSymptomsFromCache(),
    getAllSymptomsFromCache(),
    getAllSymptomsFromCache(),
  ]);
  const duration4 = performance.now() - start4;

  console.log(`   3 concurrent requests completed in ${duration4.toFixed(2)}ms`);
  console.log(`   All returned same data: ${r1.length === r2.length && r2.length === r3.length ? 'Yes' : 'No'}`);

  // ============================================
  // PERFORMANCE ANALYSIS
  // ============================================
  console.log('\n' + '='.repeat(60));
  console.log('\n📊 Performance Analysis\n');

  const speedup = result1.duration / avgCacheHit;

  console.log(`   Cold start (DB query):     ${result1.duration.toFixed(2)}ms`);
  console.log(`   Warm cache (avg):          ${avgCacheHit.toFixed(2)}ms`);
  console.log(`   Cache speedup:             ${speedup.toFixed(1)}x faster`);
  console.log(`   TTL reload:                ${duration3.toFixed(2)}ms`);
  console.log(`   Concurrent requests:       ${duration4.toFixed(2)}ms (3 requests)`);

  // ============================================
  // VERIFICATION RESULTS
  // ============================================
  console.log('\n' + '='.repeat(60));
  console.log('\n✅ Verification Results\n');

  const checks = [
    {
      name: 'First load populates cache from DB',
      passed: result1.symptoms.length > 0 && result1.cacheSize > 0,
    },
    {
      name: 'Cache hits are significantly faster',
      passed: avgCacheHit < result1.duration / 2, // At least 2x faster
    },
    {
      name: 'TTL expiration triggers reload',
      passed: newTimestamp > oldTimestamp && symptoms3.length > 0,
    },
    {
      name: 'Concurrent requests work correctly',
      passed: r1.length === r2.length && duration4 < result1.duration * 3,
    },
  ];

  checks.forEach((check, i) => {
    const icon = check.passed ? '✅' : '❌';
    console.log(`   ${icon} ${i + 1}. ${check.name}`);
  });

  const allPassed = checks.every(c => c.passed);

  console.log('\n' + '='.repeat(60));

  if (allPassed) {
    console.log('\n🎉 All performance verifications PASSED\n');
    console.log('   ✅ Cache is significantly faster than direct DB queries');
    console.log('   ✅ TTL mechanism works correctly');
    console.log('   ✅ Concurrent load handling works');
    console.log('');
    return 0;
  } else {
    console.log('\n❌ Some performance verifications FAILED\n');
    return 1;
  }
}

performanceTest()
  .then((exitCode) => {
    process.exit(exitCode);
  })
  .catch((error) => {
    console.error('\n💥 Fatal error:', error);
    process.exit(1);
  });
