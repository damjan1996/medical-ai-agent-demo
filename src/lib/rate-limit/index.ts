import { Ratelimit } from '@upstash/ratelimit';
import { NextRequest } from 'next/server';
import { RateLimitResult, RateLimitType } from './types';
import { getRateLimitConfig } from './config';

// In-memory storage for rate limiting
// Note: This is suitable for single-instance deployments
// For multi-instance deployments, use Upstash Redis instead
const cache = new Map();

// Cache for rate limiter instances
const limiters = new Map<string, Ratelimit>();

/**
 * Get or create a rate limiter instance for a specific type
 */
function getRateLimiter(type: RateLimitType): Ratelimit {
  const cached = limiters.get(type);
  if (cached) return cached;

  const config = getRateLimitConfig(type);

  const limiter = new Ratelimit({
    limiter: Ratelimit.slidingWindow(config.maxRequests, `${config.windowSeconds}s`),
    // @ts-ignore - Using in-memory storage for development
    ephemeralCache: cache,
  });

  limiters.set(type, limiter);
  return limiter;
}

/**
 * Extract IP address from Next.js request
 */
function getClientIp(request: NextRequest): string {
  // Check various headers for the real IP address
  const forwarded = request.headers.get('x-forwarded-for');
  if (forwarded) {
    // x-forwarded-for can contain multiple IPs, take the first one
    return forwarded.split(',')[0].trim();
  }

  const realIp = request.headers.get('x-real-ip');
  if (realIp) {
    return realIp.trim();
  }

  // Fallback to a default identifier for local development
  return 'unknown-ip';
}

/**
 * Apply rate limiting to a request
 *
 * @param request - Next.js request object
 * @param type - Type of rate limit to apply
 * @param identifier - Optional custom identifier (defaults to IP address)
 * @returns Rate limit result with success status and metadata
 *
 * @example
 * ```ts
 * const result = await rateLimit(request, 'auth');
 * if (!result.success) {
 *   return NextResponse.json(
 *     { error: 'Too many requests' },
 *     {
 *       status: 429,
 *       headers: { 'Retry-After': result.retryAfter?.toString() || '60' }
 *     }
 *   );
 * }
 * ```
 */
export async function rateLimit(
  request: NextRequest,
  type: RateLimitType,
  identifier?: string
): Promise<RateLimitResult> {
  const limiter = getRateLimiter(type);
  const config = getRateLimitConfig(type);

  // Use custom identifier or fall back to IP address
  const id = identifier || getClientIp(request);
  const key = `${config.identifier || type}:${id}`;

  try {
    const result = await limiter.limit(key);

    return {
      success: result.success,
      remaining: result.remaining,
      limit: result.limit,
      reset: result.reset,
      retryAfter: result.success ? undefined : Math.ceil((result.reset - Date.now()) / 1000),
    };
  } catch (error) {
    // If rate limiting fails (e.g., storage issue), allow the request
    // but log the error for monitoring
    if (process.env.NODE_ENV === 'development') {
      console.error('Rate limiting error:', error);
    }

    return {
      success: true,
      remaining: config.maxRequests,
      limit: config.maxRequests,
      reset: Date.now() + (config.windowSeconds * 1000),
    };
  }
}

/**
 * Create a standardized rate limit error response
 *
 * @param result - Rate limit result
 * @returns Response object with 429 status and Retry-After header
 *
 * @example
 * ```ts
 * const result = await rateLimit(request, 'auth');
 * if (!result.success) {
 *   return createRateLimitResponse(result);
 * }
 * ```
 */
export function createRateLimitResponse(result: RateLimitResult): Response {
  return new Response(
    JSON.stringify({
      error: 'Too many requests. Please try again later.',
      retryAfter: result.retryAfter,
    }),
    {
      status: 429,
      headers: {
        'Content-Type': 'application/json',
        'Retry-After': result.retryAfter?.toString() || '60',
        'X-RateLimit-Limit': result.limit.toString(),
        'X-RateLimit-Remaining': result.remaining.toString(),
        'X-RateLimit-Reset': new Date(result.reset).toISOString(),
      },
    }
  );
}
