import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';

/**
 * @typedef {Object} UpdateCustomerRequestBody
 * @property {string} [firstName] - Customer first name
 * @property {string} [lastName] - Customer last name
 * @property {string} [dateOfBirth] - Customer's date of birth (ISO date string)
 * @property {string} [gender] - Customer's gender
 * @property {string} [phone] - Customer's phone number
 * @property {string} [street] - Customer's street address
 * @property {string} [houseNumber] - Customer's house number
 * @property {string} [postalCode] - Customer's postal code
 * @property {string} [city] - Customer's city
 * @property {string} [country] - Customer's country
 * @property {string} [insuranceProvider] - Customer's health insurance provider
 * @property {string} [insuranceNumber] - Customer's insurance number
 * @property {string} [allergies] - Customer's known allergies
 * @property {string} [chronicConditions] - Customer's chronic health conditions
 * @property {string} [currentMedications] - Customer's current medications
 * @property {string} [emergencyContactName] - Name of customer's emergency contact
 * @property {string} [emergencyContactPhone] - Phone number of customer's emergency contact
 * @property {string} [preferredLanguage] - Customer's preferred language code (e.g., 'en', 'de')
 * @property {boolean} [marketingConsent] - Whether customer has consented to marketing communications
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
 * @typedef {Object} UpdateCustomerSuccessResponse
 * @property {boolean} success - Indicates successful update
 * @property {CustomerResponse} customer - Updated customer information
 */

/**
 * @typedef {Object} ErrorResponse
 * @property {string} error - Error message
 */

/**
 * PATCH /api/auth/customer
 *
 * Updates the authenticated customer's profile information.
 * Only the fields provided in the request body will be updated.
 * Requires authentication via session cookie.
 *
 * @param {NextRequest} request - The incoming request object
 * @returns {Promise<NextResponse<UpdateCustomerSuccessResponse | ErrorResponse>>} Response with updated customer data or error
 *
 * @example
 * // Request
 * PATCH /api/auth/customer
 * Content-Type: application/json
 * Cookie: session_token=abc123...
 * {
 *   "firstName": "John",
 *   "lastName": "Doe",
 *   "phone": "+49123456789",
 *   "city": "Berlin",
 *   "preferredLanguage": "de"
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
 *     "preferredLanguage": "de",
 *     "isAdmin": false
 *   }
 * }
 *
 * @example
 * // Error Response - Not authenticated (401)
 * {
 *   "error": "Not authenticated"
 * }
 *
 * @example
 * // Error Response - Server error (500)
 * {
 *   "error": "Update failed"
 * }
 *
 * @throws {401} Not authenticated - Session cookie missing or invalid
 * @throws {500} Server error during update process
 */
export async function PATCH(request: NextRequest) {
  try {
    const session = await getSessionFromCookie();

    if (!session) {
      return NextResponse.json(
        { error: 'Not authenticated' },
        { status: 401 }
      );
    }

    const body = await request.json();

    // Only allow updating specific fields
    const allowedFields = [
      'firstName',
      'lastName',
      'dateOfBirth',
      'gender',
      'phone',
      'street',
      'houseNumber',
      'postalCode',
      'city',
      'country',
      'insuranceProvider',
      'insuranceNumber',
      'allergies',
      'chronicConditions',
      'currentMedications',
      'emergencyContactName',
      'emergencyContactPhone',
      'preferredLanguage',
      'marketingConsent',
    ];

    const updateData: Record<string, unknown> = {};
    for (const field of allowedFields) {
      if (field in body) {
        updateData[field] = body[field];
      }
    }

    const customer = await prisma.customer.update({
      where: { id: session.customer.id },
      data: updateData,
    });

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
    console.error('Update customer error:', error);
    return NextResponse.json(
      { error: 'Update failed' },
      { status: 500 }
    );
  }
}
