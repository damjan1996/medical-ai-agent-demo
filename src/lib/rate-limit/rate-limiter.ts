/**
 * In-Memory Rate Limiter with IP-based Tracking
 *
 * Tracks API requests by IP address and enforces rate limits to prevent
 * brute force attacks, credential stuffing, and API abuse.
 *
 * Uses globalThis pattern (similar to medications cache) to persist state
 * across module reloads and hot reloads in development.
 */

import { RateLimitConfig } from './config';

interface RateLimitEntry {
  /**
   * Array of timestamps (in ms) when requests were made
   */
  timestamps: number[];

  /**
   * Last time this entry was accessed (for cleanup)
   */
  lastAccessed: number;
}

interface RateLimitStore {
  /**
   * Map of IP addresses to their request history
   */
  data: Map<string, RateLimitEntry>;

  /**
   * Last time cleanup was performed
   */
  lastCleanup: number;

  /**
   * Cleanup interval in milliseconds (5 minutes)
   */
  cleanupInterval: number;
}

// Use globalThis to persist rate limiter across module reloads and contexts
const globalForRateLimit = globalThis as unknown as { rateLimitStore: RateLimitStore | undefined };

// In-memory store - survives across requests and hot reloads
const store: RateLimitStore = globalForRateLimit.rateLimitStore ?? {
  data: new Map(),
  lastCleanup: Date.now(),
  cleanupInterval: 5 * 60 * 1000, // 5 minutes
};

// Persist to globalThis
globalForRateLimit.rateLimitStore = store;

/**
 * Clean up old entries to prevent memory leaks
 * Removes entries that haven't been accessed in the last 10 minutes
 */
function cleanupOldEntries(): void {
  const now = Date.now();
  const maxAge = 10 * 60 * 1000; // 10 minutes

  // Only cleanup if enough time has passed
  if (now - store.lastCleanup < store.cleanupInterval) {
    return;
  }

  const entriesToDelete: string[] = [];

  for (const [ip, entry] of store.data.entries()) {
    if (now - entry.lastAccessed > maxAge) {
      entriesToDelete.push(ip);
    }
  }

  for (const ip of entriesToDelete) {
    store.data.delete(ip);
  }

  store.lastCleanup = now;

  if (entriesToDelete.length > 0) {
    console.log(`[RateLimit] Cleaned up ${entriesToDelete.length} old entries`);
  }
}

/**
 * Remove timestamps outside the current time window
 * @param timestamps - Array of request timestamps
 * @param windowMs - Time window in milliseconds
 * @returns Filtered array of timestamps within the window
 */
function filterTimestampsInWindow(timestamps: number[], windowMs: number): number[] {
  const now = Date.now();
  const windowStart = now - windowMs;
  return timestamps.filter(ts => ts > windowStart);
}

/**
 * Check if a request from the given IP should be rate limited
 * @param ip - Client IP address
 * @param config - Rate limit configuration
 * @returns Object indicating if request is allowed and retry information
 */
export function checkRateLimit(
  ip: string,
  config: RateLimitConfig
): { allowed: boolean; remaining: number; resetAt: Date } {
  const now = Date.now();

  // Perform periodic cleanup
  cleanupOldEntries();

  // Get or create entry for this IP
  let entry = store.data.get(ip);
  if (!entry) {
    entry = {
      timestamps: [],
      lastAccessed: now,
    };
    store.data.set(ip, entry);
  }

  // Update last accessed time
  entry.lastAccessed = now;

  // Filter timestamps to only include those within the current window
  entry.timestamps = filterTimestampsInWindow(entry.timestamps, config.windowMs);

  // Check if rate limit is exceeded
  const requestCount = entry.timestamps.length;
  const allowed = requestCount < config.maxRequests;

  // Calculate remaining requests
  const remaining = Math.max(0, config.maxRequests - requestCount);

  // Calculate reset time (oldest timestamp + window)
  let resetAt: Date;
  if (entry.timestamps.length > 0) {
    const oldestTimestamp = entry.timestamps[0];
    resetAt = new Date(oldestTimestamp + config.windowMs);
  } else {
    resetAt = new Date(now + config.windowMs);
  }

  // If allowed, record this request
  if (allowed) {
    entry.timestamps.push(now);
  }

  return {
    allowed,
    remaining,
    resetAt,
  };
}

/**
 * Reset rate limit for a specific IP (useful for testing or manual overrides)
 * @param ip - Client IP address to reset
 */
export function resetRateLimit(ip: string): void {
  store.data.delete(ip);
}

/**
 * Get current rate limit status for an IP without incrementing the counter
 * @param ip - Client IP address
 * @param config - Rate limit configuration
 * @returns Current rate limit status
 */
export function getRateLimitStatus(
  ip: string,
  config: RateLimitConfig
): { requestCount: number; remaining: number; resetAt: Date } {
  const now = Date.now();

  const entry = store.data.get(ip);
  if (!entry) {
    return {
      requestCount: 0,
      remaining: config.maxRequests,
      resetAt: new Date(now + config.windowMs),
    };
  }

  // Filter timestamps to only include those within the current window
  const validTimestamps = filterTimestampsInWindow(entry.timestamps, config.windowMs);
  const requestCount = validTimestamps.length;
  const remaining = Math.max(0, config.maxRequests - requestCount);

  let resetAt: Date;
  if (validTimestamps.length > 0) {
    const oldestTimestamp = validTimestamps[0];
    resetAt = new Date(oldestTimestamp + config.windowMs);
  } else {
    resetAt = new Date(now + config.windowMs);
  }

  return {
    requestCount,
    remaining,
    resetAt,
  };
}

/**
 * Clear all rate limit data (useful for testing)
 */
export function clearAllRateLimits(): void {
  store.data.clear();
  store.lastCleanup = Date.now();
}
