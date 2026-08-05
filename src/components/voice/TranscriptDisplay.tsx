'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

interface TranscriptDisplayProps {
  userText: string;
  assistantText: string;
  locale: string;
}

export const TranscriptDisplay = ({ userText, assistantText, locale }: TranscriptDisplayProps) => {
  const t = useTranslations('voice');
  const isRTL = locale === 'he';

  return (
    <motion.div
      initial={{ opacity: 0, y: 10 }}
      animate={{ opacity: 1, y: 0 }}
      className="w-full max-w-lg space-y-4"
    >
      {/* User transcript - aligned right (or left for RTL) */}
      {userText && (
        <motion.div
          initial={{ opacity: 0, x: isRTL ? -20 : 20 }}
          animate={{ opacity: 1, x: 0 }}
          className={`flex ${isRTL ? 'justify-start' : 'justify-end'}`}
          style={{ direction: isRTL ? 'rtl' : 'ltr' }}
        >
          <div
            className={`max-w-[85%] bg-gradient-to-r from-[#0f766e] to-[#14b8a6] rounded-2xl ${
              isRTL ? 'rounded-bl-sm' : 'rounded-br-sm'
            } px-4 py-3 shadow-md shadow-[#0f766e]/20`}
          >
            <p className="text-xs text-white/80 mb-1.5 font-medium tracking-wide uppercase">
              {t('youSaid')}
            </p>
            <p className="text-sm text-white whitespace-pre-wrap leading-relaxed">
              {userText}
            </p>
          </div>
        </motion.div>
      )}

      {/* Assistant transcript - aligned left (or right for RTL) */}
      {assistantText && (
        <motion.div
          initial={{ opacity: 0, x: isRTL ? 20 : -20 }}
          animate={{ opacity: 1, x: 0 }}
          className={`flex ${isRTL ? 'justify-end' : 'justify-start'}`}
          style={{ direction: isRTL ? 'rtl' : 'ltr' }}
        >
          <div
            className={`max-w-[85%] bg-gray-100 rounded-2xl ${
              isRTL ? 'rounded-br-sm' : 'rounded-bl-sm'
            } px-4 py-3 shadow-sm`}
          >
            <p className="text-xs text-gray-500 mb-1.5 font-medium tracking-wide uppercase">
              {t('assistant')}
            </p>
            <p className="text-sm text-gray-800 whitespace-pre-wrap leading-relaxed">
              {assistantText}
            </p>
          </div>
        </motion.div>
      )}
    </motion.div>
  );
};
