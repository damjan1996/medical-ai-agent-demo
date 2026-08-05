import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';

export const dynamic = 'force-dynamic';

export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const channel = searchParams.get('channel') as 'chat' | 'voice' | null;
    const language = searchParams.get('language');
    const limit = parseInt(searchParams.get('limit') || '50');
    const offset = parseInt(searchParams.get('offset') || '0');

    // Verify user is authenticated and is admin
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (!session.customer.isAdmin) {
      return NextResponse.json({ error: 'Forbidden - Admin access required' }, { status: 403 });
    }

    // Fetch conversations with messages
    const conversations = await prisma.conversation.findMany({
      where: {
        ...(channel && { channel }),
        ...(language && { language }),
      },
      include: {
        messages: {
          orderBy: { createdAt: 'asc' },
        },
      },
      orderBy: { lastMessageAt: 'desc' },
      skip: offset,
      take: limit,
    });

    // Transform data to match expected format
    const logs = conversations.map((conv) => ({
      id: conv.id,
      session_id: conv.sessionId,
      channel: conv.channel,
      language: conv.language,
      title: conv.title,
      messages: conv.messages.map((m) => ({
        role: m.role,
        content: m.content,
      })),
      tool_calls: conv.messages
        .filter((m) => m.toolCalls)
        .flatMap((m) => m.toolCalls as Record<string, unknown>[]),
      started_at: conv.startedAt,
      ended_at: conv.endedAt,
      metadata: conv.metadata,
    }));

    return NextResponse.json({
      logs,
      total: logs.length,
      limit,
      offset,
    });
  } catch (error) {
    console.error('Logs API error:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}

export async function DELETE(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url);
    const sessionId = searchParams.get('sessionId');

    if (!sessionId) {
      return NextResponse.json({ error: 'Session ID required' }, { status: 400 });
    }

    // Verify user is authenticated and is admin
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    if (!session.customer.isAdmin) {
      return NextResponse.json({ error: 'Forbidden - Admin access required' }, { status: 403 });
    }

    await prisma.conversation.deleteMany({
      where: { sessionId },
    });

    return NextResponse.json({ success: true });
  } catch (error) {
    console.error('Logs API error:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
