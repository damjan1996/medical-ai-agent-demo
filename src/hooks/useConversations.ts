'use client';

import { useState, useEffect, useCallback } from 'react';
import { useAuth } from '@/contexts/AuthContext';
import { Conversation, Message } from '@/types/conversation';

interface UseConversationsOptions {
  channel: 'chat' | 'voice';
}

export function useConversations({ channel }: UseConversationsOptions) {
  const { customer } = useAuth();
  const [conversations, setConversations] = useState<Conversation[]>([]);
  const [currentConversation, setCurrentConversation] = useState<Conversation | null>(null);
  const [messages, setMessages] = useState<Message[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  // Fetch conversations
  const fetchConversations = useCallback(async () => {
    if (!customer) {
      setConversations([]);
      setIsLoading(false);
      return;
    }

    try {
      const response = await fetch(`/api/conversations?channel=${channel}`);
      const data = await response.json();
      setConversations(data.conversations || []);
    } catch (error) {
      console.error('Error fetching conversations:', error);
    } finally {
      setIsLoading(false);
    }
  }, [customer, channel]);

  // Fetch messages for a conversation
  const fetchMessages = useCallback(async (conversationId: string) => {
    try {
      const response = await fetch(`/api/conversations/${conversationId}/messages`);
      const data = await response.json();
      setMessages(data.messages || []);
    } catch (error) {
      console.error('Error fetching messages:', error);
    }
  }, []);

  // Create new conversation
  const createConversation = useCallback(async (sessionId: string, language: string) => {
    if (!customer) {
      console.log('[useConversations] No customer, cannot create conversation');
      return null;
    }

    console.log('[useConversations] Creating conversation for customer:', customer.id);

    try {
      const response = await fetch('/api/conversations', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ sessionId, channel, language }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.error || 'Failed to create conversation');
      }

      console.log('[useConversations] Conversation created:', data.conversation.id);
      setConversations((prev) => [data.conversation, ...prev]);
      setCurrentConversation(data.conversation);
      setMessages([]);

      return data.conversation;
    } catch (error) {
      console.error('[useConversations] Error creating conversation:', error);
      return null;
    }
  }, [customer, channel]);

  // Select conversation
  const selectConversation = useCallback(async (conversation: Conversation) => {
    setCurrentConversation(conversation);
    await fetchMessages(conversation.id);
  }, [fetchMessages]);

  // Add message to current conversation
  const addMessage = useCallback(async (
    role: 'user' | 'assistant',
    content: string,
    toolCalls?: Record<string, unknown>[],
    conversationId?: string
  ) => {
    const targetConversationId = conversationId || currentConversation?.id;
    if (!targetConversationId) {
      console.log('[useConversations] No conversation ID, cannot add message');
      return null;
    }

    console.log('[useConversations] Adding message to conversation:', targetConversationId, 'role:', role);

    try {
      const response = await fetch(`/api/conversations/${targetConversationId}/messages`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ role, content, toolCalls }),
      });

      const data = await response.json();

      if (!response.ok) {
        throw new Error(data.error || 'Failed to add message');
      }

      console.log('[useConversations] Message added:', data.message.id);
      setMessages((prev) => [...prev, data.message]);

      // Update conversation title if it's the first user message
      if (role === 'user' && messages.length === 0) {
        const title = content.slice(0, 50) + (content.length > 50 ? '...' : '');
        setCurrentConversation((prev) => prev ? { ...prev, title } : null);
        setConversations((prev) =>
          prev.map((c) => (c.id === targetConversationId ? { ...c, title } : c))
        );
      }

      return data.message;
    } catch (error) {
      console.error('Error adding message:', error);
      return null;
    }
  }, [currentConversation, messages.length]);

  // Delete conversation
  const deleteConversation = useCallback(async (conversationId: string) => {
    try {
      const response = await fetch(`/api/conversations?id=${conversationId}`, {
        method: 'DELETE',
      });

      if (!response.ok) {
        throw new Error('Failed to delete conversation');
      }

      setConversations((prev) => prev.filter((c) => c.id !== conversationId));

      if (currentConversation?.id === conversationId) {
        setCurrentConversation(null);
        setMessages([]);
      }
    } catch (error) {
      console.error('Error deleting conversation:', error);
    }
  }, [currentConversation]);

  // Clear current conversation
  const clearCurrentConversation = useCallback(() => {
    setCurrentConversation(null);
    setMessages([]);
  }, []);

  // Group conversations by date
  const groupedConversations = useCallback(() => {
    const today = new Date();
    today.setHours(0, 0, 0, 0);

    const yesterday = new Date(today);
    yesterday.setDate(yesterday.getDate() - 1);

    const weekAgo = new Date(today);
    weekAgo.setDate(weekAgo.getDate() - 7);

    const groups: {
      today: Conversation[];
      yesterday: Conversation[];
      previous7Days: Conversation[];
      older: Conversation[];
    } = {
      today: [],
      yesterday: [],
      previous7Days: [],
      older: [],
    };

    conversations.forEach((conv) => {
      const date = new Date(conv.lastMessageAt);
      date.setHours(0, 0, 0, 0);

      if (date.getTime() === today.getTime()) {
        groups.today.push(conv);
      } else if (date.getTime() === yesterday.getTime()) {
        groups.yesterday.push(conv);
      } else if (date >= weekAgo) {
        groups.previous7Days.push(conv);
      } else {
        groups.older.push(conv);
      }
    });

    return groups;
  }, [conversations]);

  useEffect(() => {
    fetchConversations();
  }, [fetchConversations]);

  return {
    conversations,
    currentConversation,
    messages,
    isLoading,
    groupedConversations,
    createConversation,
    selectConversation,
    addMessage,
    deleteConversation,
    clearCurrentConversation,
    refreshConversations: fetchConversations,
  };
}
