import { NextRequest, NextResponse } from 'next/server';
import createMiddleware from 'next-intl/middleware';
import { locales, defaultLocale } from './i18n/config';
import { checkRateLimit } from './lib/rate-limit/rate-limiter';
import { getRateLimitConfig } from './lib/rate-limit/config';

// Create i18n middleware
const i18nMiddleware = createMiddleware({
  locales,
  defaultLocale,
  localePrefix: 'always',
});

// Security headers configuration
function addSecurityHeaders(response: NextResponse) {
  response.headers.set('X-Frame-Options', 'DENY');
  response.headers.set('X-Content-Type-Options', 'nosniff');
  response.headers.set('Referrer-Policy', 'strict-origin-when-cross-origin');

  if (process.env.NODE_ENV === 'production') {
    response.headers.set('Strict-Transport-Security', 'max-age=31536000; includeSubDomains');
  }

  response.headers.set('Permissions-Policy', 'camera=(), microphone=(self), geolocation=()');

  response.headers.set(
    'Content-Security-Policy',
    "default-src 'self'; script-src 'self' 'unsafe-eval' 'unsafe-inline'; style-src 'self' 'unsafe-inline'; img-src 'self' data: blob: https:; font-src 'self' data:; connect-src 'self' https:; media-src 'self' blob:; frame-ancestors 'none'; base-uri 'self'; form-action 'self';"
  );
}

export default async function middleware(request: NextRequest) {
  const pathname = request.nextUrl.pathname;

  // Apply rate limiting to API routes
  if (pathname.startsWith('/api')) {
    // Extract client IP address
    const forwarded = request.headers.get('x-forwarded-for');
    const ip = forwarded ? forwarded.split(',')[0].trim() : request.ip || 'unknown';

    // Get rate limit config for this endpoint
    const config = getRateLimitConfig(pathname);

    // Check rate limit
    const { allowed, remaining, resetAt } = checkRateLimit(ip, config);

    // If rate limit exceeded, return 429 response
    if (!allowed) {
      const response = NextResponse.json(
        {
          error: config.message || 'Too many requests. Please try again later.',
          retryAfter: Math.ceil((resetAt.getTime() - Date.now()) / 1000),
        },
        {
          status: 429,
          headers: {
            'X-RateLimit-Limit': config.maxRequests.toString(),
            'X-RateLimit-Remaining': remaining.toString(),
            'X-RateLimit-Reset': resetAt.toISOString(),
            'Retry-After': Math.ceil((resetAt.getTime() - Date.now()) / 1000).toString(),
          },
        }
      );
      addSecurityHeaders(response);
      return response;
    }

    // Add rate limit headers to successful requests
    const response = NextResponse.next();
    response.headers.set('X-RateLimit-Limit', config.maxRequests.toString());
    response.headers.set('X-RateLimit-Remaining', remaining.toString());
    response.headers.set('X-RateLimit-Reset', resetAt.toISOString());
    addSecurityHeaders(response);
    return response;
  }

  // For non-API routes, continue to i18n middleware
  const response = i18nMiddleware(request);
  addSecurityHeaders(response);
  return response;
}

export const config = {
  matcher: ['/', '/(de|en|he)/:path*', '/api/:path*'],
};
