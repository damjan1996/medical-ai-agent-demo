export interface RateLimitConfig {
  /**
   * Maximum number of requests allowed within the window
   */
  maxRequests: number;

  /**
   * Time window in seconds
   */
  windowSeconds: number;

  /**
   * Time window in milliseconds (for middleware/rate-limiter.ts)
   */
  windowMs?: number;

  /**
   * Identifier for this rate limit configuration
   */
  identifier: string;

  /**
   * Optional custom error message
   */
  message?: string;
}

export interface RateLimitResult {
  /**
   * Whether the request is allowed
   */
  success: boolean;

  /**
   * Remaining requests in the current window
   */
  remaining: number;

  /**
   * Maximum requests allowed
   */
  limit: number;

  /**
   * Timestamp when the rate limit resets (Unix timestamp in milliseconds)
   */
  reset: number;

  /**
   * Number of seconds to wait before retrying (only present when success is false)
   */
  retryAfter?: number;
}

export type RateLimitType = 'auth' | 'register' | 'verification' | 'chat' | 'api';
