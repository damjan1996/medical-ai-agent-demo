import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';

/**
 * @typedef {Object} VerifySuccessResponse
 * @property {boolean} success - Indicates successful verification
 * @property {string} message - Success message
 * @property {boolean} [alreadyVerified] - Indicates if email was already verified (optional)
 */

/**
 * @typedef {Object} VerifyErrorResponse
 * @property {string} error - Error message
 * @property {boolean} [expired] - Indicates if the token has expired (optional)
 */

/**
 * GET /api/auth/verify
 *
 * Verifies a customer's email address using a verification token.
 * The token is sent to the customer's email during registration and is valid for 24 hours.
 * Once verified, the token is deleted and cannot be reused.
 *
 * @param {NextRequest} request - The incoming request object with token query parameter
 * @returns {Promise<NextResponse<VerifySuccessResponse | VerifyErrorResponse>>} Response indicating verification status or error
 *
 * @example
 * // Request
 * GET /api/auth/verify?token=abc123def456...
 *
 * @example
 * // Success Response - Email verified (200)
 * {
 *   "success": true,
 *   "message": "Email verified successfully"
 * }
 *
 * @example
 * // Success Response - Already verified (200)
 * {
 *   "success": true,
 *   "alreadyVerified": true,
 *   "message": "Email already verified"
 * }
 *
 * @example
 * // Error Response - Missing token (400)
 * {
 *   "error": "Verification token is required"
 * }
 *
 * @example
 * // Error Response - Invalid token (400)
 * {
 *   "error": "Invalid verification token"
 * }
 *
 * @example
 * // Error Response - Expired token (400)
 * {
 *   "error": "Verification token has expired",
 *   "expired": true
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Verification failed"
 * }
 *
 * @throws {400} Missing, invalid, or expired verification token
 * @throws {500} Server error during verification process
 */
export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const token = searchParams.get('token');

    if (!token) {
      return NextResponse.json(
        { error: 'Verification token is required' },
        { status: 400 }
      );
    }

    // Find the verification token
    const verificationToken = await prisma.emailVerificationToken.findUnique({
      where: { token },
      include: { customer: true },
    });

    if (!verificationToken) {
      return NextResponse.json(
        { error: 'Invalid verification token' },
        { status: 400 }
      );
    }

    // Check if token has expired
    if (verificationToken.expiresAt < new Date()) {
      // Delete expired token
      await prisma.emailVerificationToken.delete({
        where: { id: verificationToken.id },
      });

      return NextResponse.json(
        { error: 'Verification token has expired', expired: true },
        { status: 400 }
      );
    }

    // Check if already verified
    if (verificationToken.customer.emailVerifiedAt) {
      // Delete the token since it's no longer needed
      await prisma.emailVerificationToken.delete({
        where: { id: verificationToken.id },
      });

      return NextResponse.json({
        success: true,
        alreadyVerified: true,
        message: 'Email already verified',
      });
    }

    // Update customer as verified and delete the token
    await prisma.$transaction([
      prisma.customer.update({
        where: { id: verificationToken.customerId },
        data: { emailVerifiedAt: new Date() },
      }),
      prisma.emailVerificationToken.delete({
        where: { id: verificationToken.id },
      }),
    ]);

    return NextResponse.json({
      success: true,
      message: 'Email verified successfully',
    });
  } catch (error) {
    console.error('Verification error:', error);
    return NextResponse.json(
      { error: 'Verification failed' },
      { status: 500 }
    );
  }
}
