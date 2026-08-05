'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Badge } from '@/components/ui/Badge';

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

interface LogViewerProps {
  log: ConversationLog;
  onClose: () => void;
}

export const LogViewer = ({ log, onClose }: LogViewerProps) => {
  const t = useTranslations('admin');
  const tLang = useTranslations('languages');

  return (
    <motion.div
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      onClick={onClose}
    >
      <motion.div
        initial={{ scale: 0.95, opacity: 0 }}
        animate={{ scale: 1, opacity: 1 }}
        exit={{ scale: 0.95, opacity: 0 }}
        className="bg-white rounded-2xl w-full max-w-3xl max-h-[80vh] overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-gray-100">
          <div className="flex items-center gap-3">
            <h2 className="font-medium">{t('details')}</h2>
            <Badge variant={log.channel === 'chat' ? 'info' : 'success'}>
              {log.channel}
            </Badge>
          </div>
          <button
            onClick={onClose}
            className="p-2 hover:bg-gray-100 rounded-lg transition-colors"
          >
            <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        {/* Content */}
        <div className="p-4 overflow-y-auto max-h-[calc(80vh-120px)]">
          {/* Session Info */}
          <div className="mb-6 p-4 bg-gray-50 rounded-xl">
            <div className="grid grid-cols-2 gap-4 text-sm">
              <div>
                <span className="text-gray-500">{t('sessionId')}:</span>
                <code className="ml-2 bg-gray-100 px-2 py-1 rounded text-xs">
                  {log.session_id}
                </code>
              </div>
              <div>
                <span className="text-gray-500">{t('language')}:</span>
                <span className="ml-2">{tLang(log.language)}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('started')}:</span>
                <span className="ml-2">{new Date(log.started_at).toLocaleString()}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('ended')}:</span>
                <span className="ml-2">
                  {log.ended_at ? new Date(log.ended_at).toLocaleString() : t('ongoing')}
                </span>
              </div>
            </div>
          </div>

          {/* Messages */}
          <div className="mb-6">
            <h3 className="text-sm font-medium text-gray-500 mb-3">{t('messages')}</h3>
            <div className="space-y-3">
              {log.messages?.map((message, index) => (
                <div
                  key={index}
                  className={`p-3 rounded-xl ${
                    message.role === 'user'
                      ? 'bg-gray-100 ml-8'
                      : 'bg-blue-50 mr-8'
                  }`}
                >
                  <div className="text-xs text-gray-500 mb-1">
                    {message.role === 'user' ? t('user') : t('assistant')}
                  </div>
                  <p className="text-sm whitespace-pre-wrap">
                    {typeof message.content === 'string'
                      ? message.content
                      : JSON.stringify(message.content)}
                  </p>
                </div>
              ))}
            </div>
          </div>

          {/* Tool Calls */}
          {log.tool_calls && log.tool_calls.length > 0 && (
            <div>
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('toolCalls')}</h3>
              <div className="space-y-3">
                {log.tool_calls.map((call, index) => (
                  <div key={index} className="p-3 bg-yellow-50 rounded-xl">
                    <div className="flex items-center gap-2 mb-2">
                      <Badge variant="warning">{call.tool}</Badge>
                      <span className="text-xs text-gray-500">
                        {new Date(call.timestamp).toLocaleTimeString()}
                      </span>
                    </div>
                    <pre className="text-xs bg-white p-2 rounded overflow-x-auto">
                      {JSON.stringify(call.input, null, 2)}
                    </pre>
                  </div>
                ))}
              </div>
            </div>
          )}
        </div>
      </motion.div>
    </motion.div>
  );
};
