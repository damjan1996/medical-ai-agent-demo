import { NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';

export const dynamic = 'force-dynamic';

export async function GET() {
  try {
    // Verify user is authenticated and is admin
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (!session.customer.isAdmin) {
      return NextResponse.json({ error: 'Forbidden - Admin access required' }, { status: 403 });
    }

    // Fetch all customers
    const customers = await prisma.customer.findMany({
      select: {
        id: true,
        email: true,
        firstName: true,
        lastName: true,
        createdAt: true,
        lastLoginAt: true,
        isAdmin: true,
      },
      orderBy: { createdAt: 'desc' },
    });

    // Transform to expected format
    const formattedCustomers = customers.map((c) => ({
      id: c.id,
      email: c.email,
      first_name: c.firstName,
      last_name: c.lastName,
      created_at: c.createdAt,
      last_login_at: c.lastLoginAt,
      is_admin: c.isAdmin,
    }));

    return NextResponse.json({ customers: formattedCustomers });
  } catch (error) {
    console.error('Admin customers API error:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
