import { NextRequest, NextResponse } from 'next/server';
import { getAudioCache, setAudioCache } from '@/lib/cache/audio';

const ELEVENLABS_API_KEY = process.env.ELEVENLABS_API_KEY;

// Voice IDs for different languages - using faster voices
const VOICE_IDS: Record<string, string> = {
  en: 'EXAVITQu4vr4xnSDxMaL', // Sarah - American English
  de: 'onwK4e9ZLuTAKqWW03F9', // Daniel - German
  he: 'pFZP5JQG7iQjIQuC4Bku', // Lily - can handle Hebrew
};

export async function POST(request: NextRequest) {
  try {
    const { text, language } = await request.json();

    if (!text) {
      return NextResponse.json({ error: 'Text required' }, { status: 400 });
    }

    const voiceId = VOICE_IDS[language] || VOICE_IDS['en'];

    // Check cache first
    const cached = await getAudioCache(text, language, voiceId);
    if (cached) {
      // Convert Buffer to Uint8Array for NextResponse body
      const audioData = new Uint8Array(cached.audio);
      return new NextResponse(audioData, {
        headers: {
          'Content-Type': cached.contentType,
          'Content-Length': cached.audio.byteLength.toString(),
          'Cache-Control': 'public, max-age=86400', // Cache for 24 hours
          'X-Cache-Status': 'HIT',
        },
      });
    }

    // Cache miss - call ElevenLabs API
    // Use Flash v2.5 for ultra-low latency (~75ms)
    const response = await fetch(`https://api.elevenlabs.io/v1/text-to-speech/${voiceId}`, {
      method: 'POST',
      headers: {
        Accept: 'audio/mpeg',
        'Content-Type': 'application/json',
        'xi-api-key': ELEVENLABS_API_KEY!,
      },
      body: JSON.stringify({
        text,
        model_id: 'eleven_flash_v2_5', // Flash v2.5 - ultra-low latency (~75ms)
        voice_settings: {
          stability: 0.5,
          similarity_boost: 0.75,
        },
        optimize_streaming_latency: 4, // Maximum latency optimization
      }),
    });

    if (!response.ok) {
      const error = await response.text();
      console.error('ElevenLabs error:', error);
      return NextResponse.json({ error: 'Synthesis failed' }, { status: 500 });
    }

    const audioBuffer = await response.arrayBuffer();
    const audioBufferNode = Buffer.from(audioBuffer);

    // Store in cache
    await setAudioCache(text, language, audioBufferNode, 'audio/mpeg', voiceId);

    return new NextResponse(audioBuffer, {
      headers: {
        'Content-Type': 'audio/mpeg',
        'Content-Length': audioBuffer.byteLength.toString(),
        'Cache-Control': 'public, max-age=86400', // Cache for 24 hours
        'X-Cache-Status': 'MISS',
      },
    });
  } catch (error) {
    console.error('Synthesis error:', error);
    return NextResponse.json({ error: 'Internal server error' }, { status: 500 });
  }
}
