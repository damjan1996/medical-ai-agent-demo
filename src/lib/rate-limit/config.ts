/**
 * Rate Limiter Configuration
 *
 * Defines rate limiting rules for different API endpoints to prevent
 * brute force attacks, credential stuffing, and API abuse.
 */

import { RateLimitConfig as TypesRateLimitConfig, RateLimitType } from './types';

/**
 * Extended rate limit config that supports both middleware (windowMs)
 * and index.ts (windowSeconds) implementations
 */
export interface RateLimitConfig {
  /**
   * Maximum number of requests allowed within the time window
   */
  maxRequests: number;

  /**
   * Time window in milliseconds (for middleware/rate-limiter.ts)
   */
  windowMs: number;

  /**
   * Time window in seconds (for index.ts with @upstash/ratelimit)
   */
  windowSeconds: number;

  /**
   * Optional identifier for this rate limit configuration
   */
  identifier: string;

  /**
   * Optional custom error message to return when rate limit is exceeded
   */
  message?: string;
}

/**
 * Rate limiting configurations for different endpoint types
 *
 * Auth endpoints: 5 requests per minute (strict)
 * Register: 3 requests per minute (very strict)
 * Verification: 5 requests per minute (strict)
 * Chat endpoint: 30 requests per minute (moderate - allows active conversation)
 * API default: 20 requests per minute (lenient)
 */
const RATE_LIMIT_CONFIGS: Record<RateLimitType, RateLimitConfig> = {
  auth: {
    maxRequests: 5,
    windowMs: 60 * 1000,
    windowSeconds: 60,
    identifier: 'auth',
    message: 'Too many authentication attempts. Please try again later.',
  },
  register: {
    maxRequests: 3,
    windowMs: 60 * 1000,
    windowSeconds: 60,
    identifier: 'register',
    message: 'Too many registration attempts. Please try again later.',
  },
  verification: {
    maxRequests: 5,
    windowMs: 60 * 1000,
    windowSeconds: 60,
    identifier: 'verification',
    message: 'Too many verification attempts. Please try again later.',
  },
  chat: {
    maxRequests: 30,
    windowMs: 60 * 1000,
    windowSeconds: 60,
    identifier: 'chat',
    message: 'Too many chat requests. Please wait a moment before trying again.',
  },
  api: {
    maxRequests: 20,
    windowMs: 60 * 1000,
    windowSeconds: 60,
    identifier: 'api',
    message: 'Too many requests. Please try again later.',
  },
};

/**
 * Get rate limit configuration for a specific type
 * @param type - The rate limit type
 * @returns Rate limit configuration
 */
export function getRateLimitConfig(type: RateLimitType): RateLimitConfig;

/**
 * Get rate limit configuration for a specific endpoint path
 * @param endpoint - The endpoint path (e.g., '/api/auth/login', '/api/chat')
 * @returns Rate limit configuration for the endpoint
 */
export function getRateLimitConfig(endpoint: string): RateLimitConfig;

export function getRateLimitConfig(typeOrEndpoint: RateLimitType | string): RateLimitConfig {
  // Check if it's a known type
  if (typeOrEndpoint in RATE_LIMIT_CONFIGS) {
    return RATE_LIMIT_CONFIGS[typeOrEndpoint as RateLimitType];
  }

  // Otherwise, treat it as an endpoint path
  const endpoint = typeOrEndpoint;

  // Authentication endpoints
  if (endpoint.includes('/api/auth/login')) {
    return RATE_LIMIT_CONFIGS.auth;
  }

  if (endpoint.includes('/api/auth/register')) {
    return RATE_LIMIT_CONFIGS.register;
  }

  if (endpoint.includes('/api/auth/verify') || endpoint.includes('/api/auth/resend')) {
    return RATE_LIMIT_CONFIGS.verification;
  }

  // Chat endpoint
  if (endpoint.includes('/api/chat')) {
    return RATE_LIMIT_CONFIGS.chat;
  }

  // Default for all other endpoints
  return RATE_LIMIT_CONFIGS.api;
}
