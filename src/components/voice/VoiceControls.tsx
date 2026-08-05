'use client';

import { motion, AnimatePresence } from 'framer-motion';
import { useTranslations } from 'next-intl';

interface VoiceControlsProps {
  isRecording: boolean;
  isProcessing: boolean;
  isSpeaking: boolean;
  onStartRecording: () => void;
  onStopRecording: () => void;
  locale: string;
}

// Animation variants for smooth state transitions
const buttonVariants = {
  idle: {
    scale: 1,
    boxShadow: '0 4px 14px 0 rgba(15, 118, 110, 0.25)',
  },
  hover: {
    scale: 1.03,
    boxShadow: '0 6px 20px 0 rgba(15, 118, 110, 0.35)',
  },
  tap: {
    scale: 0.97,
  },
  recording: {
    scale: 1,
    boxShadow: '0 4px 14px 0 rgba(239, 68, 68, 0.35)',
  },
  recordingHover: {
    scale: 1.03,
    boxShadow: '0 6px 20px 0 rgba(239, 68, 68, 0.45)',
  },
  disabled: {
    scale: 1,
    boxShadow: '0 2px 8px 0 rgba(0, 0, 0, 0.08)',
  },
};

const iconVariants = {
  initial: { opacity: 0, scale: 0.8 },
  animate: { opacity: 1, scale: 1 },
  exit: { opacity: 0, scale: 0.8 },
};

// Microphone Icon Component
const MicrophoneIcon = () => (
  <svg className="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
    <path d="M12 14c1.66 0 2.99-1.34 2.99-3L15 5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3zm5.3-3c0 3-2.54 5.1-5.3 5.1S6.7 14 6.7 11H5c0 3.41 2.72 6.23 6 6.72V21h2v-3.28c3.28-.48 6-3.3 6-6.72h-1.7z" />
  </svg>
);

// Recording Indicator Component
const RecordingIndicator = () => (
  <span className="relative flex h-3 w-3">
    <span className="animate-ping absolute inline-flex h-full w-full rounded-full bg-white opacity-75" />
    <span className="relative inline-flex rounded-full h-3 w-3 bg-white" />
  </span>
);

// Processing Spinner Component
const ProcessingSpinner = () => (
  <svg className="w-5 h-5 animate-spin" viewBox="0 0 24 24">
    <circle
      className="opacity-25"
      cx="12"
      cy="12"
      r="10"
      stroke="currentColor"
      strokeWidth="4"
      fill="none"
    />
    <path
      className="opacity-75"
      fill="currentColor"
      d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
    />
  </svg>
);

// Speaking Bars Animation Component
const SpeakingBars = () => (
  <div className="flex items-center gap-0.5 h-5">
    {[0, 1, 2, 3].map((i) => (
      <motion.div
        key={i}
        className="w-1 bg-current rounded-full"
        animate={{
          height: ['6px', '14px', '6px'],
          opacity: [0.6, 1, 0.6],
        }}
        transition={{
          duration: 0.6,
          repeat: Infinity,
          delay: i * 0.1,
          ease: 'easeInOut',
        }}
      />
    ))}
  </div>
);

export const VoiceControls = ({
  isRecording,
  isProcessing,
  isSpeaking,
  onStartRecording,
  onStopRecording,
}: VoiceControlsProps) => {
  const t = useTranslations('voice');
  const isDisabled = isProcessing || isSpeaking;

  const handleClick = () => {
    if (isRecording) {
      onStopRecording();
    } else {
      onStartRecording();
    }
  };

  // Determine button state for styling
  const getButtonStyles = () => {
    if (isRecording) {
      return 'bg-gradient-to-r from-red-500 to-red-600 text-white';
    }
    if (isProcessing) {
      return 'bg-gradient-to-r from-amber-400 to-amber-500 text-amber-900';
    }
    if (isSpeaking) {
      return 'bg-gradient-to-r from-emerald-500 to-emerald-600 text-white';
    }
    return 'bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white';
  };

  // Determine animation variant based on state
  const getVariant = () => {
    if (isDisabled) return 'disabled';
    if (isRecording) return 'recording';
    return 'idle';
  };

  const getHoverVariant = () => {
    if (isDisabled) return 'disabled';
    if (isRecording) return 'recordingHover';
    return 'hover';
  };

  return (
    <motion.button
      variants={buttonVariants}
      initial={getVariant()}
      animate={getVariant()}
      whileHover={getHoverVariant()}
      whileTap={isDisabled ? 'disabled' : 'tap'}
      onClick={handleClick}
      disabled={isDisabled}
      transition={{
        type: 'spring',
        stiffness: 400,
        damping: 25,
      }}
      className={`
        relative px-8 py-4 rounded-full font-medium
        transition-colors duration-300 ease-out
        focus:outline-none focus:ring-2 focus:ring-offset-2 focus:ring-[#0f766e]
        ${getButtonStyles()}
        ${isDisabled ? 'cursor-not-allowed' : 'cursor-pointer'}
      `}
    >
      {/* Glow effect ring for active states */}
      {(isRecording || isSpeaking) && (
        <motion.span
          className={`absolute inset-0 rounded-full ${
            isRecording ? 'bg-red-500' : 'bg-emerald-500'
          }`}
          initial={{ opacity: 0, scale: 1 }}
          animate={{
            opacity: [0.3, 0, 0.3],
            scale: [1, 1.15, 1],
          }}
          transition={{
            duration: 1.5,
            repeat: Infinity,
            ease: 'easeInOut',
          }}
        />
      )}

      <span className="relative flex items-center justify-center gap-3">
        <AnimatePresence mode="wait">
          {isRecording ? (
            <motion.span
              key="recording"
              variants={iconVariants}
              initial="initial"
              animate="animate"
              exit="exit"
              transition={{ duration: 0.2 }}
              className="flex items-center gap-3"
            >
              <RecordingIndicator />
              {t('stopRecording')}
            </motion.span>
          ) : isProcessing ? (
            <motion.span
              key="processing"
              variants={iconVariants}
              initial="initial"
              animate="animate"
              exit="exit"
              transition={{ duration: 0.2 }}
              className="flex items-center gap-3"
            >
              <ProcessingSpinner />
              {t('processing')}
            </motion.span>
          ) : isSpeaking ? (
            <motion.span
              key="speaking"
              variants={iconVariants}
              initial="initial"
              animate="animate"
              exit="exit"
              transition={{ duration: 0.2 }}
              className="flex items-center gap-3"
            >
              <SpeakingBars />
              {t('speaking')}
            </motion.span>
          ) : (
            <motion.span
              key="idle"
              variants={iconVariants}
              initial="initial"
              animate="animate"
              exit="exit"
              transition={{ duration: 0.2 }}
              className="flex items-center gap-3"
            >
              <MicrophoneIcon />
              {t('startRecording')}
            </motion.span>
          )}
        </AnimatePresence>
      </span>
    </motion.button>
  );
};
