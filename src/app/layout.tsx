import type { Metadata } from 'next';
import './globals.css';

export const metadata: Metadata = {
  title: 'PharmAssist - AI Pharmacy Assistant',
  description: 'AI-powered pharmacy assistant with voice and chat interfaces',
  icons: {
    icon: '/favicon.png',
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
