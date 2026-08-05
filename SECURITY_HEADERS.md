# Security Headers Implementation

This document explains the security headers configuration for the AI Pharmacy Assistant application.

## Overview

Security headers are configured in three places to ensure comprehensive coverage across different deployment environments:

1. **next.config.mjs** - Static headers via async headers() function
2. **vercel.json** - Headers for Vercel deployments
3. **src/middleware.ts** - Runtime headers via Next.js middleware

## Headers Implemented

| Header | Value | Purpose |
|--------|-------|---------|
| X-Frame-Options | DENY | Prevents clickjacking attacks |
| X-Content-Type-Options | nosniff | Prevents MIME type sniffing |
| Strict-Transport-Security | max-age=31536000; includeSubDomains | Enforces HTTPS (production only) |
| Referrer-Policy | strict-origin-when-cross-origin | Controls referrer information leakage |
| Permissions-Policy | camera=(), microphone=(), geolocation=() | Restricts browser API access |
| Content-Security-Policy | [See details below] | Prevents XSS and injection attacks |

### Content Security Policy (CSP)

```
default-src 'self';
script-src 'self' 'unsafe-eval' 'unsafe-inline';
style-src 'self' 'unsafe-inline';
img-src 'self' data: blob: https:;
font-src 'self' data:;
connect-src 'self' https:;
frame-ancestors 'none';
base-uri 'self';
form-action 'self';
```

**Note:** `'unsafe-inline'` and `'unsafe-eval'` are currently required for Next.js functionality. Future versions should implement nonce-based CSP for improved security.

## Known Limitations

### App Router Middleware Limitations

According to [Next.js team discussion #58110](https://github.com/vercel/next.js/discussions/58110), **middleware's `response.headers.set()` does not work reliably for setting headers on page routes in the App Router** due to streaming responses.

This means:
- Headers set in middleware may not appear on page responses
- The headers() function in next.config.mjs is the primary method for static headers
- Vercel.json configuration ensures headers work in Vercel deployments

### Local Development

In local development environments, Next.js default headers (like `X-Frame-Options: SAMEORIGIN`) may override custom configurations. This is expected behavior and headers should work correctly when:
- Deployed to Vercel (uses vercel.json configuration)
- Running production builds (`npm run build && npm start`)
- Tested via Vercel preview deployments

## Verification

### Automated Verification

Run the verification script:

```bash
node scripts/verify-security-headers.js
```

**Note:** This script may fail in local development due to Next.js default headers. Verify headers in:
1. Vercel preview deployments
2. Production deployments
3. Browser DevTools Network tab on deployed environment

### Manual Verification

1. Deploy to Vercel or run production build
2. Open browser DevTools (F12)
3. Navigate to Network tab
4. Refresh the page
5. Click on the document request
6. Check Response Headers section

All security headers listed above should be present with correct values.

## Healthcare Compliance

These headers are critical for protecting Protected Health Information (PHI) in compliance with healthcare security requirements:

- **X-Frame-Options**: Prevents embedding in malicious iframes that could capture patient data
- **CSP**: Prevents XSS attacks that could exfiltrate patient information
- **HSTS**: Ensures all communication is encrypted via HTTPS
- **Permissions-Policy**: Prevents unauthorized access to device sensors

## References

- [Next.js Security Headers Documentation](https://nextjs.org/docs/app/api-reference/config/next-config-js/headers)
- [Next.js Middleware Documentation](https://nextjs.org/docs/app/building-your-application/routing/middleware)
- [OWASP Secure Headers Project](https://owasp.org/www-project-secure-headers/)
- [Content Security Policy Reference](https://content-security-policy.com/)
- [Next.js App Router Header Limitations Discussion](https://github.com/vercel/next.js/discussions/58110)
