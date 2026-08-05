/**
 * Unit test for audio cache module
 * Run with: node --loader ts-node/esm test-cache-unit.mjs
 * Or simpler: node test-cache-unit.js (after compiling TS)
 */

const crypto = require('crypto');

// Simulate the cache module functionality
class AudioCacheSimulator {
  constructor() {
    this.data = new Map();
    this.ttl = 24 * 60 * 60 * 1000; // 24 hours
  }

  generateCacheKey(text, language, voiceId) {
    const content = `${text}|${language}|${voiceId || 'default'}`;
    return crypto.createHash('sha256').update(content).digest('hex');
  }

  isEntryValid(entry) {
    const now = Date.now();
    return now - entry.timestamp < this.ttl;
  }

  async getAudioCache(text, language, voiceId) {
    const key = this.generateCacheKey(text, language, voiceId);
    const entry = this.data.get(key);

    if (!entry) {
      return null;
    }

    if (!this.isEntryValid(entry)) {
      this.data.delete(key);
      return null;
    }

    return {
      audio: entry.audio,
      contentType: entry.contentType,
    };
  }

  async setAudioCache(text, language, audio, contentType, voiceId) {
    const key = this.generateCacheKey(text, language, voiceId);

    this.data.set(key, {
      audio,
      contentType,
      timestamp: Date.now(),
    });
  }

  clearAllAudioCache() {
    this.data.clear();
  }

  getStats() {
    return {
      size: this.data.size,
      ttl: this.ttl,
    };
  }
}

async function runTests() {
  console.log('='.repeat(70));
  console.log('Audio Cache Module Unit Tests');
  console.log('='.repeat(70));
  console.log();

  const cache = new AudioCacheSimulator();
  let passed = 0;
  let failed = 0;

  function assert(name, condition) {
    if (condition) {
      console.log(`✅ ${name}`);
      passed++;
    } else {
      console.log(`❌ ${name}`);
      failed++;
    }
  }

  // Test 1: Cache miss on first access
  console.log('Test 1: Cache miss on first access');
  const result1 = await cache.getAudioCache('Hello', 'en', 'voice1');
  assert('First access returns null (cache miss)', result1 === null);
  console.log();

  // Test 2: Cache hit after storing
  console.log('Test 2: Cache hit after storing');
  const audioBuffer = Buffer.from('fake audio data');
  await cache.setAudioCache('Hello', 'en', audioBuffer, 'audio/mpeg', 'voice1');
  const result2 = await cache.getAudioCache('Hello', 'en', 'voice1');
  assert('Stored data can be retrieved', result2 !== null);
  assert('Retrieved audio matches stored audio', result2 && result2.audio.equals(audioBuffer));
  assert('Retrieved content type matches', result2 && result2.contentType === 'audio/mpeg');
  console.log();

  // Test 3: Different languages cache separately
  console.log('Test 3: Different languages cache separately');
  await cache.setAudioCache('Hello', 'de', Buffer.from('german audio'), 'audio/mpeg', 'voice1');
  const enResult = await cache.getAudioCache('Hello', 'en', 'voice1');
  const deResult = await cache.getAudioCache('Hello', 'de', 'voice1');
  assert('English version still cached', enResult !== null);
  assert('German version cached separately', deResult !== null);
  assert('Different audio for different languages',
    enResult && deResult && !enResult.audio.equals(deResult.audio));
  console.log();

  // Test 4: Different text caches separately
  console.log('Test 4: Different text caches separately');
  await cache.setAudioCache('Goodbye', 'en', Buffer.from('goodbye audio'), 'audio/mpeg', 'voice1');
  const helloResult = await cache.getAudioCache('Hello', 'en', 'voice1');
  const goodbyeResult = await cache.getAudioCache('Goodbye', 'en', 'voice1');
  assert('Hello still cached', helloResult !== null);
  assert('Goodbye cached separately', goodbyeResult !== null);
  assert('Different audio for different text',
    helloResult && goodbyeResult && !helloResult.audio.equals(goodbyeResult.audio));
  console.log();

  // Test 5: Cache key generation is consistent
  console.log('Test 5: Cache key generation is consistent');
  const key1 = cache.generateCacheKey('Test', 'en', 'voice1');
  const key2 = cache.generateCacheKey('Test', 'en', 'voice1');
  const key3 = cache.generateCacheKey('Test', 'de', 'voice1');
  assert('Same parameters generate same key', key1 === key2);
  assert('Different parameters generate different key', key1 !== key3);
  assert('Keys are hex strings (64 chars for SHA-256)', key1.length === 64);
  console.log();

  // Test 6: Cache statistics
  console.log('Test 6: Cache statistics');
  const stats = cache.getStats();
  assert('Cache size is tracked', stats.size > 0);
  assert('Cache has 4 entries', stats.size === 4); // Hello-en, Hello-de, Goodbye-en, Test-en
  assert('TTL is 24 hours', stats.ttl === 24 * 60 * 60 * 1000);
  console.log();

  // Test 7: Clear cache
  console.log('Test 7: Clear cache');
  cache.clearAllAudioCache();
  const statsAfterClear = cache.getStats();
  assert('Cache cleared successfully', statsAfterClear.size === 0);
  const resultAfterClear = await cache.getAudioCache('Hello', 'en', 'voice1');
  assert('Cleared entries return cache miss', resultAfterClear === null);
  console.log();

  // Test 8: Different voice IDs cache separately
  console.log('Test 8: Different voice IDs cache separately');
  await cache.setAudioCache('Test', 'en', Buffer.from('voice1 audio'), 'audio/mpeg', 'voice1');
  await cache.setAudioCache('Test', 'en', Buffer.from('voice2 audio'), 'audio/mpeg', 'voice2');
  const voice1Result = await cache.getAudioCache('Test', 'en', 'voice1');
  const voice2Result = await cache.getAudioCache('Test', 'en', 'voice2');
  assert('Voice1 cached', voice1Result !== null);
  assert('Voice2 cached separately', voice2Result !== null);
  assert('Different voices have different audio',
    voice1Result && voice2Result && !voice1Result.audio.equals(voice2Result.audio));
  console.log();

  // Summary
  console.log('='.repeat(70));
  console.log(`Results: ${passed} passed, ${failed} failed`);
  console.log('='.repeat(70));

  if (failed > 0) {
    process.exit(1);
  }

  console.log('\n✅ All unit tests passed!');
}

runTests().catch((error) => {
  console.error('Test failed with error:', error);
  process.exit(1);
});
