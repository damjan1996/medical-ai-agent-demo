import { NextIntlClientProvider } from 'next-intl';
import { getMessages } from 'next-intl/server';
import { notFound } from 'next/navigation';
import { locales, type Locale } from '@/i18n/config';
import { Header } from '@/components/layout/Header';
import { Providers } from '@/components/providers/Providers';
import { plexSans, plexSansHebrew, plexMono } from '@/app/fonts';

interface LocaleLayoutProps {
  children: React.ReactNode;
  params: Promise<{ locale: string }>;
}

export default async function LocaleLayout({ children, params }: LocaleLayoutProps) {
  const { locale } = await params;

  if (!locales.includes(locale as Locale)) {
    notFound();
  }

  const messages = await getMessages();

  const isHebrew = locale === 'he';

  return (
    <html
      lang={locale}
      dir={isHebrew ? 'rtl' : 'ltr'}
      className={`${plexSans.variable} ${plexSansHebrew.variable} ${plexMono.variable}`}
    >
      <body
        className="min-h-screen bg-white text-gray-900 antialiased"
        style={{
          // Hebrew leads with the Hebrew face so mixed-script lines stay on one family.
          fontFamily: isHebrew
            ? `var(--font-plex-sans-hebrew), var(--font-plex-sans), system-ui, sans-serif`
            : `var(--font-plex-sans), var(--font-plex-sans-hebrew), system-ui, sans-serif`,
        }}
      >
        <NextIntlClientProvider messages={messages}>
          <Providers>
            <Header locale={locale} />
            <main>{children}</main>
          </Providers>
        </NextIntlClientProvider>
      </body>
    </html>
  );
}

export function generateStaticParams() {
  return locales.map((locale) => ({ locale }));
}
