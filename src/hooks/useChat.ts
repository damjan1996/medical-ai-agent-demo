'use client';

import { useState, useCallback, useRef } from 'react';

/**
 * Represents a chat message in the conversation
 */
interface Message {
  /** The role of the message sender */
  role: 'user' | 'assistant';
  /** The text content of the message */
  content: string;
}

/**
 * Represents a tool call made by the assistant
 */
interface ToolCall {
  /** The name of the tool being called */
  tool: string;
  /** The input parameters passed to the tool */
  input: Record<string, unknown>;
  /** ISO timestamp when the tool call was made */
  timestamp: string;
}

/**
 * Configuration options for the useChat hook
 */
interface UseChatOptions {
  /** The communication channel being used */
  channel: 'chat' | 'voice';
  /** The language code for the conversation (e.g., 'en', 'he') */
  language: string;
}

/**
 * Custom hook for managing chat conversations with streaming support
 *
 * Provides functionality for sending messages, receiving streamed responses,
 * tracking tool calls, and managing conversation state. Supports both chat
 * and voice channels with automatic request cancellation and error handling.
 *
 * @param options - Configuration options for the chat
 * @param options.channel - The communication channel ('chat' or 'voice')
 * @param options.language - The language code for the conversation
 * @returns Object containing chat state and methods
 *
 * @example
 * ```tsx
 * const { messages, sendMessage, isLoading } = useChat({
 *   channel: 'chat',
 *   language: 'en'
 * });
 *
 * // Send a message
 * await sendMessage('Hello!');
 *
 * // Display messages
 * messages.map(msg => <div>{msg.content}</div>)
 * ```
 */
export const useChat = ({ channel, language }: UseChatOptions) => {
  const [messages, setMessages] = useState<Message[]>([]);
  const [isLoading, setIsLoading] = useState(false);
  const [toolCalls, setToolCalls] = useState<Record<number, ToolCall[]>>({});
  const [sessionId] = useState(() => crypto.randomUUID());
  const abortControllerRef = useRef<AbortController | null>(null);

  /**
   * Sends a message to the chat API and handles the streamed response
   *
   * Automatically cancels any ongoing requests before sending a new message.
   * The response is streamed in real-time and updates the messages state progressively.
   * Handles both text responses and tool calls from the assistant.
   *
   * @param content - The message text to send
   * @returns Promise that resolves when the message has been fully processed
   *
   * @throws Will display an error message to the user if the request fails
   */
  const sendMessage = useCallback(
    async (content: string) => {
      if (!content.trim()) return;

      // Cancel any ongoing request
      if (abortControllerRef.current) {
        abortControllerRef.current.abort();
      }
      abortControllerRef.current = new AbortController();

      const userMessage: Message = { role: 'user', content };
      const currentMessages = [...messages, userMessage];
      setMessages(currentMessages);
      setIsLoading(true);

      // Add empty assistant message that will be streamed into
      const assistantIndex = currentMessages.length;
      setMessages((prev) => [...prev, { role: 'assistant', content: '' }]);

      try {
        const response = await fetch('/api/chat', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            messages: currentMessages,
            channel,
            language,
            sessionId,
            stream: true,
          }),
          signal: abortControllerRef.current.signal,
        });

        if (!response.ok) {
          throw new Error('Network response was not ok');
        }

        const reader = response.body?.getReader();
        if (!reader) {
          throw new Error('No reader available');
        }

        const decoder = new TextDecoder();
        let buffer = '';

        while (true) {
          const { done, value } = await reader.read();
          if (done) break;

          buffer += decoder.decode(value, { stream: true });
          const lines = buffer.split('\n');
          buffer = lines.pop() || '';

          for (const line of lines) {
            if (line.startsWith('data: ')) {
              try {
                const data = JSON.parse(line.slice(6));

                if (data.type === 'text') {
                  setMessages((prev) => {
                    const updated = [...prev];
                    updated[assistantIndex] = {
                      ...updated[assistantIndex],
                      content: updated[assistantIndex].content + data.text,
                    };
                    return updated;
                  });
                } else if (data.type === 'tool_calls') {
                  setToolCalls((prev) => ({
                    ...prev,
                    [assistantIndex]: data.toolCalls,
                  }));
                } else if (data.type === 'error') {
                  throw new Error(data.error);
                }
              } catch (parseError) {
                // Ignore parse errors for incomplete JSON
              }
            }
          }
        }
      } catch (error) {
        if ((error as Error).name === 'AbortError') {
          return; // Request was cancelled, don't show error
        }
        console.error('Chat error:', error);
        setMessages((prev) => {
          const updated = [...prev];
          updated[assistantIndex] = {
            role: 'assistant',
            content: 'Sorry, I encountered an error. Please try again.',
          };
          return updated;
        });
      } finally {
        setIsLoading(false);
        abortControllerRef.current = null;
      }
    },
    [messages, channel, language, sessionId]
  );

  /**
   * Clears all messages and tool calls from the chat history
   */
  const clearChat = useCallback(() => {
    setMessages([]);
    setToolCalls({});
  }, []);

  return {
    /** Array of all messages in the conversation */
    messages,
    /** Function to send a new message and receive a streamed response */
    sendMessage,
    /** Whether a message is currently being sent/received */
    isLoading,
    /** Map of tool calls indexed by message position */
    toolCalls,
    /** Function to clear the entire chat history */
    clearChat,
    /** Unique session identifier for this chat instance */
    sessionId,
  };
};
