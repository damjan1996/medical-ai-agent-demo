'use client';

import { useState, useEffect, useCallback, useRef, use } from 'react';
import { useRouter } from 'next/navigation';
import { useTranslations } from 'next-intl';
import { useAuth } from '@/contexts/AuthContext';
import { ConversationTable } from '@/components/admin/ConversationTable';
import { MedicationTable } from '@/components/admin/MedicationTable';
import { LoadingSpinner } from '@/components/shared/LoadingSpinner';

interface PageProps {
  params: Promise<{ locale: string }>;
}

interface Message {
  role: 'user' | 'assistant';
  content: string;
}

interface ToolCall {
  tool: string;
  input: Record<string, unknown>;
  timestamp: string;
}

interface ConversationLog {
  id: string;
  session_id: string;
  channel: 'voice' | 'chat';
  language: string;
  messages: Message[];
  tool_calls: ToolCall[];
  started_at: string;
  ended_at: string | null;
  metadata: Record<string, unknown>;
}

interface CustomerData {
  id: string;
  email: string;
  first_name: string | null;
  last_name: string | null;
  created_at: string;
  last_login_at: string | null;
  is_admin: boolean;
}

interface Medication {
  id: string;
  nameEn: string;
  nameHe: string;
  nameDe: string;
  activeIngredientEn: string;
  activeIngredientHe: string;
  activeIngredientDe: string;
  strengthMg: number | null;
  form: string | null;
  instructionsEn: string | null;
  instructionsHe: string | null;
  instructionsDe: string | null;
  descriptionEn: string | null;
  descriptionDe: string | null;
  descriptionHe: string | null;
  usageInstructionsEn: string | null;
  usageInstructionsDe: string | null;
  usageInstructionsHe: string | null;
  requiresPrescription: boolean;
  inStock: boolean;
  stockQuantity: number;
  price: string | null;
  category: string | null;
  warnings: string[];
  sideEffects: string[];
  symptomKeywords: string[];
  ageRestriction: number;
  maxDailyDose: string | null;
  imageUrl: string | null;
  createdAt: string;
}

interface Stats {
  totalUsers: number;
  totalConversations: number;
  chatConversations: number;
  voiceConversations: number;
  newUsersToday: number;
  activeUsersToday: number;
}

export default function AdminPage({ params }: PageProps) {
  const { locale } = use(params);
  const t = useTranslations('admin');
  const router = useRouter();
  const { customer, isLoading: authLoading } = useAuth();

  const [activeTab, setActiveTab] = useState<'overview' | 'users' | 'conversations' | 'medications'>('overview');
  const [logs, setLogs] = useState<ConversationLog[]>([]);
  const [customers, setCustomers] = useState<CustomerData[]>([]);
  const [medications, setMedications] = useState<Medication[]>([]);
  const [stats, setStats] = useState<Stats>({
    totalUsers: 0,
    totalConversations: 0,
    chatConversations: 0,
    voiceConversations: 0,
    newUsersToday: 0,
    activeUsersToday: 0,
  });
  const [isLoading, setIsLoading] = useState(true);
  const [, setInitialLoadDone] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const hasFetchedRef = useRef(false);

  const fetchData = useCallback(async (isRefresh = false) => {
    // Only show loading spinner on refresh, not initial load (to prevent animation replay)
    if (isRefresh) {
      setIsLoading(true);
    }
    setError(null);

    try {
      // Fetch conversation logs
      const logsResponse = await fetch('/api/logs');
      const logsData = await logsResponse.json();

      if (logsData.error) {
        throw new Error(logsData.error);
      }

      const allLogs = logsData.logs || [];
      setLogs(allLogs);

      // Fetch customers (admin only)
      const customersResponse = await fetch('/api/admin/customers');
      const customersData = await customersResponse.json();

      if (!customersData.error) {
        setCustomers(customersData.customers || []);

        // Calculate stats
        const today = new Date().toISOString().split('T')[0];
        const newUsersToday = customersData.customers?.filter(
          (c: CustomerData) => c.created_at?.startsWith(today)
        ).length || 0;
        const activeUsersToday = customersData.customers?.filter(
          (c: CustomerData) => c.last_login_at?.startsWith(today)
        ).length || 0;

        setStats({
          totalUsers: customersData.customers?.length || 0,
          totalConversations: allLogs.length,
          chatConversations: allLogs.filter((l: ConversationLog) => l.channel === 'chat').length,
          voiceConversations: allLogs.filter((l: ConversationLog) => l.channel === 'voice').length,
          newUsersToday,
          activeUsersToday,
        });
      }

      // Fetch medications
      const medicationsResponse = await fetch('/api/admin/medications');
      const medicationsData = await medicationsResponse.json();

      if (!medicationsData.error) {
        setMedications(medicationsData.medications || []);
      }
    } catch (err) {
      setError(err instanceof Error ? err.message : 'Failed to fetch data');
    } finally {
      setIsLoading(false);
      setInitialLoadDone(true);
    }
  }, []);

  // Handle refresh button clicks
  const handleRefresh = useCallback(() => {
    fetchData(true);
  }, [fetchData]);

  useEffect(() => {
    // Prevent multiple fetches
    if (hasFetchedRef.current) return;

    if (!authLoading) {
      if (!customer) {
        router.push(`/${locale}/auth/login`);
      } else if (!customer.isAdmin) {
        router.push(`/${locale}`);
      } else {
        hasFetchedRef.current = true;
        fetchData();
      }
    }
  }, [authLoading, customer, router, locale, fetchData]);

  // Show loading while checking auth
  if (authLoading || (customer && !customer.isAdmin)) {
    return (
      <div className="min-h-screen bg-gray-50 pt-20 flex items-center justify-center">
        <LoadingSpinner size="lg" />
      </div>
    );
  }

  // Not logged in or not admin
  if (!customer || !customer.isAdmin) {
    return (
      <div className="min-h-screen bg-gray-50 pt-20 flex items-center justify-center">
        <div className="text-center">
          <div className="w-16 h-16 mx-auto mb-4 rounded-full bg-red-100 flex items-center justify-center">
            <svg className="w-8 h-8 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z" />
            </svg>
          </div>
          <h1 className="text-xl font-semibold text-gray-900 mb-2">{t('accessDenied')}</h1>
          <p className="text-gray-500">{t('adminOnly')}</p>
        </div>
      </div>
    );
  }

  if (error) {
    return (
      <div className="min-h-screen bg-gray-50 pt-20 flex items-center justify-center">
        <div className="text-center">
          <p className="text-red-500 mb-4">{error}</p>
          <button
            onClick={handleRefresh}
            className="px-4 py-2 bg-gradient-to-r from-[#0f766e] to-[#14b8a6] text-white rounded-lg hover:opacity-90"
          >
            {t('retry')}
          </button>
        </div>
      </div>
    );
  }

  const StatCard = ({ title, value, icon, color }: { title: string; value: number; icon: React.ReactNode; color: string }) => (
    <div className="bg-white rounded-xl border border-gray-200 p-6 shadow-sm">
      <div className="flex items-center justify-between">
        <div>
          <p className="text-sm text-gray-500">{title}</p>
          <p className="text-3xl font-semibold text-gray-900 mt-1">{value}</p>
        </div>
        <div className={`w-12 h-12 rounded-xl ${color} flex items-center justify-center`}>
          {icon}
        </div>
      </div>
    </div>
  );

  return (
    <div className="min-h-screen bg-gray-50 pt-20">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
        {/* Header */}
        <div className="mb-8">
          <h1 className="text-2xl font-semibold text-gray-900">{t('dashboard')}</h1>
          <p className="text-gray-500 mt-1">{t('dashboardSubtitle')}</p>
        </div>

        {/* Tabs */}
        <div className="flex gap-2 mb-8 border-b border-gray-200">
          {(['overview', 'users', 'conversations', 'medications'] as const).map((tab) => (
            <button
              key={tab}
              onClick={() => setActiveTab(tab)}
              className={`px-4 py-3 text-sm font-medium transition-colors border-b-2 -mb-px ${
                activeTab === tab
                  ? 'text-[#0f766e] border-[#0f766e]'
                  : 'text-gray-500 border-transparent hover:text-gray-700'
              }`}
            >
              {t(tab)}
            </button>
          ))}
        </div>

        {/* Overview Tab */}
        {activeTab === 'overview' && (
          <div className="space-y-8">
            {/* Stats Grid */}
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
              <StatCard
                title={t('totalUsers')}
                value={stats.totalUsers}
                color="bg-blue-100"
                icon={<svg className="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m0 0V21" /></svg>}
              />
              <StatCard
                title={t('totalConversations')}
                value={stats.totalConversations}
                color="bg-teal-100"
                icon={<svg className="w-6 h-6 text-teal-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" /></svg>}
              />
              <StatCard
                title={t('chatSessions')}
                value={stats.chatConversations}
                color="bg-green-100"
                icon={<svg className="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M17 8h2a2 2 0 012 2v6a2 2 0 01-2 2h-2v4l-4-4H9a1.994 1.994 0 01-1.414-.586m0 0L11 14h4a2 2 0 002-2V6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2v4l.586-.586z" /></svg>}
              />
              <StatCard
                title={t('voiceSessions')}
                value={stats.voiceConversations}
                color="bg-orange-100"
                icon={<svg className="w-6 h-6 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" /></svg>}
              />
            </div>

            {/* Recent Activity */}
            <div className="bg-white rounded-xl border border-gray-200 shadow-sm">
              <div className="p-6 border-b border-gray-200">
                <h2 className="text-lg font-semibold text-gray-900">{t('recentActivity')}</h2>
              </div>
              <div className="divide-y divide-gray-100">
                {logs.slice(0, 5).map((log) => (
                  <div key={log.id} className="p-4 hover:bg-gray-50 transition-colors">
                    <div className="flex items-center justify-between">
                      <div className="flex items-center gap-3">
                        <div className={`w-10 h-10 rounded-full flex items-center justify-center ${
                          log.channel === 'chat' ? 'bg-green-100' : 'bg-orange-100'
                        }`}>
                          {log.channel === 'chat' ? (
                            <svg className="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M8 12h.01M12 12h.01M16 12h.01M21 12c0 4.418-4.03 8-9 8a9.863 9.863 0 01-4.255-.949L3 20l1.395-3.72C3.512 15.042 3 13.574 3 12c0-4.418 4.03-8 9-8s9 3.582 9 8z" /></svg>
                          ) : (
                            <svg className="w-5 h-5 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M3 5a2 2 0 012-2h3.28a1 1 0 01.948.684l1.498 4.493a1 1 0 01-.502 1.21l-2.257 1.13a11.042 11.042 0 005.516 5.516l1.13-2.257a1 1 0 011.21-.502l4.493 1.498a1 1 0 01.684.949V19a2 2 0 01-2 2h-1C9.716 21 3 14.284 3 6V5z" /></svg>
                          )}
                        </div>
                        <div>
                          <p className="text-sm font-medium text-gray-900">
                            {log.channel === 'chat' ? 'Chat' : 'Voice'} - {log.session_id.slice(0, 8)}
                          </p>
                          <p className="text-xs text-gray-500">
                            {log.messages?.length || 0} messages, {log.tool_calls?.length || 0} tool calls
                          </p>
                        </div>
                      </div>
                      <span className="text-xs text-gray-400">
                        {new Date(log.started_at).toLocaleString()}
                      </span>
                    </div>
                  </div>
                ))}
                {logs.length === 0 && (
                  <div className="p-8 text-center text-gray-500">
                    {t('noActivity')}
                  </div>
                )}
              </div>
            </div>
          </div>
        )}

        {/* Users Tab */}
        {activeTab === 'users' && (
          <div className="bg-white rounded-xl border border-gray-200 shadow-sm overflow-hidden">
            <div className="p-6 border-b border-gray-200 flex items-center justify-between">
              <h2 className="text-lg font-semibold text-gray-900">{t('userManagement')}</h2>
              <button
                onClick={handleRefresh}
                className="px-4 py-2 text-sm bg-gray-100 text-gray-700 rounded-lg hover:bg-gray-200 transition-colors"
              >
                {t('refresh')}
              </button>
            </div>
            <div className="overflow-x-auto">
              <table className="w-full">
                <thead className="bg-gray-50">
                  <tr>
                    <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">{t('user')}</th>
                    <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">{t('email')}</th>
                    <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">{t('role')}</th>
                    <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">{t('joined')}</th>
                    <th className="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">{t('lastLogin')}</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-gray-100">
                  {customers.map((cust) => (
                    <tr key={cust.id} className="hover:bg-gray-50 transition-colors">
                      <td className="px-6 py-4 whitespace-nowrap">
                        <div className="flex items-center gap-3">
                          <div className="w-10 h-10 rounded-full bg-gradient-to-r from-[#0f766e] to-[#14b8a6] flex items-center justify-center text-white font-medium">
                            {cust.first_name?.[0] || cust.email[0].toUpperCase()}
                          </div>
                          <span className="text-sm font-medium text-gray-900">
                            {cust.first_name && cust.last_name
                              ? `${cust.first_name} ${cust.last_name}`
                              : cust.email.split('@')[0]}
                          </span>
                        </div>
                      </td>
                      <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                        {cust.email}
                      </td>
                      <td className="px-6 py-4 whitespace-nowrap">
                        <span className={`px-2.5 py-1 text-xs font-medium rounded-full ${
                          cust.is_admin
                            ? 'bg-teal-100 text-teal-700'
                            : 'bg-gray-100 text-gray-700'
                        }`}>
                          {cust.is_admin ? 'Admin' : 'User'}
                        </span>
                      </td>
                      <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                        {new Date(cust.created_at).toLocaleDateString()}
                      </td>
                      <td className="px-6 py-4 whitespace-nowrap text-sm text-gray-500">
                        {cust.last_login_at
                          ? new Date(cust.last_login_at).toLocaleString()
                          : '-'}
                      </td>
                    </tr>
                  ))}
                  {customers.length === 0 && (
                    <tr>
                      <td colSpan={5} className="px-6 py-8 text-center text-gray-500">
                        {t('noUsers')}
                      </td>
                    </tr>
                  )}
                </tbody>
              </table>
            </div>
          </div>
        )}

        {/* Conversations Tab */}
        {activeTab === 'conversations' && (
          <div className="bg-white rounded-xl border border-gray-200 shadow-sm">
            {isLoading ? (
              <div className="p-8 flex items-center justify-center">
                <LoadingSpinner size="lg" />
              </div>
            ) : (
              <ConversationTable logs={logs} onRefresh={handleRefresh} />
            )}
          </div>
        )}

        {/* Medications Tab */}
        {activeTab === 'medications' && (
          <div className="bg-white rounded-xl border border-gray-200 shadow-sm">
            {isLoading ? (
              <div className="p-8 flex items-center justify-center">
                <LoadingSpinner size="lg" />
              </div>
            ) : (
              <MedicationTable medications={medications} onRefresh={handleRefresh} />
            )}
          </div>
        )}
      </div>
    </div>
  );
}
