'use client';

import { motion } from 'framer-motion';

interface ConicGradientProps {
  className?: string;
}

export const ConicGradient = ({ className = '' }: ConicGradientProps) => {
  return (
    <div
      className={`absolute inset-0 overflow-hidden ${className}`}
      style={{ height: '100%', width: '100%' }}
    >
      {/* Layer 1 - Teal base */}
      <motion.div
        className="absolute inset-0"
        style={{
          filter: 'blur(100px)',
          willChange: 'transform',
        }}
        animate={{
          rotate: [0, 360],
        }}
        transition={{
          duration: 60,
          repeat: Infinity,
          ease: 'linear',
        }}
      >
        <div
          className="absolute top-1/2 left-1/2 w-[150%] h-[150%]"
          style={{
            transform: 'translate(-50%, -50%)',
            background: `conic-gradient(
              rgb(224, 242, 241) 0deg,
              rgb(13, 148, 136) 54.89deg,
              rgb(20, 184, 166) 106.7deg,
              rgb(56, 189, 248) 162deg,
              rgb(153, 246, 228) 252deg,
              rgb(6, 182, 212) 306deg,
              rgb(186, 230, 253) 360deg
            )`,
            opacity: 0.64,
            borderRadius: '50%',
          }}
        />
      </motion.div>

      {/* Layer 2 - Sky tones */}
      <motion.div
        className="absolute inset-0"
        style={{
          filter: 'blur(80px)',
          willChange: 'transform',
        }}
        animate={{
          rotate: [0, -360],
        }}
        transition={{
          duration: 45,
          repeat: Infinity,
          ease: 'linear',
        }}
      >
        <div
          className="absolute top-1/2 left-1/2 w-[120%] h-[120%]"
          style={{
            transform: 'translate(-50%, -50%) scale(0.9)',
            background: `conic-gradient(
              rgb(186, 230, 253) 0deg,
              rgb(125, 211, 252) 90deg,
              rgb(94, 234, 212) 180deg,
              rgb(165, 243, 252) 270deg,
              rgb(186, 230, 253) 360deg
            )`,
            opacity: 0.5,
            borderRadius: '50%',
          }}
        />
      </motion.div>

      {/* Layer 3 - Accent */}
      <motion.div
        className="absolute inset-0"
        style={{
          filter: 'blur(100px)',
          willChange: 'transform',
        }}
        animate={{
          rotate: [0, 360],
          scale: [0.8, 0.9, 0.8],
        }}
        transition={{
          duration: 50,
          repeat: Infinity,
          ease: 'linear',
        }}
      >
        <div
          className="absolute top-1/2 left-1/2 w-[100%] h-[100%]"
          style={{
            transform: 'translate(-50%, -50%)',
            background: `conic-gradient(
              rgb(204, 251, 241) 0deg,
              rgb(45, 212, 191) 120deg,
              rgb(56, 189, 248) 240deg,
              rgb(204, 251, 241) 360deg
            )`,
            opacity: 0.4,
            borderRadius: '50%',
          }}
        />
      </motion.div>
    </div>
  );
};
