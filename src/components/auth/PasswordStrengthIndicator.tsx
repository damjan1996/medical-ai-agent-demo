'use client';

import { useMemo } from 'react';
import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { calculatePasswordStrength, PasswordStrength } from '@/lib/auth/password-strength';

interface PasswordStrengthIndicatorProps {
  password: string;
}

export function PasswordStrengthIndicator({ password }: PasswordStrengthIndicatorProps) {
  const t = useTranslations('auth.passwordStrength');

  const strength: PasswordStrength = useMemo(
    () => calculatePasswordStrength(password),
    [password]
  );

  // Don't show indicator for empty password
  if (!password) {
    return null;
  }

  const getStrengthColor = (level: string) => {
    switch (level) {
      case 'weak':
        return 'bg-red-500';
      case 'fair':
        return 'bg-yellow-500';
      case 'good':
        return 'bg-blue-500';
      case 'strong':
        return 'bg-green-500';
      default:
        return 'bg-gray-300';
    }
  };

  const getStrengthTextColor = (level: string) => {
    switch (level) {
      case 'weak':
        return 'text-red-600';
      case 'fair':
        return 'text-yellow-600';
      case 'good':
        return 'text-blue-600';
      case 'strong':
        return 'text-green-600';
      default:
        return 'text-gray-600';
    }
  };

  const getStrengthWidth = (score: number) => {
    return `${(score / 5) * 100}%`;
  };

  return (
    <motion.div
      initial={{ opacity: 0, y: -10 }}
      animate={{ opacity: 1, y: 0 }}
      className="mt-2 space-y-3"
    >
      {/* Strength Bar */}
      <div>
        <div className="flex items-center justify-between mb-2">
          <span className="text-sm text-gray-700">{t('label')}</span>
          <span className={`text-sm font-medium ${getStrengthTextColor(strength.level)}`}>
            {t(strength.level)}
          </span>
        </div>
        <div className="h-2 bg-gray-200 rounded-full overflow-hidden">
          <motion.div
            className={`h-full ${getStrengthColor(strength.level)} transition-colors duration-300`}
            initial={{ width: 0 }}
            animate={{ width: getStrengthWidth(strength.score) }}
            transition={{ duration: 0.3 }}
          />
        </div>
      </div>

      {/* Requirements Checklist */}
      <div className="space-y-2">
        {strength.requirements.map((requirement) => (
          <motion.div
            key={requirement.id}
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            className="flex items-center gap-2"
          >
            <div
              className={`w-4 h-4 rounded-full flex items-center justify-center transition-colors ${
                requirement.met
                  ? 'bg-green-100'
                  : 'bg-gray-100'
              }`}
            >
              {requirement.met && (
                <svg
                  className="w-3 h-3 text-green-600"
                  fill="none"
                  stroke="currentColor"
                  viewBox="0 0 24 24"
                >
                  <path
                    strokeLinecap="round"
                    strokeLinejoin="round"
                    strokeWidth={2}
                    d="M5 13l4 4L19 7"
                  />
                </svg>
              )}
            </div>
            <span
              className={`text-sm transition-colors ${
                requirement.met ? 'text-green-700' : 'text-gray-500'
              }`}
            >
              {t(`requirements.${requirement.id}`)}
            </span>
          </motion.div>
        ))}
      </div>
    </motion.div>
  );
}
