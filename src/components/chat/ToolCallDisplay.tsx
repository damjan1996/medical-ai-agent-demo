'use client';

import { memo } from 'react';
import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';

interface ToolCall {
  tool: string;
  input: Record<string, unknown>;
  timestamp: string;
}

interface ToolCallDisplayProps {
  toolCalls: ToolCall[];
}

const toolKeys: Record<string, { key: string; icon: string }> = {
  get_medication_info: { key: 'medicationLookup', icon: '💊' },
  check_stock: { key: 'stockCheck', icon: '📦' },
  get_alternatives: { key: 'findingAlternatives', icon: '🔄' },
  check_interactions: { key: 'interactionCheck', icon: '⚠️' },
  transfer_to_pharmacist: { key: 'pharmacistTransfer', icon: '👨‍⚕️' },
};

export const ToolCallDisplay = memo(({ toolCalls }: ToolCallDisplayProps) => {
  const t = useTranslations('tools');

  if (!toolCalls || toolCalls.length === 0) return null;

  return (
    <motion.div
      initial={{ opacity: 0, height: 0 }}
      animate={{ opacity: 1, height: 'auto' }}
      className="flex flex-wrap gap-2 mt-2 ml-4"
    >
      {toolCalls.map((call, index) => {
        const toolInfo = toolKeys[call.tool] || { key: call.tool, icon: '🔧' };
        const label = toolKeys[call.tool] ? t(toolInfo.key) : call.tool;

        return (
          <div
            key={index}
            className="inline-flex items-center gap-1.5 px-3 py-1.5 bg-gray-50 rounded-full text-xs text-gray-600 border border-gray-100"
          >
            <span>{toolInfo.icon}</span>
            <span>{label}</span>
          </div>
        );
      })}
    </motion.div>
  );
});
