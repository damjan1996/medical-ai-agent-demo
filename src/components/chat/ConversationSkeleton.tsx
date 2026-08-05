'use client';

import { motion } from 'framer-motion';

interface ConversationSkeletonProps {
  className?: string;
}

export function ConversationSkeleton({ className = '' }: ConversationSkeletonProps) {
  const renderSkeletonGroup = (itemCount: number) => (
    <div className="mb-4">
      {/* Group title skeleton */}
      <div className="px-3 py-2">
        <div className="h-3 w-16 bg-gray-200 rounded animate-pulse" />
      </div>

      {/* Skeleton items */}
      <div className="space-y-1">
        {Array.from({ length: itemCount }).map((_, index) => (
          <motion.div
            key={index}
            initial={{ opacity: 0 }}
            animate={{ opacity: 1 }}
            transition={{ delay: index * 0.1 }}
            className="px-3 py-2.5 rounded-lg bg-gray-50"
          >
            <div className="flex items-center gap-3">
              {/* Icon skeleton */}
              <div className="w-5 h-5 bg-gray-200 rounded animate-pulse" />

              {/* Text skeleton */}
              <div className="flex-1">
                <div className="h-4 bg-gray-200 rounded animate-pulse" style={{ width: `${60 + Math.random() * 30}%` }} />
              </div>
            </div>
          </motion.div>
        ))}
      </div>
    </div>
  );

  return (
    <div className={`px-2 ${className}`}>
      {/* Today section - 3 items */}
      {renderSkeletonGroup(3)}

      {/* Yesterday section - 2 items */}
      {renderSkeletonGroup(2)}

      {/* Previous 7 days section - 2 items */}
      {renderSkeletonGroup(2)}
    </div>
  );
}
