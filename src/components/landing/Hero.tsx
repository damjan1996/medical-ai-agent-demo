'use client';

import { motion } from 'framer-motion';
import Link from 'next/link';
import { useTranslations } from 'next-intl';

interface HeroProps {
  locale: string;
}

// Staggered animation variants
const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: {
      staggerChildren: 0.15,
      delayChildren: 0.2,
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
      ease: [0.22, 1, 0.36, 1] as const, // Custom easing for smooth feel
    },
  },
};

const badgeVariants = {
  hidden: { opacity: 0, scale: 0.8 },
  visible: {
    opacity: 1,
    scale: 1,
    transition: {
      duration: 0.5,
      ease: [0.22, 1, 0.36, 1] as const,
    },
  },
};

export const Hero = ({ locale }: HeroProps) => {
  const t = useTranslations('hero');
  const isRTL = locale === 'he';

  return (
    <motion.div
      variants={containerVariants}
      initial="hidden"
      animate="visible"
      className="max-w-4xl mx-auto"
      style={{ direction: isRTL ? 'rtl' : 'ltr' }}
    >
      {/* Main Title with dramatic entrance */}
      <motion.h1
        variants={itemVariants}
        className="text-4xl sm:text-5xl md:text-6xl lg:text-7xl mb-6"
        style={{
          fontWeight: 300,
          letterSpacing: '-0.03em',
          lineHeight: 1.1,
        }}
      >
        <span
          className="animate-shimmer bg-clip-text text-transparent"
          style={{
            backgroundImage: 'linear-gradient(90deg, #0f172a 0%, #0f766e 25%, #14b8a6 50%, #0f766e 75%, #0f172a 100%)',
            backgroundSize: '200% auto',
          }}
        >
          {t('title')}
        </span>
      </motion.h1>

      {/* Subtitle with softer entrance */}
      <motion.p
        variants={itemVariants}
        className="text-base sm:text-lg md:text-xl text-gray-600 mb-10 max-w-2xl mx-auto"
        style={{
          fontWeight: 400,
          lineHeight: 1.7,
        }}
      >
        {t('subtitle')}
      </motion.p>

      {/* CTA Buttons with hover effects */}
      <motion.div
        variants={itemVariants}
        className="flex flex-col sm:flex-row gap-4 justify-center"
      >
        {/* Primary CTA with gradient */}
        <motion.div
          whileHover={{ scale: 1.03 }}
          whileTap={{ scale: 0.98 }}
          transition={{ type: 'spring', stiffness: 400, damping: 17 }}
        >
          <Link
            href={`/${locale}/chat`}
            className="inline-flex items-center justify-center px-8 py-4 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-full shadow-lg shadow-[#0f766e]/25 hover:shadow-xl hover:shadow-[#0f766e]/30 transition-shadow duration-300"
            style={{ fontWeight: 500 }}
          >
            <span className="flex items-center gap-2">
              <svg
                className="w-5 h-5"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
                />
              </svg>
              {t('tryChat')}
            </span>
          </Link>
        </motion.div>

        {/* Secondary CTA with subtle styling */}
        <motion.div
          whileHover={{ scale: 1.03 }}
          whileTap={{ scale: 0.98 }}
          transition={{ type: 'spring', stiffness: 400, damping: 17 }}
        >
          <Link
            href={`/${locale}/voice`}
            className="inline-flex items-center justify-center px-8 py-4 bg-white/80 backdrop-blur-sm text-gray-900 border border-gray-200 rounded-full shadow-sm hover:shadow-md hover:border-gray-300 hover:bg-white transition-all duration-300"
            style={{ fontWeight: 500 }}
          >
            <span className="flex items-center gap-2">
              <svg
                className="w-5 h-5"
                fill="none"
                stroke="currentColor"
                viewBox="0 0 24 24"
              >
                <path
                  strokeLinecap="round"
                  strokeLinejoin="round"
                  strokeWidth={2}
                  d="M19 11a7 7 0 01-7 7m0 0a7 7 0 01-7-7m7 7v4m0 0H8m4 0h4m-4-8a3 3 0 01-3-3V5a3 3 0 116 0v6a3 3 0 01-3 3z"
                />
              </svg>
              {t('tryVoice')}
            </span>
          </Link>
        </motion.div>
      </motion.div>

      {/* Trust Badges with pill styling */}
      <motion.div
        variants={itemVariants}
        className="mt-14 flex items-center justify-center gap-3 sm:gap-4 flex-wrap"
      >
        {[t('badge1'), t('badge2'), t('badge3')].map((badge, index) => (
          <motion.span
            key={index}
            variants={badgeVariants}
            className="inline-flex items-center px-4 py-2 bg-white/60 backdrop-blur-sm text-sm text-gray-600 rounded-full border border-gray-100 shadow-sm"
            whileHover={{
              scale: 1.05,
              backgroundColor: 'rgba(255, 255, 255, 0.9)',
            }}
            transition={{ type: 'spring', stiffness: 400, damping: 17 }}
          >
            <span
              className="w-1.5 h-1.5 rounded-full bg-gradient-to-r from-[#0f766e] to-[#14b8a6] mr-2 animate-breathe"
              style={{ flexShrink: 0 }}
            />
            {badge}
          </motion.span>
        ))}
      </motion.div>

      {/* Subtle scroll indicator */}
      <motion.div
        initial={{ opacity: 0, y: 10 }}
        animate={{ opacity: 1, y: 0 }}
        transition={{ delay: 1.5, duration: 0.6 }}
        className="mt-16 flex flex-col items-center text-gray-400"
      >
        <motion.div
          animate={{ y: [0, 8, 0] }}
          transition={{
            duration: 2,
            repeat: Infinity,
            ease: 'easeInOut',
          }}
        >
          <svg
            className="w-6 h-6"
            fill="none"
            stroke="currentColor"
            viewBox="0 0 24 24"
          >
            <path
              strokeLinecap="round"
              strokeLinejoin="round"
              strokeWidth={1.5}
              d="M19 14l-7 7m0 0l-7-7m7 7V3"
            />
          </svg>
        </motion.div>
      </motion.div>
    </motion.div>
  );
};
