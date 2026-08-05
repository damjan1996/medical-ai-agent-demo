'use client';

import { motion, HTMLMotionProps } from 'framer-motion';
import { forwardRef, ReactNode } from 'react';

interface BadgeProps extends Omit<HTMLMotionProps<'span'>, 'ref' | 'children'> {
  variant?: 'default' | 'success' | 'warning' | 'error' | 'info' | 'primary';
  size?: 'sm' | 'md' | 'lg';
  dot?: boolean;
  children?: ReactNode;
}

// Spring animation config for smooth hover
const springTransition = {
  type: 'spring' as const,
  stiffness: 400,
  damping: 17,
};

export const Badge = forwardRef<HTMLSpanElement, BadgeProps>(
  ({ variant = 'default', size = 'md', dot = false, className = '', children, ...props }, ref) => {
    const variants = {
      default: 'bg-gray-100/80 text-gray-700 border-gray-200',
      success: 'bg-green-50 text-green-700 border-green-200',
      warning: 'bg-amber-50 text-amber-700 border-amber-200',
      error: 'bg-red-50 text-red-700 border-red-200',
      info: 'bg-blue-50 text-blue-700 border-blue-200',
      primary: 'bg-gradient-to-r from-[#0f766e]/10 to-[#14b8a6]/10 text-[#0f766e] border-[#0f766e]/20',
    };

    const dotColors = {
      default: 'bg-gray-400',
      success: 'bg-green-500',
      warning: 'bg-amber-500',
      error: 'bg-red-500',
      info: 'bg-blue-500',
      primary: 'bg-gradient-to-r from-[#0f766e] to-[#14b8a6]',
    };

    const sizes = {
      sm: 'px-2 py-0.5 text-xs',
      md: 'px-2.5 py-1 text-xs',
      lg: 'px-3 py-1.5 text-sm',
    };

    return (
      <motion.span
        ref={ref}
        whileHover={{ scale: 1.05 }}
        transition={springTransition}
        className={`inline-flex items-center rounded-full font-medium border backdrop-blur-sm ${variants[variant]} ${sizes[size]} ${className}`}
        {...props}
      >
        {dot && (
          <span
            className={`w-1.5 h-1.5 rounded-full mr-1.5 flex-shrink-0 ${dotColors[variant]}`}
          />
        )}
        {children}
      </motion.span>
    );
  }
);

Badge.displayName = 'Badge';
