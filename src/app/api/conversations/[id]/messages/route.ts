import { NextRequest, NextResponse } from 'next/server';
import { prisma } from '@/lib/db/prisma';
import { getSessionFromCookie } from '@/lib/auth/session';

export async function GET(
  request: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    const { id } = await params;
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // Verify conversation belongs to user
    const conversation = await prisma.conversation.findFirst({
      where: {
        id,
        customerId: session.customer.id,
      },
    });

    if (!conversation) {
      return NextResponse.json({ error: 'Conversation not found' }, { status: 404 });
    }

    const messages = await prisma.message.findMany({
      where: { conversationId: id },
      orderBy: { createdAt: 'asc' },
    });

    return NextResponse.json({ messages });
  } catch (error) {
    console.error('Messages fetch error:', error);
    return NextResponse.json({ error: 'Failed to fetch messages' }, { status: 500 });
  }
}

export async function POST(
  request: NextRequest,
  { params }: { params: Promise<{ id: string }> }
) {
  try {
    const { id } = await params;
    const session = await getSessionFromCookie();
    if (!session) {
      return NextResponse.json({ error: 'Unauthorized' }, { status: 401 });
    }

    // Verify conversation belongs to user
    const conversation = await prisma.conversation.findFirst({
      where: {
        id,
        customerId: session.customer.id,
      },
    });

    if (!conversation) {
      return NextResponse.json({ error: 'Conversation not found' }, { status: 404 });
    }

    const body = await request.json();
    const { role, content, toolCalls } = body;

    const message = await prisma.message.create({
      data: {
        conversationId: id,
        role,
        content,
        toolCalls: toolCalls || null,
      },
    });

    // Update conversation title if first user message
    const messageCount = await prisma.message.count({
      where: { conversationId: id },
    });

    if (role === 'user' && messageCount === 1) {
      const title = content.slice(0, 50) + (content.length > 50 ? '...' : '');
      await prisma.conversation.update({
        where: { id },
        data: { title, lastMessageAt: new Date() },
      });
    } else {
      await prisma.conversation.update({
        where: { id },
        data: { lastMessageAt: new Date() },
      });
    }

    return NextResponse.json({ message });
  } catch (error) {
    console.error('Message create error:', error);
    return NextResponse.json({ error: 'Failed to create message' }, { status: 500 });
  }
}
