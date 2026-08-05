'use client';

import { useState } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Conversation } from '@/types/conversation';
import { ConversationSkeleton } from './ConversationSkeleton';

interface ConversationSidebarProps {
  conversations: Conversation[];
  currentConversation: Conversation | null;
  groupedConversations: {
    today: Conversation[];
    yesterday: Conversation[];
    previous7Days: Conversation[];
    older: Conversation[];
  };
  onSelectConversation: (conversation: Conversation) => void;
  onNewConversation: () => void;
  onDeleteConversation: (id: string) => void;
  isOpen: boolean;
  onToggle: () => void;
  channel: 'chat' | 'voice';
  locale: string;
  isLoading?: boolean;
}

export function ConversationSidebar({
  currentConversation,
  groupedConversations,
  onSelectConversation,
  onNewConversation,
  onDeleteConversation,
  isOpen,
  onToggle,
  channel,
  locale,
  isLoading = false,
}: ConversationSidebarProps) {
  const t = useTranslations('sidebar');
  const [searchQuery, setSearchQuery] = useState('');
  const [hoveredId, setHoveredId] = useState<string | null>(null);

  const filterConversations = (convs: Conversation[]) => {
    if (!searchQuery) return convs;
    return convs.filter(
      (c) =>
        c.title?.toLowerCase().includes(searchQuery.toLowerCase()) ||
        c.summary?.toLowerCase().includes(searchQuery.toLowerCase()) ||
        c.sessionId.toLowerCase().includes(searchQuery.toLowerCase())
    );
  };

  const handleSelectConversation = (conversation: Conversation) => {
    onSelectConversation(conversation);
    // Close sidebar on mobile after selection
    if (window.innerWidth < 1024) {
      onToggle();
    }
  };

  const renderGroup = (title: string, conversations: Conversation[]) => {
    const filtered = filterConversations(conversations);
    if (filtered.length === 0) return null;

    return (
      <div className="mb-4">
        <h3 className="px-3 py-2 text-xs font-medium text-gray-400 uppercase tracking-wider">
          {title}
        </h3>
        <motion.div
          className="space-y-1"
          initial="hidden"
          animate="visible"
          variants={{
            hidden: {},
            visible: { transition: { staggerChildren: 0.03 } },
          }}
        >
          {filtered.map((conversation) => (
            <motion.div
              key={conversation.id}
              className="relative"
              variants={{
                hidden: { opacity: 0, x: -10 },
                visible: { opacity: 1, x: 0 },
              }}
              onMouseEnter={() => setHoveredId(conversation.id)}
              onMouseLeave={() => setHoveredId(null)}
            >
              <button
                onClick={() => handleSelectConversation(conversation)}
                className={`w-full text-left px-3 py-2.5 rounded-lg transition-all group ${
                  currentConversation?.id === conversation.id
                    ? 'bg-[#0f766e]/10 text-[#0f766e] border border-[#0f766e]/20'
                    : 'text-gray-700 hover:bg-gray-100'
                }`}
              >
                <div className="flex items-center gap-3">
                  <span className="text-lg">
                    {channel === 'chat' ? '💬' : '📞'}
                  </span>
                  <span className="truncate text-sm flex-1">
                    {conversation.title || `${channel === 'chat' ? 'Chat' : 'Call'} ${conversation.sessionId.slice(0, 8)}`}
                  </span>
                </div>
              </button>

              <AnimatePresence>
                {hoveredId === conversation.id && (
                  <motion.button
                    initial={{ opacity: 0, scale: 0.8 }}
                    animate={{ opacity: 1, scale: 1 }}
                    exit={{ opacity: 0, scale: 0.8 }}
                    onClick={(e) => {
                      e.stopPropagation();
                      onDeleteConversation(conversation.id);
                    }}
                    className="absolute right-2 top-1/2 -translate-y-1/2 p-1.5 rounded-md bg-red-50 text-red-500 hover:bg-red-100 transition-colors"
                  >
                    <svg className="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                  </motion.button>
                )}
              </AnimatePresence>
            </motion.div>
          ))}
        </motion.div>
      </div>
    );
  };

  // Shared sidebar content
  const SidebarContent = ({ showCloseButton = false }: { showCloseButton?: boolean }) => (
    <>
      {/* Header */}
      <div className="p-4 border-b border-gray-200">
        <div className="flex items-center gap-2">
          <button
            onClick={onNewConversation}
            className="flex-1 flex items-center justify-center gap-2 px-4 py-3 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-xl hover:opacity-90 transition-all font-medium shadow-md shadow-[#0f766e]/20"
          >
            <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 4v16m8-8H4" />
            </svg>
            {channel === 'chat' ? t('newChat') : t('newCall')}
          </button>
          {showCloseButton && (
            <button
              onClick={onToggle}
              className="p-3 rounded-xl bg-gray-100 text-gray-600 hover:bg-gray-200 hover:text-gray-900 transition-colors"
              aria-label="Close sidebar"
            >
              <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          )}
        </div>
      </div>

      {/* Search */}
      <div className="p-4">
        <div className="relative">
          <svg
            className="absolute left-3 top-1/2 -translate-y-1/2 w-4 h-4 text-gray-400"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
          </svg>
          <input
            type="text"
            value={searchQuery}
            onChange={(e) => setSearchQuery(e.target.value)}
            placeholder={t('searchConversations')}
            className="w-full pl-10 pr-4 py-2 bg-gray-50 border border-gray-200 rounded-lg text-sm text-gray-900 placeholder-gray-400 focus:outline-none focus:ring-2 focus:ring-[#0f766e]/30 focus:border-[#0f766e]/50"
          />
        </div>
      </div>

      {/* Conversations list */}
      <div className="flex-1 overflow-y-auto px-2">
        {isLoading ? (
          <ConversationSkeleton />
        ) : Object.values(groupedConversations).every((g) => g.length === 0) ? (
          <div className="text-center py-8 text-gray-400 text-sm">
            {t('noConversations')}
          </div>
        ) : (
          <>
            {renderGroup(t('today'), groupedConversations.today)}
            {renderGroup(t('yesterday'), groupedConversations.yesterday)}
            {renderGroup(t('previous7Days'), groupedConversations.previous7Days)}
            {renderGroup(t('older'), groupedConversations.older)}
          </>
        )}
      </div>
    </>
  );

  return (
    <>
      {/* Mobile toggle button - only show when sidebar is closed */}
      <AnimatePresence>
        {!isOpen && (
          <motion.button
            initial={{ opacity: 0, scale: 0.8 }}
            animate={{ opacity: 1, scale: 1 }}
            exit={{ opacity: 0, scale: 0.8 }}
            onClick={onToggle}
            className="lg:hidden fixed top-20 left-4 z-40 p-2 bg-white border border-gray-200 rounded-lg text-gray-600 hover:text-gray-900 shadow-sm transition-colors"
          >
            <svg className="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M4 6h16M4 12h16M4 18h16" />
            </svg>
          </motion.button>
        )}
      </AnimatePresence>

      {/* Desktop Sidebar - always visible */}
      <aside
        className={`hidden lg:flex relative h-full w-[280px] bg-white border-r border-gray-200 flex-col ${
          locale === 'he' ? 'order-last border-r-0 border-l' : ''
        }`}
        style={{ direction: 'ltr' }}
      >
        <SidebarContent />
      </aside>

      {/* Mobile Sidebar with overlay */}
      <AnimatePresence>
        {isOpen && (
          <>
            {/* Overlay */}
            <motion.div
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              transition={{ duration: 0.2 }}
              onClick={onToggle}
              className="lg:hidden fixed inset-0 bg-black/50 z-40"
              style={{ top: '64px' }}
            />

            {/* Mobile Sidebar */}
            <motion.aside
              initial={{ x: '-100%' }}
              animate={{ x: 0 }}
              exit={{ x: '-100%' }}
              transition={{ type: 'spring', damping: 25, stiffness: 200 }}
              className="lg:hidden fixed top-16 left-0 bottom-0 w-80 max-w-[85vw] bg-white z-[45] shadow-2xl flex flex-col"
              style={{ direction: 'ltr' }}
            >
              <SidebarContent showCloseButton />
            </motion.aside>
          </>
        )}
      </AnimatePresence>
    </>
  );
}
