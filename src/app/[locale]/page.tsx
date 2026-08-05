import dynamic from 'next/dynamic';
import { ConicGradient } from '@/components/shared/ConicGradient';
import { TechStack } from '@/components/landing/TechStack';
import { CTA } from '@/components/landing/CTA';
import { Footer } from '@/components/layout/Footer';

const Hero = dynamic(() => import('@/components/landing/Hero').then((mod) => ({ default: mod.Hero })), {
  ssr: true,
});

const Features = dynamic(() => import('@/components/landing/Features').then((mod) => ({ default: mod.Features })), {
  ssr: true,
});

const FlowDiagram = dynamic(() => import('@/components/landing/FlowDiagram').then((mod) => ({ default: mod.FlowDiagram })), {
  ssr: true,
});

interface HomePageProps {
  params: Promise<{ locale: string }>;
}

export default async function HomePage({ params }: HomePageProps) {
  const { locale } = await params;

  return (
    <div className="relative min-h-screen bg-white">
      {/* Hero Section with Gradient */}
      <section className="relative h-screen flex items-center justify-center overflow-hidden">
        <ConicGradient className="opacity-60" />
        <div className="relative z-10 text-center px-4">
          <Hero locale={locale} />
        </div>
      </section>

      {/* Features Section */}
      <section className="py-16 md:py-24 px-4 bg-white">
        <Features />
      </section>

      {/* Flow Diagrams Section */}
      <section className="py-16 md:py-24 px-4 bg-gray-50">
        <FlowDiagram />
      </section>

      {/* Tech Stack Section */}
      <section className="py-16 md:py-24 px-4 bg-white">
        <TechStack />
      </section>

      {/* CTA Section with Gradient */}
      <section className="relative py-16 md:py-24 px-4 overflow-hidden">
        <ConicGradient className="opacity-40" />
        <div className="relative z-10">
          <CTA locale={locale} />
        </div>
      </section>

      {/* Footer */}
      <Footer />
    </div>
  );
}
