export interface Conversation {
  id: string;
  customerId: string | null;
  sessionId: string;
  channel: 'chat' | 'voice';
  language: string;
  title: string | null;
  summary: string | null;
  status: 'active' | 'completed' | 'archived';
  startedAt: Date | string;
  endedAt: Date | string | null;
  lastMessageAt: Date | string;
  metadata: Record<string, unknown>;
}

export interface Message {
  id: string;
  conversationId: string;
  role: 'user' | 'assistant' | 'system';
  content: string;
  toolCalls: Record<string, unknown>[] | null;
  audioUrl: string | null;
  durationSeconds: number | null;
  createdAt: Date | string;
}
