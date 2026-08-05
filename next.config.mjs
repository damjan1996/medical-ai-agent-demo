import createNextIntlPlugin from 'next-intl/plugin';

const withNextIntl = createNextIntlPlugin('./src/i18n/request.ts');

/** @type {import('next').NextConfig} */
const nextConfig = {
  // Use standalone only for self-hosted (VPS) deployments, not Vercel
  ...(process.env.STANDALONE === 'true' ? { output: 'standalone' } : {}),

  // Skip TypeScript errors during build (framer-motion + React 19 compatibility issues)
  typescript: {
    ignoreBuildErrors: true,
  },

  // Pin Turbopack root to this project directory to prevent it from
  // scanning CSS/config from a parent pnpm workspace root
  turbopack: {
    root: import.meta.dirname,
  },
};

export default withNextIntl(nextConfig);
