'use client';

import { useState } from 'react';
import { AnimatePresence } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Badge } from '@/components/ui/Badge';
import { LogViewer } from './LogViewer';

interface Message {
  role: 'user' | 'assistant';
  content: string;
}

interface ToolCall {
  tool: string;
  input: Record<string, unknown>;
  timestamp: string;
}

interface ConversationLog {
  id: string;
  session_id: string;
  channel: 'voice' | 'chat';
  language: string;
  messages: Message[];
  tool_calls: ToolCall[];
  started_at: string;
  ended_at: string | null;
  metadata: Record<string, unknown>;
}

interface ConversationTableProps {
  logs: ConversationLog[];
  onRefresh: () => void;
}

const channelColors: Record<string, 'info' | 'success'> = {
  chat: 'info',
  voice: 'success',
};

export const ConversationTable = ({ logs, onRefresh }: ConversationTableProps) => {
  const t = useTranslations('admin');
  const tLang = useTranslations('languages');
  const [selectedLog, setSelectedLog] = useState<ConversationLog | null>(null);

  const formatDate = (dateString: string) => {
    return new Date(dateString).toLocaleString();
  };

  return (
    <div>
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-2xl font-light">{t('title')}</h1>
        <button
          onClick={onRefresh}
          className="px-4 py-2 text-sm bg-gray-100 hover:bg-gray-200 rounded-lg transition-colors"
        >
          {t('refresh')}
        </button>
      </div>

      {logs.length === 0 ? (
        <div className="text-center py-12 text-gray-500">
          <p>{t('noLogs')}</p>
        </div>
      ) : (
        <div className="bg-white rounded-xl border border-gray-100 overflow-hidden">
          <table className="w-full">
            <thead className="bg-gray-50">
              <tr>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('session')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('channel')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('language')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('messages')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('toolCalls')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('startedAt')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('actions')}
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {logs.map((log) => (
                <tr key={log.id} className="hover:bg-gray-50">
                  <td className="px-4 py-4 text-sm text-gray-900">
                    <code className="text-xs bg-gray-100 px-2 py-1 rounded">
                      {log.session_id.slice(0, 8)}...
                    </code>
                  </td>
                  <td className="px-4 py-4">
                    <Badge variant={channelColors[log.channel]}>
                      {log.channel}
                    </Badge>
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {tLang(log.language)}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {log.messages?.length || 0}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {log.tool_calls?.length || 0}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {formatDate(log.started_at)}
                  </td>
                  <td className="px-4 py-4">
                    <button
                      onClick={() => setSelectedLog(log)}
                      className="text-sm text-blue-600 hover:text-blue-800"
                    >
                      {t('view')}
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      {/* Log Viewer Modal */}
      <AnimatePresence>
        {selectedLog && (
          <LogViewer log={selectedLog} onClose={() => setSelectedLog(null)} />
        )}
      </AnimatePresence>
    </div>
  );
};
