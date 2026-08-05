'use client';

import { HTMLAttributes } from 'react';
import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

interface FooterProps extends HTMLAttributes<HTMLElement> {}

export const Footer = ({ className = '', ...props }: FooterProps) => {
  const t = useTranslations('footer');

  return (
    <motion.footer
      initial={{ opacity: 0, y: 20 }}
      whileInView={{ opacity: 1, y: 0 }}
      viewport={{ once: true, margin: '-20px' }}
      transition={{ duration: 0.5, ease: [0.22, 1, 0.36, 1] }}
      className={`bg-gray-50 border-t border-gray-200 py-8 ${className}`}
      {...props}
    >
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex flex-col md:flex-row items-center justify-between gap-4">
          <div className="text-sm text-gray-500">
            <span>{t('assignment')}</span>
            <span className="mx-2">•</span>
            <span>{t('product')}</span>
          </div>
          <div className="text-sm text-gray-400">
            {t('builtWith')}
          </div>
        </div>
      </div>
    </motion.footer>
  );
};
