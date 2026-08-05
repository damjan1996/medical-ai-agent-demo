'use client';

import { useRef, memo } from 'react';

interface MessageBubbleProps {
  role: 'user' | 'assistant';
  content: string;
  locale?: string;
}

export const MessageBubble = memo(({ role, content, locale }: MessageBubbleProps) => {
  const isUser = role === 'user';
  const isRTL = locale === 'he';
  const hasAnimated = useRef(false);

  // Only animate once on mount
  const shouldAnimate = !hasAnimated.current;
  if (shouldAnimate) {
    hasAnimated.current = true;
  }

  return (
    <div
      className={`flex ${isUser ? 'justify-end' : 'justify-start'} ${shouldAnimate ? 'animate-fade-in' : ''}`}
      style={{ direction: isRTL ? 'rtl' : 'ltr' }}
    >
      <div
        className={`max-w-[80%] rounded-2xl px-4 py-3 ${
          isUser
            ? 'bg-black text-white rounded-br-sm'
            : 'bg-gray-100 text-gray-800 rounded-bl-sm'
        }`}
      >
        <p className="text-sm whitespace-pre-wrap leading-relaxed">{content}</p>
      </div>
    </div>
  );
});
