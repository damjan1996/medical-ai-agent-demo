import { createHash } from 'crypto';

interface AudioCacheEntry {
  audio: Buffer;
  contentType: string;
  timestamp: number;
}

interface AudioCache {
  data: Map<string, AudioCacheEntry>;
  ttl: number; // Time to live in ms
  isLoading: boolean;
}

// Use globalThis to persist cache across module reloads and contexts
const globalForCache = globalThis as unknown as { audioCache: AudioCache | undefined };

// In-memory cache - survives across requests and hot reloads
const cache: AudioCache = globalForCache.audioCache ?? {
  data: new Map(),
  ttl: 24 * 60 * 60 * 1000, // 24 hours
  isLoading: false,
};

// Persist to globalThis
globalForCache.audioCache = cache;

/**
 * Generate cache key from text, language, and voiceId
 * Uses SHA-256 hash for consistent, collision-resistant keys
 */
function generateCacheKey(text: string, language: string, voiceId?: string): string {
  const content = `${text}|${language}|${voiceId || 'default'}`;
  return createHash('sha256').update(content).digest('hex');
}

/**
 * Check if cache entry is still valid
 */
function isEntryValid(entry: AudioCacheEntry): boolean {
  const now = Date.now();
  return now - entry.timestamp < cache.ttl;
}

/**
 * Get cached audio for given text, language, and voiceId
 * Returns null if not found or expired
 */
export async function getAudioCache(
  text: string,
  language: string,
  voiceId?: string
): Promise<{ audio: Buffer; contentType: string } | null> {
  const key = generateCacheKey(text, language, voiceId);
  const entry = cache.data.get(key);

  if (!entry) {
    return null;
  }

  // Check if entry is still valid
  if (!isEntryValid(entry)) {
    cache.data.delete(key);
    return null;
  }

  return {
    audio: entry.audio,
    contentType: entry.contentType,
  };
}

/**
 * Store audio in cache
 */
export async function setAudioCache(
  text: string,
  language: string,
  audio: Buffer,
  contentType: string,
  voiceId?: string
): Promise<void> {
  const key = generateCacheKey(text, language, voiceId);

  cache.data.set(key, {
    audio,
    contentType,
    timestamp: Date.now(),
  });
}

/**
 * Clear expired entries from cache
 * Useful for periodic cleanup to free memory
 */
export function clearExpiredAudioCache(): number {
  let cleared = 0;
  const now = Date.now();

  for (const [key, entry] of cache.data.entries()) {
    if (now - entry.timestamp >= cache.ttl) {
      cache.data.delete(key);
      cleared++;
    }
  }

  if (cleared > 0) {
    console.log(`[Audio Cache] Cleared ${cleared} expired entries`);
  }

  return cleared;
}

/**
 * Get cache statistics
 */
export function getAudioCacheStats(): {
  size: number;
  ttl: number;
  oldestEntry: number | null;
} {
  let oldestTimestamp: number | null = null;

  for (const entry of cache.data.values()) {
    if (oldestTimestamp === null || entry.timestamp < oldestTimestamp) {
      oldestTimestamp = entry.timestamp;
    }
  }

  return {
    size: cache.data.size,
    ttl: cache.ttl,
    oldestEntry: oldestTimestamp,
  };
}

/**
 * Clear all cache entries
 * Useful for testing or manual cache invalidation
 */
export function clearAllAudioCache(): void {
  cache.data.clear();
  console.log('[Audio Cache] All entries cleared');
}
