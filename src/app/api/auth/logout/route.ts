import { NextResponse } from 'next/server';
import { cookies } from 'next/headers';
import { deleteSession, clearSessionCookie } from '@/lib/auth/session';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';

/**
 * @typedef {Object} LogoutSuccessResponse
 * @property {boolean} success - Indicates successful logout
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

/**
 * POST /api/auth/logout
 *
 * Logs out the current user by deleting their session and clearing the session cookie.
 * No request body required. Works regardless of whether a valid session exists.
 *
 * @returns {Promise<NextResponse<LogoutSuccessResponse | ErrorResponse>>} Response indicating logout status
 *
 * @example
 * // Request
 * POST /api/auth/logout
 * Content-Type: application/json
 * Cookie: session_token=abc123...
 *
 * @example
 * // Success Response (200)
 * {
 *   "success": true
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Logout failed"
 * }
 *
 * @throws {500} Server error during logout process
 */
export async function POST() {
  try {
    const cookieStore = await cookies();
    const token = cookieStore.get('session_token')?.value;

    if (token) {
      await deleteSession(token);
    }

    await clearSessionCookie();

    return NextResponse.json({ success: true });
  } catch (error) {
    console.error('Logout error:', error);
    return NextResponse.json(
      { error: 'Logout failed' },
      { status: 500 }
    );
  }
}
