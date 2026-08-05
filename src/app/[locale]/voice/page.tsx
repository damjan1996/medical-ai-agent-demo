import { VoiceContainer } from '@/components/voice/VoiceContainer';

interface VoicePageProps {
  params: Promise<{ locale: string }>;
}

export default async function VoicePage({ params }: VoicePageProps) {
  const { locale } = await params;

  return (
    <div className="h-[100dvh] bg-gradient-to-b from-gray-50 to-white pt-16 overflow-hidden">
      <VoiceContainer locale={locale} />
    </div>
  );
}
