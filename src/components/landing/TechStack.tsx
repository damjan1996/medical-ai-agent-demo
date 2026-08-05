'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

const technologies = [
  {
    categoryKey: 'frontend',
    icon: '🎨',
    color: 'from-blue-500/10 to-cyan-500/10',
    borderColor: 'group-hover:border-blue-200',
    items: ['Next.js 16', 'React 19', 'TypeScript', 'Tailwind CSS', 'Framer Motion'],
  },
  {
    categoryKey: 'backend',
    icon: '⚙️',
    color: 'from-green-500/10 to-emerald-500/10',
    borderColor: 'group-hover:border-green-200',
    items: ['Next.js API Routes', 'PostgreSQL', 'Prisma ORM'],
  },
  {
    categoryKey: 'aiml',
    icon: '🤖',
    color: 'from-[#0f766e]/10 to-[#14b8a6]/10',
    borderColor: 'group-hover:border-[#0f766e]/30',
    items: ['Claude (Anthropic)', 'Deepgram (STT)', 'ElevenLabs (TTS)'],
  },
  {
    categoryKey: 'deployment',
    icon: '🚀',
    color: 'from-orange-500/10 to-amber-500/10',
    borderColor: 'group-hover:border-orange-200',
    items: ['Docker', 'VPS Hosting', 'Edge Network'],
  },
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

const listItemVariants = {
  hidden: { opacity: 0, x: -10 },
  visible: {
    opacity: 1,
    x: 0,
    transition: {
      duration: 0.3,
      ease: [0.22, 1, 0.36, 1] as const,
    },
  },
};

export const TechStack = () => {
  const t = useTranslations('techStack');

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

      {/* Tech Stack Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 lg:gap-8">
        {technologies.map((tech) => (
          <motion.div
            key={tech.categoryKey}
            variants={cardVariants}
            whileHover={{
              y: -4,
              scale: 1.02,
              transition: { type: 'spring', stiffness: 400, damping: 17 },
            }}
            whileTap={{ scale: 0.98 }}
            className={`group relative bg-white/80 backdrop-blur-sm border border-gray-100 rounded-2xl p-6 shadow-sm hover:shadow-lg ${tech.borderColor} transition-all duration-300`}
          >
            {/* Gradient overlay */}
            <div
              className={`absolute inset-0 rounded-2xl bg-gradient-to-br ${tech.color} opacity-0 group-hover:opacity-100 transition-opacity duration-300`}
            />

            {/* Category Header */}
            <div className="relative flex items-center gap-3 mb-5">
              <motion.div
                whileHover={{ scale: 1.1, rotate: 5 }}
                transition={{ type: 'spring', stiffness: 400, damping: 17 }}
                className="flex items-center justify-center w-10 h-10 rounded-xl bg-gray-50 group-hover:bg-white/80 transition-colors duration-300 text-xl shadow-sm animate-float"
                style={{ animationDelay: `${technologies.indexOf(tech) * 0.4}s` }}
              >
                {tech.icon}
              </motion.div>
              <h3 className="text-sm font-medium text-gray-500 uppercase tracking-wide">{t(tech.categoryKey)}</h3>
            </div>

            {/* Tech Items */}
            <motion.ul
              variants={containerVariants}
              initial="hidden"
              whileInView="visible"
              viewport={{ once: true }}
              className="relative space-y-2.5"
            >
              {tech.items.map((item, itemIndex) => (
                <motion.li
                  key={itemIndex}
                  variants={listItemVariants}
                  className="flex items-center gap-2 text-sm text-gray-700 group-hover:text-gray-900 transition-colors duration-300"
                >
                  <span className="w-1.5 h-1.5 rounded-full bg-gradient-to-r from-[#0f766e] to-[#14b8a6] opacity-60 group-hover:opacity-100 transition-opacity duration-300" />
                  {item}
                </motion.li>
              ))}
            </motion.ul>
          </motion.div>
        ))}
      </div>
    </motion.div>
  );
};
