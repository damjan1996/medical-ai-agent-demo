import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'PharmAssist - AI Pharmacy Assistant',
  description: 'AI-powered pharmacy assistant with voice and chat interfaces',
  icons: {
    // SVG first for browsers that support it; the PNG covers the rest, and
    // src/app/favicon.ico is picked up automatically for legacy clients.
    icon: [
      { url: '/favicon.svg', type: 'image/svg+xml' },
      { url: '/favicon.png', type: 'image/png', sizes: '256x256' },
    ],
    apple: '/favicon.png',
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return children;
}
