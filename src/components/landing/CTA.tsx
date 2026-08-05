'use client';

import { motion } from 'framer-motion';
import Link from 'next/link';
import { useTranslations } from 'next-intl';

interface CTAProps {
  locale: string;
}

// Staggered animation variants
const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: {
      staggerChildren: 0.15,
      delayChildren: 0.1,
    },
  },
};

const itemVariants = {
  hidden: { opacity: 0, y: 30 },
  visible: {
    opacity: 1,
    y: 0,
    transition: {
      duration: 0.6,
      ease: [0.22, 1, 0.36, 1] as const,
    },
  },
};

export const CTA = ({ locale }: CTAProps) => {
  const t = useTranslations('cta');

  return (
    <motion.div
      variants={containerVariants}
      initial="hidden"
      whileInView="visible"
      viewport={{ once: true, margin: '-50px' }}
      className="text-center max-w-3xl mx-auto"
    >
      {/* Heading */}
      <motion.h2
        variants={itemVariants}
        className="text-3xl md:text-4xl lg:text-5xl mb-6 text-gray-900"
        style={{
          fontWeight: 300,
          letterSpacing: '-0.02em',
        }}
      >
        {t('title')}
      </motion.h2>

      {/* Subtitle */}
      <motion.p
        variants={itemVariants}
        className="text-gray-600 mb-10 text-base md:text-lg max-w-xl mx-auto"
        style={{ lineHeight: 1.7 }}
      >
        {t('subtitle')}
      </motion.p>

      {/* CTA Buttons */}
      <motion.div variants={itemVariants} className="flex flex-col sm:flex-row gap-4 justify-center">
        {/* Primary CTA - Chat */}
        <motion.div
          whileHover={{ scale: 1.03 }}
          whileTap={{ scale: 0.98 }}
          transition={{ type: 'spring', stiffness: 400, damping: 17 }}
        >
          <Link
            href={`/${locale}/chat`}
            className="inline-flex items-center justify-center gap-2 px-8 py-4 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-full shadow-lg shadow-[#0f766e]/25 hover:shadow-xl hover:shadow-[#0f766e]/30 transition-shadow duration-300"
            style={{ fontWeight: 500 }}
          >
            <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path
                strokeLinecap="round"
                strokeLinejoin="round"
                strokeWidth={2}
                d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
              />
            </svg>
            {t('startChat')}
          </Link>
        </motion.div>

        {/* Secondary CTA - Voice */}
        <motion.div
          whileHover={{ scale: 1.03 }}
          whileTap={{ scale: 0.98 }}
          transition={{ type: 'spring', stiffness: 400, damping: 17 }}
        >
          <Link
            href={`/${locale}/voice`}
            className="inline-flex items-center justify-center gap-2 px-8 py-4 bg-white/80 backdrop-blur-sm text-gray-900 border border-gray-200 rounded-full shadow-sm hover:shadow-md hover:border-gray-300 hover:bg-white transition-all duration-300"
            style={{ fontWeight: 500 }}
          >
            <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
              <path d="M12 14c1.66 0 3-1.34 3-3V5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3zm5.91-3c-.49 0-.9.36-.98.85C16.52 14.2 14.47 16 12 16s-4.52-1.8-4.93-4.15a.998.998 0 00-.98-.85c-.61 0-1.09.54-1 1.14.49 3 2.89 5.35 5.91 5.78V20c0 .55.45 1 1 1s1-.45 1-1v-2.08a6.993 6.993 0 005.91-5.78c.1-.6-.39-1.14-1-1.14z" />
            </svg>
            {t('tryVoice')}
          </Link>
        </motion.div>
      </motion.div>
    </motion.div>
  );
};
