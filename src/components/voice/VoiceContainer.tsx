'use client';

import { useRef, useEffect } from 'react';
import { useTranslations } from 'next-intl';
import { motion, AnimatePresence } from 'framer-motion';
import { useVoice } from '@/hooks/useVoice';
import { VoiceVisualizer } from './VoiceVisualizer';
import { TranscriptDisplay } from './TranscriptDisplay';
import { VoiceControls } from './VoiceControls';

interface VoiceContainerProps {
  locale: string;
}

export const VoiceContainer = ({ locale }: VoiceContainerProps) => {
  const t = useTranslations('voice');
  const historyEndRef = useRef<HTMLDivElement>(null);
  const {
    isRecording,
    isProcessing,
    isSpeaking,
    transcript,
    response,
    startRecording,
    stopRecording,
    conversationHistory,
    clearHistory,
  } = useVoice({
    language: locale,
  });

  // Auto-scroll history when new messages are added
  useEffect(() => {
    historyEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [conversationHistory]);

  const getStatus = () => {
    if (isRecording) return t('listening');
    if (isProcessing) return t('processing');
    if (isSpeaking) return t('speaking');
    return t('tapToSpeak');
  };

  const getStatusColor = () => {
    if (isRecording) return 'text-red-500';
    if (isProcessing) return 'text-amber-500';
    if (isSpeaking) return 'text-[#0f766e]';
    return 'text-gray-500';
  };

  return (
    <div className="flex flex-col h-[calc(100vh-80px)] max-w-3xl mx-auto">
      {/* Main Voice Interface Area */}
      <div className="flex-1 flex flex-col items-center justify-center px-4 py-6 sm:px-6 md:py-8">
        {/* Hero Section - Voice Visualizer */}
        <motion.div
          initial={{ opacity: 0, y: -20 }}
          animate={{ opacity: 1, y: 0 }}
          className="text-center mb-4 sm:mb-6"
          style={{ direction: locale === 'he' ? 'rtl' : 'ltr' }}
        >
          <h1 className="text-xl sm:text-2xl md:text-3xl font-light text-gray-900 mb-1 sm:mb-2">
            {t('title')}
          </h1>
          <p className="text-xs sm:text-sm text-gray-500">{t('subtitle')}</p>
        </motion.div>

        {/* Voice Visualizer */}
        <motion.div
          initial={{ scale: 0.9, opacity: 0 }}
          animate={{ scale: 1, opacity: 1 }}
          transition={{ delay: 0.1 }}
          className="relative"
        >
          <VoiceVisualizer
            isRecording={isRecording}
            isProcessing={isProcessing}
            isSpeaking={isSpeaking}
          />
        </motion.div>

        {/* Status Text */}
        <motion.div className="mt-4 sm:mt-6 text-center">
          <motion.p
            key={getStatus()}
            initial={{ opacity: 0, y: 5 }}
            animate={{ opacity: 1, y: 0 }}
            className={`text-base sm:text-lg font-medium transition-colors ${getStatusColor()}`}
          >
            {getStatus()}
          </motion.p>
        </motion.div>

        {/* Current Transcript */}
        <AnimatePresence mode="wait">
          {(transcript || response) && (
            <motion.div
              initial={{ opacity: 0, y: 10 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -10 }}
              className="mt-4 sm:mt-6 w-full max-w-md px-2"
            >
              <TranscriptDisplay userText={transcript} assistantText={response} locale={locale} />
            </motion.div>
          )}
        </AnimatePresence>

        {/* Voice Controls */}
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          transition={{ delay: 0.2 }}
          className="mt-6 sm:mt-8"
        >
          <VoiceControls
            isRecording={isRecording}
            isProcessing={isProcessing}
            isSpeaking={isSpeaking}
            onStartRecording={startRecording}
            onStopRecording={stopRecording}
            locale={locale}
          />
        </motion.div>
      </div>

      {/* Conversation History Section */}
      <AnimatePresence>
        {conversationHistory.length > 0 && (
          <motion.div
            initial={{ opacity: 0, height: 0 }}
            animate={{ opacity: 1, height: 'auto' }}
            exit={{ opacity: 0, height: 0 }}
            className="border-t border-gray-200 bg-gray-50/50"
          >
            <div className="px-4 sm:px-6 py-3 sm:py-4">
              {/* History Header */}
              <div
                className="flex items-center justify-between mb-3"
                style={{ direction: locale === 'he' ? 'rtl' : 'ltr' }}
              >
                <h3 className="text-sm font-medium text-gray-700 flex items-center gap-2">
                  <svg
                    className="w-4 h-4 text-gray-400"
                    fill="none"
                    stroke="currentColor"
                    viewBox="0 0 24 24"
                  >
                    <path
                      strokeLinecap="round"
                      strokeLinejoin="round"
                      strokeWidth={1.5}
                      d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z"
                    />
                  </svg>
                  {t('conversationHistory')}
                </h3>
                <button
                  onClick={clearHistory}
                  className="text-xs text-gray-400 hover:text-red-500 transition-colors px-2 py-1 rounded hover:bg-red-50"
                >
                  {t('clear')}
                </button>
              </div>

              {/* History Messages */}
              <div className="space-y-2 max-h-40 sm:max-h-48 overflow-y-auto scrollbar-thin scrollbar-thumb-gray-300 scrollbar-track-transparent">
                {conversationHistory.map((item, index) => (
                  <motion.div
                    key={index}
                    initial={{ opacity: 0, x: item.role === 'user' ? 20 : -20 }}
                    animate={{ opacity: 1, x: 0 }}
                    whileHover={{ scale: 1.01, y: -1 }}
                    transition={{ delay: index * 0.03, type: 'spring', stiffness: 400, damping: 25 }}
                    className={`text-sm p-3 rounded-xl ${
                      item.role === 'user'
                        ? 'bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white shadow-md shadow-[#0f766e]/20 ml-8 sm:ml-16'
                        : 'bg-white text-gray-800 border border-gray-200 shadow-sm mr-8 sm:mr-16'
                    }`}
                    style={{ direction: locale === 'he' ? 'rtl' : 'ltr' }}
                  >
                    <span
                      className={`text-xs font-medium uppercase tracking-wide block mb-1 ${
                        item.role === 'user' ? 'text-white/70' : 'text-gray-400'
                      }`}
                    >
                      {item.role === 'user' ? t('you') : t('assistant')}
                    </span>
                    <span className="leading-relaxed">{item.content}</span>
                  </motion.div>
                ))}
                <div ref={historyEndRef} />
              </div>
            </div>
          </motion.div>
        )}
      </AnimatePresence>
    </div>
  );
};
