'use client';

import { useState, useCallback, useRef, useEffect } from 'react';

interface UseVoiceOptions {
  language: string;
  silenceThreshold?: number;
  silenceDuration?: number;
}

interface ConversationItem {
  role: 'user' | 'assistant';
  content: string;
}

export const useVoice = ({
  language,
  silenceThreshold = 0.015,
  silenceDuration = 800, // Reduced from 1200ms for faster response
}: UseVoiceOptions) => {
  const [isRecording, setIsRecording] = useState(false);
  const [isProcessing, setIsProcessing] = useState(false);
  const [isSpeaking, setIsSpeaking] = useState(false);
  const [transcript, setTranscript] = useState('');
  const [response, setResponse] = useState('');
  const [conversationHistory, setConversationHistory] = useState<ConversationItem[]>([]);

  const mediaRecorderRef = useRef<MediaRecorder | null>(null);
  const audioChunksRef = useRef<Blob[]>([]);
  const audioRef = useRef<HTMLAudioElement | null>(null);
  const audioQueueRef = useRef<ArrayBuffer[]>([]);
  const isPlayingRef = useRef(false);
  const sessionId = useRef(crypto.randomUUID());
  const streamRef = useRef<MediaStream | null>(null);
  const audioContextRef = useRef<AudioContext | null>(null);
  const analyserRef = useRef<AnalyserNode | null>(null);
  const silenceStartRef = useRef<number | null>(null);
  const animationFrameRef = useRef<number | null>(null);
  const hasSpokenRef = useRef(false);

  // Play audio from queue
  const playNextInQueue = useCallback(async () => {
    if (isPlayingRef.current || audioQueueRef.current.length === 0) return;

    isPlayingRef.current = true;
    const audioBuffer = audioQueueRef.current.shift()!;
    const audioBlob = new Blob([audioBuffer], { type: 'audio/mpeg' });
    const audioUrl = URL.createObjectURL(audioBlob);

    const audio = new Audio(audioUrl);
    audioRef.current = audio;

    audio.onended = () => {
      URL.revokeObjectURL(audioUrl);
      isPlayingRef.current = false;
      if (audioQueueRef.current.length > 0) {
        playNextInQueue();
      } else {
        setIsSpeaking(false);
      }
    };

    audio.onerror = () => {
      URL.revokeObjectURL(audioUrl);
      isPlayingRef.current = false;
      if (audioQueueRef.current.length > 0) {
        playNextInQueue();
      } else {
        setIsSpeaking(false);
      }
    };

    await audio.play().catch(() => {
      isPlayingRef.current = false;
      setIsSpeaking(false);
    });
  }, []);

  // Synthesize and queue audio for a text chunk
  const synthesizeChunk = useCallback(
    async (text: string) => {
      if (!text.trim()) return;

      try {
        const synthesizeResponse = await fetch('/api/voice/synthesize', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({ text, language }),
        });

        if (synthesizeResponse.ok) {
          const audioBuffer = await synthesizeResponse.arrayBuffer();
          audioQueueRef.current.push(audioBuffer);
          setIsSpeaking(true);
          playNextInQueue();
        }
      } catch (error) {
        console.error('Synthesis error:', error);
      }
    },
    [language, playNextInQueue]
  );

  const stopRecordingInternal = useCallback(() => {
    if (animationFrameRef.current) {
      cancelAnimationFrame(animationFrameRef.current);
      animationFrameRef.current = null;
    }

    if (mediaRecorderRef.current && mediaRecorderRef.current.state === 'recording') {
      mediaRecorderRef.current.stop();
    }

    if (streamRef.current) {
      streamRef.current.getTracks().forEach((track) => track.stop());
      streamRef.current = null;
    }

    if (audioContextRef.current) {
      audioContextRef.current.close();
      audioContextRef.current = null;
    }

    setIsRecording(false);
    silenceStartRef.current = null;
  }, []);

  const processAudio = useCallback(
    async (audioBlob: Blob) => {
      setIsProcessing(true);
      audioQueueRef.current = [];

      try {
        // Step 1: Transcribe audio
        const formData = new FormData();
        formData.append('audio', audioBlob);
        formData.append('language', language);

        const transcribeResponse = await fetch('/api/voice/transcribe', {
          method: 'POST',
          body: formData,
        });

        const transcribeData = await transcribeResponse.json();
        const userText = transcribeData.transcript;
        setTranscript(userText);

        if (!userText) {
          setIsProcessing(false);
          return;
        }

        // Add to history
        const newHistory = [...conversationHistory, { role: 'user' as const, content: userText }];
        setConversationHistory(newHistory);

        // Step 2: Get AI response with STREAMING
        const chatResponse = await fetch('/api/chat', {
          method: 'POST',
          headers: { 'Content-Type': 'application/json' },
          body: JSON.stringify({
            messages: newHistory,
            channel: 'voice',
            language,
            sessionId: sessionId.current,
            stream: true, // Enable streaming
          }),
        });

        if (!chatResponse.ok) {
          throw new Error('Chat request failed');
        }

        const reader = chatResponse.body?.getReader();
        if (!reader) {
          throw new Error('No response body');
        }

        const decoder = new TextDecoder();
        let fullResponse = '';
        let sentenceBuffer = '';
        let firstChunkSynthesized = false;

        setIsProcessing(false); // Processing done, now streaming

        while (true) {
          const { done, value } = await reader.read();
          if (done) break;

          const chunk = decoder.decode(value);
          const lines = chunk.split('\n');

          for (const line of lines) {
            if (line.startsWith('data: ')) {
              try {
                const data = JSON.parse(line.slice(6));

                if (data.type === 'text') {
                  fullResponse += data.text;
                  sentenceBuffer += data.text;
                  setResponse(fullResponse);

                  // Check for sentence boundaries for chunked TTS
                  const sentenceEnders = /[.!?।。！？]\s*/g;
                  const sentences = sentenceBuffer.split(sentenceEnders);

                  if (sentences.length > 1) {
                    // We have at least one complete sentence
                    for (let i = 0; i < sentences.length - 1; i++) {
                      const sentence = sentences[i].trim();
                      if (sentence) {
                        // Synthesize immediately - don't wait
                        synthesizeChunk(sentence + '.');
                        firstChunkSynthesized = true;
                      }
                    }
                    // Keep the incomplete sentence in buffer
                    sentenceBuffer = sentences[sentences.length - 1];
                  } else if (!firstChunkSynthesized && fullResponse.length > 50) {
                    // If no sentence boundary yet but we have enough text, start speaking
                    const firstPart = fullResponse.substring(0, 50);
                    const lastSpace = firstPart.lastIndexOf(' ');
                    if (lastSpace > 20) {
                      synthesizeChunk(firstPart.substring(0, lastSpace));
                      sentenceBuffer = fullResponse.substring(lastSpace + 1);
                      firstChunkSynthesized = true;
                    }
                  }
                } else if (data.type === 'done') {
                  // Synthesize remaining text
                  if (sentenceBuffer.trim()) {
                    synthesizeChunk(sentenceBuffer.trim());
                  }
                }
              } catch {
                // Ignore parse errors for incomplete JSON
              }
            }
          }
        }

        // Add assistant response to history
        if (fullResponse) {
          setConversationHistory((prev) => [...prev, { role: 'assistant', content: fullResponse }]);
        }
      } catch (error) {
        console.error('Error processing audio:', error);
        setIsProcessing(false);
        setIsSpeaking(false);
      }
    },
    [language, conversationHistory, synthesizeChunk]
  );

  const checkSilence = useCallback(() => {
    if (!analyserRef.current || !isRecording) return;

    const dataArray = new Uint8Array(analyserRef.current.frequencyBinCount);
    analyserRef.current.getByteFrequencyData(dataArray);

    const average = dataArray.reduce((a, b) => a + b, 0) / dataArray.length / 255;

    if (average > silenceThreshold) {
      hasSpokenRef.current = true;
      silenceStartRef.current = null;
    } else if (hasSpokenRef.current) {
      if (silenceStartRef.current === null) {
        silenceStartRef.current = Date.now();
      } else if (Date.now() - silenceStartRef.current >= silenceDuration) {
        stopRecordingInternal();
        return;
      }
    }

    animationFrameRef.current = requestAnimationFrame(checkSilence);
  }, [isRecording, silenceThreshold, silenceDuration, stopRecordingInternal]);

  useEffect(() => {
    if (isRecording && analyserRef.current) {
      checkSilence();
    }
    return () => {
      if (animationFrameRef.current) {
        cancelAnimationFrame(animationFrameRef.current);
      }
    };
  }, [isRecording, checkSilence]);

  const startRecording = useCallback(async () => {
    try {
      // Stop any playing audio
      if (audioRef.current) {
        audioRef.current.pause();
        audioRef.current = null;
      }
      audioQueueRef.current = [];
      isPlayingRef.current = false;

      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      streamRef.current = stream;

      const audioContext = new AudioContext();
      audioContextRef.current = audioContext;
      const source = audioContext.createMediaStreamSource(stream);
      const analyser = audioContext.createAnalyser();
      analyser.fftSize = 256;
      analyser.smoothingTimeConstant = 0.8;
      source.connect(analyser);
      analyserRef.current = analyser;

      const mediaRecorder = new MediaRecorder(stream, {
        mimeType: 'audio/webm;codecs=opus',
      });

      audioChunksRef.current = [];

      mediaRecorder.ondataavailable = (event) => {
        if (event.data.size > 0) {
          audioChunksRef.current.push(event.data);
        }
      };

      mediaRecorder.onstop = async () => {
        const audioBlob = new Blob(audioChunksRef.current, { type: 'audio/webm' });
        if (hasSpokenRef.current && audioBlob.size > 0) {
          await processAudio(audioBlob);
        }
      };

      mediaRecorderRef.current = mediaRecorder;
      mediaRecorder.start();
      setIsRecording(true);
      setTranscript('');
      setResponse('');
      hasSpokenRef.current = false;
      silenceStartRef.current = null;
    } catch (error) {
      console.error('Error starting recording:', error);
    }
  }, [processAudio]);

  const stopRecording = useCallback(() => {
    stopRecordingInternal();
  }, [stopRecordingInternal]);

  const clearHistory = useCallback(() => {
    setConversationHistory([]);
    setTranscript('');
    setResponse('');
    sessionId.current = crypto.randomUUID();
  }, []);

  return {
    isRecording,
    isProcessing,
    isSpeaking,
    transcript,
    response,
    startRecording,
    stopRecording,
    conversationHistory,
    clearHistory,
  };
};
