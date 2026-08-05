'use client';

import { createContext, useContext, useEffect, useState, useCallback, ReactNode } from 'react';
import { useRouter } from 'next/navigation';

export interface Customer {
  id: string;
  email: string;
  firstName: string | null;
  lastName: string | null;
  preferredLanguage: 'en' | 'de' | 'he';
  isAdmin: boolean;
  dateOfBirth?: string | null;
  gender?: string | null;
  phone?: string | null;
  street?: string | null;
  houseNumber?: string | null;
  postalCode?: string | null;
  city?: string | null;
  country?: string;
  insuranceProvider?: string | null;
  insuranceNumber?: string | null;
  allergies?: string[];
  chronicConditions?: string[];
  currentMedications?: string[];
  emergencyContactName?: string | null;
  emergencyContactPhone?: string | null;
  marketingConsent?: boolean;
}

interface AuthContextType {
  customer: Customer | null;
  isLoading: boolean;
  signUp: (email: string, password: string, metadata?: Record<string, unknown>) => Promise<{ error: Error | null }>;
  signIn: (email: string, password: string) => Promise<{ error: Error | null }>;
  signOut: () => Promise<void>;
  updateCustomer: (data: Partial<Customer>) => Promise<{ error: Error | null }>;
  refreshCustomer: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);

async function safeJson(response: Response) {
  const text = await response.text();
  if (!text) return {};
  return JSON.parse(text);
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [customer, setCustomer] = useState<Customer | null>(null);
  const [isLoading, setIsLoading] = useState(true);
  const [isMounted, setIsMounted] = useState(false);
  const router = useRouter();

  useEffect(() => {
    setIsMounted(true);
  }, []);

  const fetchSession = useCallback(async () => {
    try {
      const response = await fetch('/api/auth/session');
      const data = await safeJson(response);
      setCustomer(data.customer);
    } catch (error) {
      console.error('Session fetch error:', error);
      setCustomer(null);
    } finally {
      setIsLoading(false);
    }
  }, []);

  useEffect(() => {
    if (!isMounted) return;
    fetchSession();
  }, [isMounted, fetchSession]);

  const signUp = async (email: string, password: string, metadata?: Record<string, unknown>) => {
    try {
      const response = await fetch('/api/auth/register', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({
          email,
          password,
          firstName: metadata?.firstName,
          lastName: metadata?.lastName,
          preferredLanguage: metadata?.preferredLanguage,
        }),
      });

      const data = await safeJson(response);

      if (!response.ok) {
        return { error: new Error(data.error || 'Registration failed') };
      }

      setCustomer(data.customer);
      return { error: null };
    } catch (error) {
      return { error: error as Error };
    }
  };

  const signIn = async (email: string, password: string) => {
    try {
      const response = await fetch('/api/auth/login', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ email, password }),
      });

      const data = await safeJson(response);

      if (!response.ok) {
        return { error: new Error(data.error || 'Login failed') };
      }

      setCustomer(data.customer);
      return { error: null };
    } catch (error) {
      return { error: error as Error };
    }
  };

  const signOut = useCallback(async () => {
    try {
      await fetch('/api/auth/logout', { method: 'POST' });
      setCustomer(null);
      router.push('/');
      router.refresh();
    } catch (error) {
      console.error('Sign out error:', error);
    }
  }, [router]);

  const updateCustomer = async (data: Partial<Customer>) => {
    try {
      const response = await fetch('/api/auth/customer', {
        method: 'PATCH',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data),
      });

      const result = await safeJson(response);

      if (!response.ok) {
        return { error: new Error(result.error || 'Update failed') };
      }

      setCustomer((prev) => (prev ? { ...prev, ...data } : null));
      return { error: null };
    } catch (error) {
      return { error: error as Error };
    }
  };

  const refreshCustomer = async () => {
    await fetchSession();
  };

  return (
    <AuthContext.Provider
      value={{
        customer,
        isLoading,
        signUp,
        signIn,
        signOut,
        updateCustomer,
        refreshCustomer,
      }}
    >
      {children}
    </AuthContext.Provider>
  );
}

export function useAuth() {
  const context = useContext(AuthContext);
  if (context === undefined) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
}
