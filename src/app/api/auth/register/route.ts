import { NextRequest, NextResponse } from 'next/server';
import { randomBytes } from 'crypto';
import { prisma } from '@/lib/db/prisma';
import { hashPassword } from '@/lib/auth/password';
import { createSession, setSessionCookie } from '@/lib/auth/session';
import { sendVerificationEmail } from '@/lib/email/brevo';
import { validatePasswordStrength } from '@/lib/auth/validation';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';

/**
 * @typedef {Object} RegisterRequestBody
 * @property {string} email - Customer email address
 * @property {string} password - Customer password
 * @property {string} [firstName] - Customer first name (optional)
 * @property {string} [lastName] - Customer last name (optional)
 * @property {string} [preferredLanguage] - Customer's preferred language code (e.g., 'en', 'de'), defaults to 'de'
 */

/**
 * @typedef {Object} RegisterCustomerResponse
 * @property {string} id - Customer unique identifier
 * @property {string} email - Customer email address
 * @property {string} firstName - Customer first name
 * @property {string} lastName - Customer last name
 * @property {string} preferredLanguage - Customer's preferred language code
 * @property {boolean} emailVerified - Whether the email has been verified (always false on registration)
 */

/**
 * @typedef {Object} RegisterSuccessResponse
 * @property {boolean} success - Indicates successful registration
 * @property {boolean} requiresVerification - Indicates that email verification is required
 * @property {RegisterCustomerResponse} customer - Customer information
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

/**
 * POST /api/auth/register
 *
 * Registers a new customer account, creates a session, and sends a verification email.
 * The customer is logged in immediately but must verify their email address.
 *
 * @param {NextRequest} request - The incoming request object
 * @returns {Promise<NextResponse<RegisterSuccessResponse | ErrorResponse>>} Response with customer data, session cookie, and verification status or error
 *
 * @example
 * // Request
 * POST /api/auth/register
 * Content-Type: application/json
 * {
 *   "email": "newcustomer@example.com",
 *   "password": "SecurePassword123",
 *   "firstName": "Jane",
 *   "lastName": "Smith",
 *   "preferredLanguage": "en"
 * }
 *
 * @example
 * // Success Response (200)
 * {
 *   "success": true,
 *   "requiresVerification": true,
 *   "customer": {
 *     "id": "cust_456",
 *     "email": "newcustomer@example.com",
 *     "firstName": "Jane",
 *     "lastName": "Smith",
 *     "preferredLanguage": "en",
 *     "emailVerified": false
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
 * // Error Response - Email already registered (409)
 * {
 *   "error": "Email already registered"
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Registration failed"
 * }
 *
 * @throws {400} Missing email or password
 * @throws {409} Email address already registered
 * @throws {500} Server error during registration process
 */
export async function POST(request: NextRequest) {
  // Rate limiting (5 requests/min) is applied by middleware before this handler is reached
  try {
    const body = await request.json();
    const { email, password, firstName, lastName, preferredLanguage } = body;

    if (!email || !password) {
      return NextResponse.json(
        { error: 'Email and password are required' },
        { status: 400 }
      );
    }

    // Validate password strength
    const passwordValidation = validatePasswordStrength(password);
    if (!passwordValidation.isValid) {
      return NextResponse.json(
        { error: passwordValidation.errors.join('. ') },
        { status: 400 }
      );
    }

    // Check if email already exists
    const existingCustomer = await prisma.customer.findUnique({
      where: { email: email.toLowerCase() },
    });

    if (existingCustomer) {
      return NextResponse.json(
        { error: 'Email already registered' },
        { status: 409 }
      );
    }

    // Create customer (without email verification)
    const passwordHash = hashPassword(password);
    const customer = await prisma.customer.create({
      data: {
        email: email.toLowerCase(),
        passwordHash,
        firstName,
        lastName,
        preferredLanguage: preferredLanguage || 'de',
        // emailVerifiedAt is null - user must verify email
      },
    });

    // Create verification token (valid for 24 hours)
    const verificationToken = randomBytes(32).toString('hex');
    await prisma.emailVerificationToken.create({
      data: {
        customerId: customer.id,
        token: verificationToken,
        expiresAt: new Date(Date.now() + 24 * 60 * 60 * 1000),
      },
    });

    // Send verification email (non-blocking)
    const language = preferredLanguage || 'de';
    sendVerificationEmail(
      customer.email,
      customer.firstName,
      verificationToken,
      language
    ).catch((err) => console.error('[Register] Email send error:', err));

    // Create session (user is logged in but not verified)
    const sessionToken = await createSession(customer.id);
    await setSessionCookie(sessionToken);

    return NextResponse.json({
      success: true,
      requiresVerification: true,
      customer: {
        id: customer.id,
        email: customer.email,
        firstName: customer.firstName,
        lastName: customer.lastName,
        preferredLanguage: customer.preferredLanguage,
        emailVerified: false,
      },
    });
  } catch (error) {
    console.error('Registration error:', error);
    return NextResponse.json(
      { error: 'Registration failed' },
      { status: 500 }
    );
  }
}
