'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

export const TypingIndicator = () => {
  const t = useTranslations('accessibility');

  return (
    <div className="flex justify-start" role="status" aria-live="polite" aria-busy="true">
      <div className="bg-gray-100 rounded-2xl rounded-bl-sm px-4 py-3">
        <span className="sr-only">{t('aiTyping')}</span>
        <div className="flex gap-1">
          {[0, 1, 2].map((i) => (
            <motion.div
              key={i}
              className="w-2 h-2 bg-gray-400 rounded-full"
              animate={{
                y: [0, -6, 0],
              }}
              transition={{
                duration: 0.6,
                repeat: Infinity,
                delay: i * 0.15,
              }}
            />
          ))}
        </div>
      </div>
    </div>
  );
};
