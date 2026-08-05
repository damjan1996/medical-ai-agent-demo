import { NextResponse } from 'next/server';
import { getSessionFromCookie } from '@/lib/auth/session';

export const runtime = 'nodejs';
export const preferredRegion = 'fra1';
export const dynamic = 'force-dynamic';

/**
 * @typedef {Object} CustomerSessionData
 * @property {string} id - Customer unique identifier
 * @property {string} email - Customer email address
 * @property {string} firstName - Customer first name
 * @property {string} lastName - Customer last name
 * @property {string} preferredLanguage - Customer's preferred language code (e.g., 'en', 'de')
 * @property {boolean} isAdmin - Whether the customer has admin privileges
 * @property {boolean} emailVerified - Whether the customer's email has been verified
 * @property {string|null} dateOfBirth - Customer's date of birth (ISO date string)
 * @property {string|null} gender - Customer's gender
 * @property {string|null} phone - Customer's phone number
 * @property {string|null} street - Customer's street address
 * @property {string|null} houseNumber - Customer's house number
 * @property {string|null} postalCode - Customer's postal code
 * @property {string|null} city - Customer's city
 * @property {string|null} country - Customer's country
 * @property {string|null} insuranceProvider - Customer's health insurance provider
 * @property {string|null} insuranceNumber - Customer's insurance number
 * @property {string|null} allergies - Customer's known allergies
 * @property {string|null} chronicConditions - Customer's chronic health conditions
 * @property {string|null} currentMedications - Customer's current medications
 * @property {string|null} emergencyContactName - Name of customer's emergency contact
 * @property {string|null} emergencyContactPhone - Phone number of customer's emergency contact
 * @property {boolean} marketingConsent - Whether customer has consented to marketing communications
 */

/**
 * @typedef {Object} SessionResponse
 * @property {CustomerSessionData|null} customer - Customer session data if authenticated, null otherwise
 */

/**
 * GET /api/auth/session
 *
 * Retrieves the current authenticated user's session information.
 * Returns customer data if a valid session exists, or null if not authenticated.
 * This endpoint does not require authentication and will gracefully return null for unauthenticated requests.
 *
 * @returns {Promise<NextResponse<SessionResponse>>} Response with current session data or null
 *
 * @example
 * // Request (authenticated)
 * GET /api/auth/session
 * Cookie: session_token=abc123...
 *
 * @example
 * // Success Response - Authenticated (200)
 * {
 *   "customer": {
 *     "id": "cust_123",
 *     "email": "customer@example.com",
 *     "firstName": "John",
 *     "lastName": "Doe",
 *     "preferredLanguage": "en",
 *     "isAdmin": false,
 *     "emailVerified": true,
 *     "dateOfBirth": "1990-01-15",
 *     "gender": "male",
 *     "phone": "+49123456789",
 *     "street": "Main Street",
 *     "houseNumber": "42",
 *     "postalCode": "10115",
 *     "city": "Berlin",
 *     "country": "Germany",
 *     "insuranceProvider": "TK",
 *     "insuranceNumber": "1234567890",
 *     "allergies": "Penicillin",
 *     "chronicConditions": null,
 *     "currentMedications": "Aspirin 100mg daily",
 *     "emergencyContactName": "Jane Doe",
 *     "emergencyContactPhone": "+49987654321",
 *     "marketingConsent": true
 *   }
 * }
 *
 * @example
 * // Success Response - Not authenticated (200)
 * {
 *   "customer": null
 * }
 *
 * @example
 * // Response - Session error (200)
 * // Note: Errors are caught and return null customer instead of error status
 * {
 *   "customer": null
 * }
 */
export async function GET() {
  try {
    const session = await getSessionFromCookie();

    if (!session) {
      return NextResponse.json({ customer: null });
    }

    const { customer } = session;

    return NextResponse.json({
      customer: {
        id: customer.id,
        email: customer.email,
        firstName: customer.firstName,
        lastName: customer.lastName,
        preferredLanguage: customer.preferredLanguage,
        isAdmin: customer.isAdmin,
        emailVerified: !!customer.emailVerifiedAt,
        dateOfBirth: customer.dateOfBirth,
        gender: customer.gender,
        phone: customer.phone,
        street: customer.street,
        houseNumber: customer.houseNumber,
        postalCode: customer.postalCode,
        city: customer.city,
        country: customer.country,
        insuranceProvider: customer.insuranceProvider,
        insuranceNumber: customer.insuranceNumber,
        allergies: customer.allergies,
        chronicConditions: customer.chronicConditions,
        currentMedications: customer.currentMedications,
        emergencyContactName: customer.emergencyContactName,
        emergencyContactPhone: customer.emergencyContactPhone,
        marketingConsent: customer.marketingConsent,
      },
    });
  } catch (error) {
    console.error('Session check error:', error);
    return NextResponse.json({ customer: null });
  }
}
