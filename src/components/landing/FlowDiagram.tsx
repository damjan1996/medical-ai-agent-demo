'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

const voiceSteps = [
  { key: 'userSpeaks', icon: '🎤' },
  { key: 'deepgram', icon: '📝' },
  { key: 'claude', icon: '🧠' },
  { key: 'elevenlabs', icon: '🔊' },
  { key: 'audioResponse', icon: '🎧' },
];

const chatSteps = [
  { key: 'userTypes', icon: '⌨️' },
  { key: 'apiRequest', icon: '📡' },
  { key: 'claude', icon: '🧠' },
  { key: 'toolCalls', icon: '🔧' },
  { key: 'textResponse', icon: '💬' },
];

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

const stepVariants = {
  hidden: { opacity: 0, x: -20 },
  visible: {
    opacity: 1,
    x: 0,
    transition: {
      duration: 0.4,
      ease: [0.22, 1, 0.36, 1] as const,
    },
  },
};

export const FlowDiagram = () => {
  const t = useTranslations('architecture');

  const flows = [
    { titleKey: 'voiceFlow', steps: voiceSteps, gradient: 'from-[#0f766e] to-[#14b8a6]' },
    { titleKey: 'chatFlow', steps: chatSteps, gradient: 'from-[#14b8a6] to-[#0ea5e9]' },
  ];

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

      {/* Flow Cards */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-8 lg:gap-12">
        {flows.map((flow, flowIndex) => (
          <motion.div
            key={flowIndex}
            variants={cardVariants}
            whileHover={{
              y: -4,
              transition: { type: 'spring', stiffness: 400, damping: 17 },
            }}
            className="group relative bg-white/80 backdrop-blur-sm border border-gray-100 rounded-2xl p-5 sm:p-8 shadow-sm hover:shadow-xl hover:border-gray-200 transition-all duration-300"
          >
            {/* Gradient overlay */}
            <div className="absolute inset-0 rounded-2xl bg-gradient-to-br from-[#0f766e]/5 to-[#14b8a6]/5 opacity-0 group-hover:opacity-100 transition-opacity duration-300" />

            {/* Flow Title */}
            <div className="relative mb-8">
              <h3 className="text-xl font-medium text-center text-gray-900 flex items-center justify-center gap-3">
                <span
                  className={`w-2 h-2 rounded-full bg-gradient-to-r ${flow.gradient}`}
                  style={{ flexShrink: 0 }}
                />
                {t(flow.titleKey)}
              </h3>
            </div>

            {/* Steps */}
            <motion.div
              variants={containerVariants}
              initial="hidden"
              whileInView="visible"
              viewport={{ once: true }}
              className="relative flex flex-col gap-3"
            >
              {flow.steps.map((step, stepIndex) => (
                <motion.div
                  key={stepIndex}
                  variants={stepVariants}
                  className="group/step flex items-center gap-4 py-2"
                >
                  {/* Icon Box */}
                  <motion.div
                    whileHover={{ scale: 1.1 }}
                    transition={{ type: 'spring', stiffness: 400, damping: 17 }}
                    className="flex items-center justify-center w-12 h-12 bg-gradient-to-br from-gray-50 to-gray-100 group-hover/step:from-[#0f766e]/10 group-hover/step:to-[#14b8a6]/10 border border-gray-100 group-hover/step:border-[#0f766e]/20 rounded-xl text-2xl shadow-sm transition-all duration-300"
                  >
                    {step.icon}
                  </motion.div>

                  {/* Connecting Line */}
                  <div className="flex-1 h-px relative overflow-hidden">
                    <div className="absolute inset-0 bg-gray-200" />
                    <motion.div
                      initial={{ scaleX: 0 }}
                      whileInView={{ scaleX: 1 }}
                      viewport={{ once: true }}
                      transition={{ delay: 0.2 + stepIndex * 0.1, duration: 0.4 }}
                      className={`absolute inset-0 bg-gradient-to-r ${flow.gradient} origin-left opacity-0 group-hover/step:opacity-100 transition-opacity duration-300`}
                    />
                  </div>

                  {/* Step Label */}
                  <span className="text-sm text-gray-600 group-hover/step:text-[#0f766e] transition-colors duration-300 min-w-[80px] sm:min-w-[120px] text-right">
                    {t(`steps.${step.key}`)}
                  </span>

                  {/* Step Number */}
                  <div className="flex items-center justify-center w-6 h-6 text-xs font-medium text-gray-400 bg-gray-50 rounded-full border border-gray-100">
                    {stepIndex + 1}
                  </div>
                </motion.div>
              ))}
            </motion.div>

            {/* Arrow indicating flow direction */}
            <motion.div
              initial={{ opacity: 0, y: 5 }}
              whileInView={{ opacity: 1, y: 0 }}
              viewport={{ once: true }}
              transition={{ delay: 0.5 }}
              className="relative mt-6 flex justify-center"
            >
              <div className="flex items-center gap-2 text-xs text-gray-400">
                <span>Input</span>
                <svg className="w-12 h-4" fill="none" stroke="currentColor" viewBox="0 0 48 16">
                  <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={1.5} d="M0 8h44m0 0l-6-6m6 6l-6 6" />
                </svg>
                <span>Output</span>
              </div>
            </motion.div>
          </motion.div>
        ))}
      </div>
    </motion.div>
  );
};
