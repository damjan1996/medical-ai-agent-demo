import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { verifyPassword } from '@/lib/auth/password';
import { createSession, setSessionCookie } from '@/lib/auth/session';
import { rateLimit, createRateLimitResponse } from '@/lib/rate-limit';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';

/**
 * @typedef {Object} LoginRequestBody
 * @property {string} email - Customer email address
 * @property {string} password - Customer password
 */

/**
 * @typedef {Object} CustomerResponse
 * @property {string} id - Customer unique identifier
 * @property {string} email - Customer email address
 * @property {string} firstName - Customer first name
 * @property {string} lastName - Customer last name
 * @property {string} preferredLanguage - Customer's preferred language code (e.g., 'en', 'de')
 * @property {boolean} isAdmin - Whether the customer has admin privileges
 */

/**
 * @typedef {Object} LoginSuccessResponse
 * @property {boolean} success - Indicates successful login
 * @property {CustomerResponse} customer - Customer information
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

/**
 * POST /api/auth/login
 *
 * Authenticates a customer and creates a session.
 *
 * @param {NextRequest} request - The incoming request object
 * @returns {Promise<NextResponse<LoginSuccessResponse | ErrorResponse>>} Response with customer data and session cookie or error
 *
 * @example
 * // Request
 * POST /api/auth/login
 * Content-Type: application/json
 * {
 *   "email": "customer@example.com",
 *   "password": "SecurePassword123"
 * }
 *
 * @example
 * // Success Response (200)
 * {
 *   "success": true,
 *   "customer": {
 *     "id": "cust_123",
 *     "email": "customer@example.com",
 *     "firstName": "John",
 *     "lastName": "Doe",
 *     "preferredLanguage": "en",
 *     "isAdmin": false
 *   }
 * }
 *
 * @example
 * // Error Response - Missing credentials (400)
 * {
 *   "error": "Email and password are required"
 * }
 *
 * @example
 * // Error Response - Invalid credentials (401)
 * {
 *   "error": "Invalid email or password"
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Login failed"
 * }
 *
 * @throws {400} Missing email or password
 * @throws {401} Invalid email or password
 * @throws {500} Server error during login process
 */
export async function POST(request: NextRequest) {
  // Rate limiting (5 requests/min) is applied by middleware before this handler is reached
  try {
    // Apply rate limiting to prevent brute force attacks
    const rateLimitResult = await rateLimit(request, 'auth');
    if (!rateLimitResult.success) {
      return createRateLimitResponse(rateLimitResult);
    }

    const body = await request.json();
    const { email, password } = body;

    if (!email || !password) {
      return NextResponse.json(
        { error: 'Email and password are required' },
        { status: 400 }
      );
    }

    // Find customer
    const customer = await prisma.customer.findUnique({
      where: { email: email.toLowerCase() },
    });

    if (!customer) {
      return NextResponse.json(
        { error: 'Invalid email or password' },
        { status: 401 }
      );
    }

    // Verify password
    if (!verifyPassword(password, customer.passwordHash)) {
      return NextResponse.json(
        { error: 'Invalid email or password' },
        { status: 401 }
      );
    }

    // Update last login
    await prisma.customer.update({
      where: { id: customer.id },
      data: { lastLoginAt: new Date() },
    });

    // Create session
    const token = await createSession(customer.id);
    await setSessionCookie(token);

    return NextResponse.json({
      success: true,
      customer: {
        id: customer.id,
        email: customer.email,
        firstName: customer.firstName,
        lastName: customer.lastName,
        preferredLanguage: customer.preferredLanguage,
        isAdmin: customer.isAdmin,
      },
    });
  } catch (error) {
    return NextResponse.json(
      { error: 'Login failed' },
      { status: 500 }
    );
  }
}
