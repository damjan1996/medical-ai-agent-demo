'use client';

import { usePathname, useRouter } from 'next/navigation';
import { useCallback } from 'react';

export const useLocaleSwitch = () => {
  const pathname = usePathname();
  const router = useRouter();

  const switchLocale = useCallback(
    (newLocale: string) => {
      const segments = pathname.split('/');
      segments[1] = newLocale;
      router.push(segments.join('/'));
    },
    [pathname, router]
  );

  const currentLocale = pathname.split('/')[1] || 'en';

  return {
    currentLocale,
    switchLocale,
  };
};
