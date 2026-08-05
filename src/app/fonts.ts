import { IBM_Plex_Sans, IBM_Plex_Sans_Hebrew, IBM_Plex_Mono } from 'next/font/google';

/**
 * Latin UI face — used for English and German.
 * Weights mirror what the design system uses: 300 (display), 400 (body), 500 (emphasis).
 */
export const plexSans = IBM_Plex_Sans({
  subsets: ['latin'],
  weight: ['300', '400', '500', '600'],
  variable: '--font-plex-sans',
  display: 'swap',
});

/**
 * Hebrew companion face. IBM Plex Sans carries no Hebrew glyphs, so the `he`
 * locale would otherwise fall back to an unrelated system font mid-page.
 */
export const plexSansHebrew = IBM_Plex_Sans_Hebrew({
  subsets: ['hebrew'],
  weight: ['300', '400', '500', '600'],
  variable: '--font-plex-sans-hebrew',
  display: 'swap',
});

/** Monospace face for code and tabular data. */
export const plexMono = IBM_Plex_Mono({
  subsets: ['latin'],
  weight: ['400', '500'],
  variable: '--font-plex-mono',
  display: 'swap',
});
