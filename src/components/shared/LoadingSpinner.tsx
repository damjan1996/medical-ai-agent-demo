'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

interface LoadingSpinnerProps {
  size?: 'sm' | 'md' | 'lg';
  className?: string;
}

export const LoadingSpinner = ({ size = 'md', className = '' }: LoadingSpinnerProps) => {
  const t = useTranslations('accessibility');
  const sizeClasses = {
    sm: 'w-4 h-4',
    md: 'w-8 h-8',
    lg: 'w-12 h-12',
  };

  return (
    <div
      role="status"
      aria-live="polite"
      aria-busy="true"
      className="inline-flex items-center justify-center"
    >
      <motion.div
        className={`${sizeClasses[size]} ${className}`}
        animate={{ rotate: 360 }}
        transition={{
          duration: 1,
          repeat: Infinity,
          ease: 'linear',
        }}
      >
        <div className="w-full h-full border-2 border-gray-200 border-t-gray-800 rounded-full" />
      </motion.div>
      <span className="sr-only">{t('loading')}</span>
    </div>
  );
};
