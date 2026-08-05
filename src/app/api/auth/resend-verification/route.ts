import { NextRequest, NextResponse } from 'next/server';
import { randomBytes } from 'crypto';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';
import { sendVerificationEmail } from '@/lib/email/brevo';
import { rateLimit, createRateLimitResponse } from '@/lib/rate-limit';

/**
 * @typedef {Object} ResendVerificationSuccessResponse
 * @property {boolean} success - Indicates successful email send
 * @property {string} message - Success message
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

/**
 * POST /api/auth/resend-verification
 *
 * Resends the email verification link to the authenticated customer.
 * Creates a new verification token (valid for 24 hours) and sends it via email.
 * Requires an active session and only works for customers with unverified emails.
 *
 * @param {NextRequest} request - The incoming request object
 * @returns {Promise<NextResponse<ResendVerificationSuccessResponse | ErrorResponse>>} Response indicating success or error
 *
 * @example
 * // Request (no body required, uses session)
 * POST /api/auth/resend-verification
 * Content-Type: application/json
 *
 * @example
 * // Success Response (200)
 * {
 *   "success": true,
 *   "message": "Verification email sent"
 * }
 *
 * @example
 * // Error Response - Not authenticated (401)
 * {
 *   "error": "Not authenticated"
 * }
 *
 * @example
 * // Error Response - Email already verified (400)
 * {
 *   "error": "Email already verified"
 * }
 *
 * @example
 * // Error Response - Email send failure (500)
 * {
 *   "error": "Failed to send verification email"
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Failed to resend verification email"
 * }
 *
 * @throws {401} Not authenticated - No valid session found
 * @throws {400} Email already verified - Customer email is already verified
 * @throws {500} Failed to send verification email or server error
 */
export async function POST(request: NextRequest) {
  try {
    // Apply rate limiting to prevent email spam
    const rateLimitResult = await rateLimit(request, 'verification');
    if (!rateLimitResult.success) {
      return createRateLimitResponse(rateLimitResult);
    }

    // Get the current session
    const session = await getSessionFromCookie();

    if (!session) {
      return NextResponse.json(
        { error: 'Not authenticated' },
        { status: 401 }
      );
    }

    const customer = session.customer;

    // Check if already verified
    if (customer.emailVerifiedAt) {
      return NextResponse.json(
        { error: 'Email already verified' },
        { status: 400 }
      );
    }

    // Delete any existing verification tokens for this customer
    await prisma.emailVerificationToken.deleteMany({
      where: { customerId: customer.id },
    });

    // Create new verification token (valid for 24 hours)
    const verificationToken = randomBytes(32).toString('hex');
    await prisma.emailVerificationToken.create({
      data: {
        customerId: customer.id,
        token: verificationToken,
        expiresAt: new Date(Date.now() + 24 * 60 * 60 * 1000),
      },
    });

    // Send verification email
    const language = customer.preferredLanguage || 'de';
    const emailSent = await sendVerificationEmail(
      customer.email,
      customer.firstName,
      verificationToken,
      language
    );

    if (!emailSent) {
      return NextResponse.json(
        { error: 'Failed to send verification email' },
        { status: 500 }
      );
    }

    return NextResponse.json({
      success: true,
      message: 'Verification email sent',
    });
  } catch (error) {
    return NextResponse.json(
      { error: 'Failed to resend verification email' },
      { status: 500 }
    );
  }
}
