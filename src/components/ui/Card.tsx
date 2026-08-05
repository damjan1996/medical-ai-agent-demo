'use client';

import { motion, HTMLMotionProps } from 'framer-motion';
import { forwardRef } from 'react';

interface CardProps extends Omit<HTMLMotionProps<'div'>, 'ref'> {
  variant?: 'default' | 'outlined' | 'elevated';
  interactive?: boolean;
}

// Spring animation config for smooth hover
const springTransition = {
  type: 'spring' as const,
  stiffness: 400,
  damping: 17,
};

export const Card = forwardRef<HTMLDivElement, CardProps>(
  ({ variant = 'default', interactive = false, className = '', children, ...props }, ref) => {
    const baseStyles = 'rounded-2xl p-6 transition-shadow duration-300';

    const variants = {
      default: 'bg-white/80 backdrop-blur-sm',
      outlined: 'bg-white border border-gray-200 hover:border-gray-300',
      elevated: 'bg-white shadow-lg shadow-gray-200/50 hover:shadow-xl hover:shadow-gray-200/60',
    };

    const interactiveStyles = interactive
      ? 'cursor-pointer hover:shadow-lg hover:shadow-[#0f766e]/10'
      : '';

    return (
      <motion.div
        ref={ref}
        whileHover={interactive ? { scale: 1.02, y: -4 } : undefined}
        whileTap={interactive ? { scale: 0.99 } : undefined}
        transition={springTransition}
        className={`${baseStyles} ${variants[variant]} ${interactiveStyles} ${className}`}
        {...props}
      >
        {children}
      </motion.div>
    );
  }
);

Card.displayName = 'Card';
