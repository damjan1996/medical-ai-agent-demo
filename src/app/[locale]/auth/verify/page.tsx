'use client';

import { Suspense, useEffect, useState, useRef, use } from 'react';
import { useRouter, useSearchParams } from 'next/navigation';
import Link from 'next/link';
import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Footer } from '@/components/layout/Footer';

interface PageProps {
  params: Promise<{ locale: string }>;
}

function VerifyContent({ locale }: { locale: string }) {
  const t = useTranslations('auth');
  const router = useRouter();
  const searchParams = useSearchParams();
  const token = searchParams.get('token');

  const [status, setStatus] = useState<'loading' | 'success' | 'expired' | 'error'>('loading');
  const [errorMessage, setErrorMessage] = useState('');
  const verificationAttempted = useRef(false);

  useEffect(() => {
    if (!token) {
      setStatus('error');
      setErrorMessage('No verification token provided');
      return;
    }

    // Prevent double execution in React Strict Mode
    if (verificationAttempted.current) {
      return;
    }
    verificationAttempted.current = true;

    const verifyEmail = async () => {
      try {
        const res = await fetch(`/api/auth/verify?token=${token}`);
        const text = await res.text();
        const data = text ? JSON.parse(text) : {};

        if (res.ok) {
          setStatus('success');
          setTimeout(() => {
            router.push(`/${locale}/chat`);
          }, 3000);
        } else if (data.expired) {
          setStatus('expired');
        } else {
          setStatus('error');
          setErrorMessage(data.error || 'Verification failed');
        }
      } catch {
        setStatus('error');
        setErrorMessage('Network error');
      }
    };

    verifyEmail();
  }, [token, locale, router]);

  const handleResend = async () => {
    try {
      const res = await fetch('/api/auth/resend-verification', {
        method: 'POST',
      });
      const text = await res.text();
      const data = text ? JSON.parse(text) : {};

      if (res.ok) {
        setStatus('success');
        setErrorMessage('New verification email sent. Please check your inbox.');
      } else {
        setErrorMessage(data.error || 'Failed to resend email');
      }
    } catch {
      setErrorMessage('Network error');
    }
  };

  return (
    <div className="flex flex-col h-[100dvh] bg-gradient-to-br from-gray-50 via-white to-gray-100 pt-16">
      <div className="flex-1 flex items-center justify-center p-4">
        <motion.div
          initial={{ opacity: 0, y: 20 }}
          animate={{ opacity: 1, y: 0 }}
          className="w-full max-w-md"
        >
          <div className="bg-white border border-gray-200 rounded-3xl p-8 shadow-xl text-center">
            {status === 'loading' && (
              <>
                <div className="w-16 h-16 mx-auto mb-6 rounded-full bg-[#0f766e]/10 flex items-center justify-center">
                  <svg
                    className="w-8 h-8 text-[#0f766e] animate-spin"
                    fill="none"
                    viewBox="0 0 24 24"
                  >
                    <circle
                      className="opacity-25"
                      cx="12"
                      cy="12"
                      r="10"
                      stroke="currentColor"
                      strokeWidth="4"
                    />
                    <path
                      className="opacity-75"
                      fill="currentColor"
                      d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                    />
                  </svg>
                </div>
                <h1 className="text-2xl font-light text-gray-900 mb-2">
                  {t('verifyingEmail') || 'Verifying your email...'}
                </h1>
                <p className="text-gray-500">
                  {t('pleaseWait') || 'Please wait a moment'}
                </p>
              </>
            )}

            {status === 'success' && (
              <>
                <div className="w-16 h-16 mx-auto mb-6 rounded-full bg-green-100 flex items-center justify-center">
                  <svg className="w-8 h-8 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
                  </svg>
                </div>
                <h1 className="text-2xl font-light text-gray-900 mb-2">
                  {t('emailVerified') || 'Email Verified!'}
                </h1>
                <p className="text-gray-500 mb-6">
                  {t('emailVerifiedMessage') || 'Your email has been successfully verified. Redirecting...'}
                </p>
                <Link
                  href={`/${locale}/chat`}
                  className="inline-block px-6 py-3 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white font-medium rounded-xl hover:opacity-90 transition-all"
                >
                  {t('goToChat') || 'Go to Chat'}
                </Link>
              </>
            )}

            {status === 'expired' && (
              <>
                <div className="w-16 h-16 mx-auto mb-6 rounded-full bg-orange-100 flex items-center justify-center">
                  <svg className="w-8 h-8 text-orange-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z" />
                  </svg>
                </div>
                <h1 className="text-2xl font-light text-gray-900 mb-2">
                  {t('linkExpired') || 'Link Expired'}
                </h1>
                <p className="text-gray-500 mb-6">
                  {t('linkExpiredMessage') || 'This verification link has expired. Please request a new one.'}
                </p>
                <button
                  onClick={handleResend}
                  className="inline-block px-6 py-3 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white font-medium rounded-xl hover:opacity-90 transition-all"
                >
                  {t('resendEmail') || 'Resend Verification Email'}
                </button>
              </>
            )}

            {status === 'error' && (
              <>
                <div className="w-16 h-16 mx-auto mb-6 rounded-full bg-red-100 flex items-center justify-center">
                  <svg className="w-8 h-8 text-red-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                    <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
                  </svg>
                </div>
                <h1 className="text-2xl font-light text-gray-900 mb-2">
                  {t('verificationFailed') || 'Verification Failed'}
                </h1>
                <p className="text-gray-500 mb-6">
                  {errorMessage}
                </p>
                <Link
                  href={`/${locale}/auth/login`}
                  className="inline-block px-6 py-3 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white font-medium rounded-xl hover:opacity-90 transition-all"
                >
                  {t('backToLogin') || 'Back to Login'}
                </Link>
              </>
            )}
          </div>
        </motion.div>
      </div>

      <Footer />
    </div>
  );
}

function LoadingFallback() {
  return (
    <div className="flex flex-col h-[100dvh] bg-gradient-to-br from-gray-50 via-white to-gray-100 pt-16">
      <div className="flex-1 flex items-center justify-center p-4">
        <div className="w-full max-w-md">
          <div className="bg-white border border-gray-200 rounded-3xl p-8 shadow-xl text-center">
            <div className="w-16 h-16 mx-auto mb-6 rounded-full bg-[#0f766e]/10 flex items-center justify-center">
              <svg
                className="w-8 h-8 text-[#0f766e] animate-spin"
                fill="none"
                viewBox="0 0 24 24"
              >
                <circle
                  className="opacity-25"
                  cx="12"
                  cy="12"
                  r="10"
                  stroke="currentColor"
                  strokeWidth="4"
                />
                <path
                  className="opacity-75"
                  fill="currentColor"
                  d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
                />
              </svg>
            </div>
            <h1 className="text-2xl font-light text-gray-900 mb-2">Loading...</h1>
          </div>
        </div>
      </div>
    </div>
  );
}

export default function VerifyPage({ params }: PageProps) {
  const { locale } = use(params);
  return (
    <Suspense fallback={<LoadingFallback />}>
      <VerifyContent locale={locale} />
    </Suspense>
  );
}
