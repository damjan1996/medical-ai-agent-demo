'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

const featureKeys = [
  { key: 'medication', icon: '💊' },
  { key: 'stock', icon: '📦' },
  { key: 'interactions', icon: '⚠️' },
  { key: 'voice', icon: '🎙️' },
  { key: 'chat', icon: '💬' },
  { key: 'multilingual', icon: '🌍' },
];

// Staggered animation variants
const containerVariants = {
  hidden: { opacity: 0 },
  visible: {
    opacity: 1,
    transition: {
      staggerChildren: 0.1,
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

const cardVariants = {
  hidden: { opacity: 0, y: 20, scale: 0.95 },
  visible: {
    opacity: 1,
    y: 0,
    scale: 1,
    transition: {
      duration: 0.5,
      ease: [0.22, 1, 0.36, 1] as const,
    },
  },
};

export const Features = () => {
  const t = useTranslations('features');

  return (
    <motion.div
      variants={containerVariants}
      initial="hidden"
      whileInView="visible"
      viewport={{ once: true, margin: '-50px' }}
      className="max-w-6xl mx-auto"
    >
      {/* Section Header */}
      <motion.div variants={itemVariants} className="text-center mb-10 md:mb-16">
        <h2
          className="text-3xl md:text-4xl lg:text-5xl mb-4 text-gray-900"
          style={{
            fontWeight: 300,
            letterSpacing: '-0.02em',
          }}
        >
          {t('title')}
        </h2>
        <p className="text-gray-600 max-w-2xl mx-auto text-base md:text-lg" style={{ lineHeight: 1.7 }}>
          {t('subtitle')}
        </p>
      </motion.div>

      {/* Feature Cards Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 lg:gap-8">
        {featureKeys.map((feature) => (
          <motion.div
            key={feature.key}
            variants={cardVariants}
            whileHover={{
              y: -4,
              scale: 1.02,
              transition: { type: 'spring', stiffness: 400, damping: 17 },
            }}
            whileTap={{ scale: 0.98 }}
            className="group relative bg-white/80 backdrop-blur-sm rounded-2xl p-6 md:p-8 border border-gray-100 shadow-sm hover:shadow-lg hover:border-gray-200 transition-all duration-300 cursor-pointer"
          >
            {/* Gradient overlay on hover */}
            <div className="absolute inset-0 rounded-2xl bg-gradient-to-br from-[#0f766e]/5 to-[#14b8a6]/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300" />

            {/* Icon with gradient background */}
            <div className="relative mb-5">
              <div className="inline-flex items-center justify-center w-14 h-14 rounded-xl bg-gradient-to-br from-gray-50 to-gray-100 group-hover:from-[#0f766e]/10 group-hover:to-[#14b8a6]/10 transition-all duration-300 shadow-sm animate-float" style={{ animationDelay: `${featureKeys.indexOf(feature) * 0.3}s` }}>
                <span className="text-3xl">{feature.icon}</span>
              </div>
            </div>

            {/* Content */}
            <div className="relative">
              <h3 className="text-lg font-medium mb-2 text-gray-900 group-hover:text-[#0f766e] transition-colors duration-300">
                {t(`${feature.key}.title`)}
              </h3>
              <p className="text-gray-600 text-sm leading-relaxed">{t(`${feature.key}.description`)}</p>
            </div>

            {/* Subtle arrow indicator */}
            <motion.div
              initial={{ opacity: 0, x: -5 }}
              whileHover={{ opacity: 1, x: 0 }}
              className="absolute bottom-6 right-6 md:bottom-8 md:right-8 text-[#0f766e] opacity-0 group-hover:opacity-100 transition-opacity duration-300"
            >
              <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M9 5l7 7-7 7" />
              </svg>
            </motion.div>
          </motion.div>
        ))}
      </div>
    </motion.div>
  );
};
