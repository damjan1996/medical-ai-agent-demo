'use client';

import { useRef, useEffect } from 'react';
import { useTranslations } from 'next-intl';
import { useChat } from '@/hooks/useChat';
import { MessageBubble } from './MessageBubble';
import { ChatInput } from './ChatInput';
import { ToolCallDisplay } from './ToolCallDisplay';
import { TypingIndicator } from './TypingIndicator';

interface ChatContainerProps {
  locale: string;
}

export const ChatContainer = ({ locale }: ChatContainerProps) => {
  const t = useTranslations('chat');
  const { messages, sendMessage, isLoading, toolCalls } = useChat({
    channel: 'chat',
    language: locale,
  });
  const messagesEndRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages]);

  return (
    <div className="flex flex-col h-[calc(100vh-80px)] max-w-3xl mx-auto">
      {/* Messages Area */}
      <div className="flex-1 overflow-y-auto p-4 space-y-4">
        {messages.length === 0 && (
          <div
            className="text-center text-gray-500 mt-20"
            style={{ direction: locale === 'he' ? 'rtl' : 'ltr' }}
          >
            <div className="w-16 h-16 mx-auto mb-4 bg-gray-100 rounded-full flex items-center justify-center">
              <svg
                className="w-8 h-8 text-gray-400"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={1.5}
                  d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
                />
              </svg>
            </div>
            <p className="text-lg mb-2">{t('welcome')}</p>
            <p className="text-sm">{t('welcomeMessage')}</p>
          </div>
        )}

        {messages.map((message, index) => {
          // Don't render empty streaming messages - show typing indicator instead
          const isLastMessage = index === messages.length - 1;
          const isEmptyStreamingMessage = isLastMessage && isLoading && message.role === 'assistant' && !message.content;

          if (isEmptyStreamingMessage) {
            return null;
          }

          // Create stable key using role and index
          // Index is stable since messages are append-only (never reordered or removed)
          const messageKey = `${message.role}-${index}`;

          return (
            <div key={messageKey}>
              <MessageBubble role={message.role} content={message.content} locale={locale} />
              {/* Show tool calls after assistant messages */}
              {message.role === 'assistant' && toolCalls[index] && (
                <ToolCallDisplay toolCalls={toolCalls[index]} />
              )}
            </div>
          );
        })}

        {/* Show typing indicator only when waiting for first content */}
        {isLoading && (!messages.length || messages[messages.length - 1].role === 'user' || !messages[messages.length - 1].content) && <TypingIndicator />}
        <div ref={messagesEndRef} />
      </div>

      {/* Input Area */}
      <div className="border-t border-gray-200 p-4 bg-white">
        <ChatInput onSend={sendMessage} disabled={isLoading} locale={locale} />
      </div>
    </div>
  );
};
