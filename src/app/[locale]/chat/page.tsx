'use client';

import { useState, useRef, useEffect, useCallback, use } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { useAuth } from '@/contexts/AuthContext';
import { useConversations } from '@/hooks/useConversations';
import { ConversationSidebar } from '@/components/chat/ConversationSidebar';
import { ToolCallDisplay } from '@/components/chat/ToolCallDisplay';
import Link from 'next/link';

interface PageProps {
  params: Promise<{ locale: string }>;
}

interface Message {
  id: string;
  role: 'user' | 'assistant';
  content: string;
  toolCalls?: Array<{ tool: string; input: Record<string, unknown>; timestamp: string }>;
}

// Moved outside to prevent re-renders
const LoginPrompt = ({ locale, loginText, registerText, signInPrompt }: { locale: string; loginText: string; registerText: string; signInPrompt: string }) => (
  <div className="bg-gray-50 border border-gray-200 rounded-2xl p-6 mb-6 text-center">
    <p className="text-gray-600 mb-4">
      {signInPrompt}
    </p>
    <div className="flex gap-3 justify-center">
      <Link href={`/${locale}/auth/login`} className="px-4 py-2 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-lg hover:opacity-90 transition-all">
        {loginText}
      </Link>
      <Link href={`/${locale}/auth/register`} className="px-4 py-2 border border-gray-300 text-gray-700 rounded-lg hover:bg-gray-50 transition-all">
        {registerText}
      </Link>
    </div>
  </div>
);

export default function ChatPage({ params }: PageProps) {
  const { locale } = use(params);
  const t = useTranslations('chat');
  const tAuth = useTranslations('auth');
  const { customer, isLoading: authLoading } = useAuth();
  const [sidebarOpen, setSidebarOpen] = useState(true);
  const [messages, setMessages] = useState<Message[]>([]);
  const [input, setInput] = useState('');
  const [isLoading, setIsLoading] = useState(false);
  const [streamingContent, setStreamingContent] = useState('');
  const [sessionId, setSessionId] = useState(() => crypto.randomUUID());
  const messagesEndRef = useRef<HTMLDivElement>(null);
  const inputRef = useRef<HTMLTextAreaElement>(null);

  const {
    currentConversation,
    groupedConversations,
    createConversation,
    selectConversation,
    deleteConversation,
    clearCurrentConversation,
    addMessage,
    messages: storedMessages,
    isLoading: isLoadingConversations,
  } = useConversations({ channel: 'chat' });

  const isRTL = locale === 'he';

  const scrollToBottom = useCallback(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, []);

  useEffect(() => {
    scrollToBottom();
  }, [messages, scrollToBottom]);

  useEffect(() => {
    if (storedMessages.length > 0) {
      setMessages(
        storedMessages.map((m) => ({
          id: m.id,
          role: m.role as 'user' | 'assistant',
          content: m.content,
          toolCalls: m.toolCalls as Message['toolCalls'],
        }))
      );
    }
  }, [storedMessages]);

  const handleNewConversation = useCallback(() => {
    clearCurrentConversation();
    setMessages([]);
    setSessionId(crypto.randomUUID());
  }, [clearCurrentConversation]);

  const sendMessage = async () => {
    if (!input.trim() || isLoading) return;

    const userMessage: Message = {
      id: crypto.randomUUID(),
      role: 'user',
      content: input.trim(),
    };

    setMessages((prev) => [...prev, userMessage]);
    setInput('');
    setIsLoading(true);
    setStreamingContent('');

    // Create conversation if user is logged in and no conversation exists
    let activeConversationId = currentConversation?.id;
    if (customer && !currentConversation) {
      const newConversation = await createConversation(sessionId, locale);
      if (newConversation) {
        activeConversationId = newConversation.id;
      }
    }

    // Save user message to database if logged in
    if (customer && activeConversationId) {
      await addMessage('user', userMessage.content, undefined, activeConversationId);
    }

    const assistantMessageId = crypto.randomUUID();
    let toolCalls: Message['toolCalls'] = [];

    try {
      const response = await fetch('/api/chat', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          messages: [...messages, userMessage].map((m) => ({
            role: m.role,
            content: m.content,
          })),
          channel: 'chat',
          language: locale,
          sessionId,
          stream: true,
        }),
      });

      if (!response.ok) {
        throw new Error('Stream failed');
      }

      const reader = response.body?.getReader();
      const decoder = new TextDecoder();
      let fullContent = '';

      if (reader) {
        while (true) {
          const { done, value } = await reader.read();
          if (done) break;

          const chunk = decoder.decode(value);
          const lines = chunk.split('\n');

          for (const line of lines) {
            if (line.startsWith('data: ')) {
              try {
                const data = JSON.parse(line.slice(6));

                if (data.type === 'tool_calls') {
                  toolCalls = data.toolCalls;
                } else if (data.type === 'text') {
                  fullContent += data.text;
                  setStreamingContent(fullContent);
                } else if (data.type === 'done') {
                  // Streaming complete
                } else if (data.type === 'error') {
                  throw new Error(data.error);
                }
              } catch {
                // Ignore parse errors for incomplete chunks
              }
            }
          }
        }
      }

      const assistantMessage: Message = {
        id: assistantMessageId,
        role: 'assistant',
        content: fullContent,
        toolCalls,
      };

      setMessages((prev) => [...prev, assistantMessage]);
      setStreamingContent('');

      // Save assistant message to database if logged in
      if (customer && activeConversationId) {
        await addMessage('assistant', fullContent, toolCalls, activeConversationId);
      }
    } catch (error) {
      console.error('Chat error:', error);
      setMessages((prev) => [
        ...prev,
        {
          id: assistantMessageId,
          role: 'assistant',
          content: t('error'),
        },
      ]);
      setStreamingContent('');
    } finally {
      setIsLoading(false);
      inputRef.current?.focus();
    }
  };

  const handleKeyDown = (e: React.KeyboardEvent<HTMLTextAreaElement>) => {
    if (e.key === 'Enter' && !e.shiftKey) {
      e.preventDefault();
      sendMessage();
    }
  };

  return (
    <div className="flex h-[100dvh] bg-white pt-16">
      {customer && (
        <ConversationSidebar
          conversations={[]}
          currentConversation={currentConversation}
          groupedConversations={groupedConversations()}
          onSelectConversation={selectConversation}
          onNewConversation={handleNewConversation}
          onDeleteConversation={deleteConversation}
          isOpen={sidebarOpen}
          onToggle={() => setSidebarOpen(!sidebarOpen)}
          channel="chat"
          locale={locale}
          isLoading={isLoadingConversations}
        />
      )}

      <main className="flex-1 flex flex-col min-w-0 overflow-hidden">
        <div className="flex-1 overflow-y-auto p-4 lg:p-6 bg-gray-50/50 flex flex-col">
          <div className="max-w-3xl mx-auto">
            {messages.length === 0 && (
              <div className="text-center py-12">
                {!authLoading && !customer && <LoginPrompt locale={locale} loginText={tAuth('login')} registerText={tAuth('register')} signInPrompt={t('signInPrompt')} />}

                <motion.div
                  initial={{ opacity: 0, y: 20 }}
                  animate={{ opacity: 1, y: 0 }}
                  className="mb-8"
                >
                  <motion.div
                    animate={{ scale: [1, 1.05, 1] }}
                    transition={{ duration: 3, repeat: Infinity, ease: 'easeInOut' }}
                    className="w-20 h-20 mx-auto mb-6 rounded-full bg-gradient-to-r from-[#0f766e] to-[#14b8a6] flex items-center justify-center shadow-lg shadow-[#0f766e]/20"
                  >
                    <svg className="w-10 h-10 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M8 10h.01M12 10h.01M16 10h.01M9 16H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-5l-5 5v-5z" />
                    </svg>
                  </motion.div>
                  <h1 className="text-3xl font-light text-gray-900 mb-3">{t('welcome')}</h1>
                  <p className="text-gray-500 max-w-md mx-auto">{t('welcomeMessage')}</p>
                </motion.div>

                <div className="grid grid-cols-1 sm:grid-cols-2 gap-3 max-w-xl mx-auto">
                  {[
                    { icon: '💊', text: t('suggestions.headache') },
                    { icon: '📋', text: t('suggestions.ibuprofen') },
                    { icon: '⚠️', text: t('suggestions.interaction') },
                    { icon: '🔄', text: t('suggestions.alternatives') },
                  ].map((suggestion, i) => (
                    <motion.button
                      key={i}
                      initial={{ opacity: 0, y: 10 }}
                      animate={{ opacity: 1, y: 0 }}
                      whileHover={{ scale: 1.02, y: -2, boxShadow: '0 8px 25px rgba(15, 118, 110, 0.12)' }}
                      transition={{ delay: 0.1 * i, type: 'spring', stiffness: 400, damping: 17 }}
                      onClick={() => {
                        setInput(suggestion.text);
                        inputRef.current?.focus();
                      }}
                      className="flex items-center gap-3 p-4 bg-white border border-gray-200 rounded-xl text-left hover:border-[#0f766e]/30 transition-all group"
                    >
                      <motion.span
                        animate={{ y: [0, -3, 0] }}
                        transition={{ duration: 2.5, repeat: Infinity, ease: 'easeInOut', delay: i * 0.3 }}
                        className="text-2xl"
                      >
                        {suggestion.icon}
                      </motion.span>
                      <span className="text-gray-600 group-hover:text-gray-900 text-sm">{suggestion.text}</span>
                    </motion.button>
                  ))}
                </div>
              </div>
            )}

            <AnimatePresence mode="popLayout">
              {messages.map((message) => (
                <motion.div
                  key={message.id}
                  initial={{ opacity: 0, y: 10 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, y: -10 }}
                  whileHover={{ scale: 1.01 }}
                  transition={{ type: 'spring', stiffness: 400, damping: 25 }}
                  className={`mb-4 ${message.role === 'user' ? 'flex justify-end' : ''}`}
                  style={{ direction: isRTL ? 'rtl' : 'ltr' }}
                >
                  <div
                    className={`max-w-[85%] rounded-2xl px-4 py-3 ${
                      message.role === 'user'
                        ? 'bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-br-sm shadow-md shadow-[#0f766e]/20'
                        : 'bg-white text-gray-800 border border-gray-200 rounded-bl-sm shadow-sm'
                    }`}
                  >
                    <p className="text-sm whitespace-pre-wrap">{message.content}</p>
                    {message.toolCalls && message.toolCalls.length > 0 && (
                      <ToolCallDisplay toolCalls={message.toolCalls} />
                    )}
                  </div>
                </motion.div>
              ))}
            </AnimatePresence>

            {isLoading && (
              <motion.div
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                className="mb-4"
                style={{ direction: isRTL ? 'rtl' : 'ltr' }}
              >
                <div className="max-w-[85%] rounded-2xl px-4 py-3 bg-white text-gray-800 border border-gray-200 rounded-bl-sm shadow-sm">
                  {streamingContent ? (
                    <p className="text-sm whitespace-pre-wrap">
                      {streamingContent}
                      <span className="inline-block w-2 h-4 bg-[#0f766e] ml-1 animate-pulse" />
                    </p>
                  ) : (
                    <div className="flex items-center gap-2 text-gray-400">
                      <div className="flex gap-1">
                        <span className="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style={{ animationDelay: '0ms' }} />
                        <span className="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style={{ animationDelay: '150ms' }} />
                        <span className="w-2 h-2 bg-gray-400 rounded-full animate-bounce" style={{ animationDelay: '300ms' }} />
                      </div>
                    </div>
                  )}
                </div>
              </motion.div>
            )}

            <div ref={messagesEndRef} />
          </div>
        </div>

        <div className="border-t border-gray-200 p-4 lg:p-6 bg-white">
          <div className="max-w-3xl mx-auto">
            <div className="relative flex items-end gap-3">
              <div className="flex-1 relative">
                <textarea
                  ref={inputRef}
                  value={input}
                  onChange={(e) => setInput(e.target.value)}
                  onKeyDown={handleKeyDown}
                  placeholder={t('placeholder')}
                  disabled={isLoading}
                  rows={1}
                  className="w-full px-4 py-3 pr-12 bg-gray-50 border border-gray-200 rounded-2xl text-gray-900 placeholder-gray-400 resize-none focus:outline-none focus:ring-2 focus:ring-[#0f766e]/30 focus:border-[#0f766e]/50 disabled:opacity-50 transition-all"
                  style={{
                    minHeight: '52px',
                    maxHeight: '120px',
                    direction: isRTL ? 'rtl' : 'ltr',
                  }}
                />
              </div>
              <motion.button
                whileHover={{ scale: 1.05 }}
                whileTap={{ scale: 0.95 }}
                animate={input.trim() ? {
                  boxShadow: [
                    '0 4px 15px rgba(15, 118, 110, 0.2)',
                    '0 4px 25px rgba(15, 118, 110, 0.4)',
                    '0 4px 15px rgba(15, 118, 110, 0.2)',
                  ],
                } : {}}
                transition={input.trim() ? { duration: 2, repeat: Infinity, ease: 'easeInOut' } : {}}
                onClick={sendMessage}
                disabled={!input.trim() || isLoading}
                aria-label={t('send')}
                className="flex items-center justify-center w-12 h-12 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-xl disabled:opacity-50 disabled:cursor-not-allowed transition-all shadow-md shadow-[#0f766e]/20"
              >
                <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 19l9 2-9-18-9 18 9-2zm0 0v-8" />
                </svg>
              </motion.button>
            </div>
            <p className="text-xs text-gray-400 text-center mt-3">
              {t('disclaimer')}
            </p>
          </div>
        </div>
      </main>
    </div>
  );
}
