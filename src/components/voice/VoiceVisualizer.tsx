'use client';

import { motion, AnimatePresence } from 'framer-motion';
import { useMemo } from 'react';

interface VoiceVisualizerProps {
  isRecording: boolean;
  isProcessing: boolean;
  isSpeaking: boolean;
}

export const VoiceVisualizer = ({
  isRecording,
  isProcessing,
  isSpeaking,
}: VoiceVisualizerProps) => {
  const isActive = isRecording || isProcessing || isSpeaking;

  // State-specific gradient configurations
  const gradientConfig = useMemo(() => {
    if (isRecording) {
      return {
        primary: 'rgb(239, 68, 68)',
        secondary: 'rgb(220, 38, 38)',
        accent: 'rgb(248, 113, 113)',
        glow: 'rgba(239, 68, 68, 0.4)',
        layer1: `conic-gradient(
          rgb(254, 202, 202) 0deg,
          rgb(252, 165, 165) 60deg,
          rgb(239, 68, 68) 120deg,
          rgb(220, 38, 38) 180deg,
          rgb(185, 28, 28) 240deg,
          rgb(252, 165, 165) 300deg,
          rgb(254, 202, 202) 360deg
        )`,
        layer2: `conic-gradient(
          rgb(254, 226, 226) 0deg,
          rgb(254, 202, 202) 90deg,
          rgb(252, 165, 165) 180deg,
          rgb(254, 202, 202) 270deg,
          rgb(254, 226, 226) 360deg
        )`,
      };
    }
    if (isProcessing) {
      return {
        primary: 'rgb(245, 158, 11)',
        secondary: 'rgb(217, 119, 6)',
        accent: 'rgb(251, 191, 36)',
        glow: 'rgba(245, 158, 11, 0.4)',
        layer1: `conic-gradient(
          rgb(254, 243, 199) 0deg,
          rgb(253, 230, 138) 60deg,
          rgb(252, 211, 77) 120deg,
          rgb(245, 158, 11) 180deg,
          rgb(217, 119, 6) 240deg,
          rgb(253, 230, 138) 300deg,
          rgb(254, 243, 199) 360deg
        )`,
        layer2: `conic-gradient(
          rgb(255, 251, 235) 0deg,
          rgb(254, 243, 199) 90deg,
          rgb(253, 230, 138) 180deg,
          rgb(254, 243, 199) 270deg,
          rgb(255, 251, 235) 360deg
        )`,
      };
    }
    // Default teal (idle or speaking)
    return {
      primary: 'rgb(15, 118, 110)',
      secondary: 'rgb(20, 184, 166)',
      accent: 'rgb(45, 212, 191)',
      glow: 'rgba(15, 118, 110, 0.35)',
      layer1: `conic-gradient(
        rgb(221, 237, 240) 0deg,
        rgb(153, 246, 228) 54.89deg,
        rgb(45, 212, 191) 106.7deg,
        rgb(20, 184, 166) 162deg,
        rgb(15, 118, 110) 220deg,
        rgb(94, 234, 212) 280deg,
        rgb(204, 251, 241) 360deg
      )`,
      layer2: `conic-gradient(
        rgb(240, 253, 250) 0deg,
        rgb(204, 251, 241) 90deg,
        rgb(153, 246, 228) 180deg,
        rgb(204, 251, 241) 270deg,
        rgb(240, 253, 250) 360deg
      )`,
    };
  }, [isRecording, isProcessing]);

  return (
    <div className="relative w-48 h-48 flex items-center justify-center">
      {/* Ambient glow background */}
      <motion.div
        className="absolute inset-0 rounded-full"
        animate={{
          boxShadow: isActive
            ? `0 0 60px 20px ${gradientConfig.glow}`
            : `0 0 40px 10px ${gradientConfig.glow}`,
        }}
        transition={{ duration: 0.5, ease: 'easeInOut' }}
      />

      {/* Layer 1 - Primary gradient orb */}
      <motion.div
        className="absolute inset-0 overflow-hidden rounded-full"
        style={{
          filter: 'blur(30px)',
          willChange: 'transform',
        }}
        animate={{
          rotate: [0, 360],
          scale: isActive ? [1, 1.05, 1] : 1,
        }}
        transition={{
          rotate: {
            duration: 20,
            repeat: Infinity,
            ease: 'linear',
          },
          scale: {
            duration: 2,
            repeat: Infinity,
            ease: 'easeInOut',
          },
        }}
      >
        <div
          className="absolute top-1/2 left-1/2 w-[130%] h-[130%]"
          style={{
            transform: 'translate(-50%, -50%)',
            background: gradientConfig.layer1,
            opacity: 0.7,
            borderRadius: '50%',
          }}
        />
      </motion.div>

      {/* Layer 2 - Secondary gradient orb (counter-rotating) */}
      <motion.div
        className="absolute inset-0 overflow-hidden rounded-full"
        style={{
          filter: 'blur(25px)',
          willChange: 'transform',
        }}
        animate={{
          rotate: [0, -360],
        }}
        transition={{
          duration: 15,
          repeat: Infinity,
          ease: 'linear',
        }}
      >
        <div
          className="absolute top-1/2 left-1/2 w-[110%] h-[110%]"
          style={{
            transform: 'translate(-50%, -50%)',
            background: gradientConfig.layer2,
            opacity: 0.5,
            borderRadius: '50%',
          }}
        />
      </motion.div>

      {/* Pulse rings for active state */}
      <AnimatePresence>
        {isActive && (
          <>
            <motion.div
              className="absolute w-full h-full rounded-full"
              style={{
                border: `2px solid ${gradientConfig.primary}`,
                opacity: 0.3,
              }}
              initial={{ scale: 0.8, opacity: 0 }}
              animate={{
                scale: [0.8, 1.3],
                opacity: [0.4, 0],
              }}
              exit={{ opacity: 0 }}
              transition={{
                duration: 2,
                repeat: Infinity,
                ease: 'easeOut',
              }}
            />
            <motion.div
              className="absolute w-full h-full rounded-full"
              style={{
                border: `2px solid ${gradientConfig.secondary}`,
                opacity: 0.2,
              }}
              initial={{ scale: 0.8, opacity: 0 }}
              animate={{
                scale: [0.8, 1.2],
                opacity: [0.3, 0],
              }}
              exit={{ opacity: 0 }}
              transition={{
                duration: 2,
                repeat: Infinity,
                ease: 'easeOut',
                delay: 0.5,
              }}
            />
          </>
        )}
      </AnimatePresence>

      {/* Main circle - glassmorphism effect */}
      <motion.div
        className="relative w-28 h-28 rounded-full flex items-center justify-center overflow-hidden"
        style={{
          background: `linear-gradient(135deg, ${gradientConfig.primary}, ${gradientConfig.secondary})`,
          boxShadow: `
            0 10px 40px -10px ${gradientConfig.glow},
            inset 0 1px 1px rgba(255, 255, 255, 0.3)
          `,
        }}
        animate={
          isActive
            ? {
                scale: [1, 1.04, 1],
              }
            : {
                scale: [1, 1.02, 1],
              }
        }
        transition={{
          duration: isActive ? 1.5 : 3,
          repeat: Infinity,
          ease: 'easeInOut',
        }}
      >
        {/* Inner glass overlay */}
        <div
          className="absolute inset-0 rounded-full"
          style={{
            background:
              'linear-gradient(135deg, rgba(255,255,255,0.2) 0%, rgba(255,255,255,0.05) 50%, transparent 100%)',
          }}
        />

        {/* Icon container */}
        <div className="relative z-10 flex items-center justify-center">
          <AnimatePresence mode="wait">
            {isRecording && (
              <motion.div
                key="recording"
                className="flex items-center justify-center"
                initial={{ scale: 0, opacity: 0 }}
                animate={{ scale: 1, opacity: 1 }}
                exit={{ scale: 0, opacity: 0 }}
                transition={{ duration: 0.2 }}
              >
                <motion.div
                  animate={{ scale: [1, 1.15, 1] }}
                  transition={{ duration: 0.8, repeat: Infinity, ease: 'easeInOut' }}
                >
                  {/* Microphone icon */}
                  <svg
                    className="w-10 h-10 text-white drop-shadow-lg"
                    fill="currentColor"
                    viewBox="0 0 24 24"
                  >
                    <path d="M12 14c1.66 0 2.99-1.34 2.99-3L15 5c0-1.66-1.34-3-3-3S9 3.34 9 5v6c0 1.66 1.34 3 3 3zm5.3-3c0 3-2.54 5.1-5.3 5.1S6.7 14 6.7 11H5c0 3.41 2.72 6.23 6 6.72V21h2v-3.28c3.28-.48 6-3.3 6-6.72h-1.7z" />
                  </svg>
                </motion.div>
              </motion.div>
            )}

            {isProcessing && (
              <motion.div
                key="processing"
                initial={{ scale: 0, opacity: 0 }}
                animate={{ scale: 1, opacity: 1 }}
                exit={{ scale: 0, opacity: 0 }}
                transition={{ duration: 0.2 }}
              >
                <motion.div
                  animate={{ rotate: 360 }}
                  transition={{ duration: 1.2, repeat: Infinity, ease: 'linear' }}
                >
                  {/* Processing spinner */}
                  <svg
                    className="w-10 h-10 text-white drop-shadow-lg"
                    fill="none"
                    viewBox="0 0 24 24"
                  >
                    <circle
                      cx="12"
                      cy="12"
                      r="9"
                      stroke="currentColor"
                      strokeWidth="2.5"
                      strokeLinecap="round"
                      strokeDasharray="28 56"
                      opacity="0.9"
                    />
                  </svg>
                </motion.div>
              </motion.div>
            )}

            {isSpeaking && (
              <motion.div
                key="speaking"
                className="flex items-center gap-1"
                initial={{ scale: 0, opacity: 0 }}
                animate={{ scale: 1, opacity: 1 }}
                exit={{ scale: 0, opacity: 0 }}
                transition={{ duration: 0.2 }}
              >
                {[0, 1, 2, 3, 4].map((i) => (
                  <motion.div
                    key={i}
                    className="w-1.5 bg-white rounded-full shadow-sm"
                    style={{
                      boxShadow: '0 0 8px rgba(255,255,255,0.5)',
                    }}
                    animate={{
                      height: ['10px', '26px', '10px'],
                      opacity: [0.7, 1, 0.7],
                    }}
                    transition={{
                      duration: 0.5,
                      repeat: Infinity,
                      delay: i * 0.08,
                      ease: 'easeInOut',
                    }}
                  />
                ))}
              </motion.div>
            )}

            {!isActive && (
              <motion.div
                key="idle"
                initial={{ scale: 0, opacity: 0 }}
                animate={{ scale: 1, opacity: 1 }}
                exit={{ scale: 0, opacity: 0 }}
                transition={{ duration: 0.2 }}
              >
                {/* Phone icon */}
                <svg
                  className="w-10 h-10 text-white drop-shadow-lg"
                  fill="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path d="M20.01 15.38c-1.23 0-2.42-.2-3.53-.56a.977.977 0 00-1.01.24l-1.57 1.97c-2.83-1.35-5.48-3.9-6.89-6.83l1.95-1.66c.27-.28.35-.67.24-1.02-.37-1.11-.56-2.3-.56-3.53 0-.54-.45-.99-.99-.99H4.19C3.65 3 3 3.24 3 3.99 3 13.28 10.73 21 20.01 21c.71 0 .99-.63.99-1.18v-3.45c0-.54-.45-.99-.99-.99z" />
                </svg>
              </motion.div>
            )}
          </AnimatePresence>
        </div>
      </motion.div>
    </div>
  );
};
