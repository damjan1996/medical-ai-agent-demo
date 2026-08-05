import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';

export const dynamic = 'force-dynamic';

export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const limit = parseInt(searchParams.get('limit') || '100');
    const offset = parseInt(searchParams.get('offset') || '0');
    const category = searchParams.get('category');
    const inStock = searchParams.get('inStock');

    // Verify user is authenticated and is admin
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (!session.customer.isAdmin) {
      return NextResponse.json({ error: 'Forbidden - Admin access required' }, { status: 403 });
    }

    // Build where clause
    const where: Record<string, unknown> = {};
    if (category) {
      where.category = category;
    }
    if (inStock !== null && inStock !== undefined) {
      where.inStock = inStock === 'true';
    }

    // Fetch medications from database
    const medications = await prisma.medication.findMany({
      where,
      orderBy: { nameEn: 'asc' },
      skip: offset,
      take: limit,
    });

    // Get total count for pagination
    const total = await prisma.medication.count({ where });

    return NextResponse.json({
      medications,
      total,
      limit,
      offset,
    });
  } catch (error) {
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
