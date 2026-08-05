'use client';

import { useState } from 'react';
import { AnimatePresence } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Badge } from '@/components/ui/Badge';
import { MedicationViewer } from './MedicationViewer';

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

interface MedicationTableProps {
  medications: Medication[];
  onRefresh: () => void;
}

const categoryColors: Record<string, 'default' | 'success' | 'warning' | 'error' | 'info'> = {
  'Pain Relief': 'info',
  'Antibiotics': 'warning',
  'Vitamins': 'success',
  'Cardiovascular': 'error',
  default: 'default',
};

export const MedicationTable = ({ medications, onRefresh }: MedicationTableProps) => {
  const t = useTranslations('medications');
  const [selectedMedication, setSelectedMedication] = useState<Medication | null>(null);

  const formatPrice = (price: string | null) => {
    if (!price) return '-';
    return `€${parseFloat(price).toFixed(2)}`;
  };

  const getCategoryColor = (category: string | null): 'default' | 'success' | 'warning' | 'error' | 'info' => {
    if (!category) return 'default';
    return categoryColors[category] || 'default';
  };

  return (
    <div>
      <div className="flex items-center justify-between mb-6">
        <h1 className="text-2xl font-light">{t('title')}</h1>
        <button
          onClick={onRefresh}
          className="px-4 py-2 text-sm bg-gray-100 hover:bg-gray-200 rounded-lg transition-colors"
        >
          {t('refresh')}
        </button>
      </div>

      {medications.length === 0 ? (
        <div className="text-center py-12 text-gray-500">
          <p>{t('noMedications')}</p>
        </div>
      ) : (
        <div className="bg-white rounded-xl border border-gray-100 overflow-hidden">
          <table className="w-full">
            <thead className="bg-gray-50">
              <tr>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('name')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('activeIngredient')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('category')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('stock')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('price')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('status')}
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                  {t('actions')}
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-100">
              {medications.map((medication) => (
                <tr key={medication.id} className="hover:bg-gray-50">
                  <td className="px-4 py-4 text-sm text-gray-900">
                    <div className="font-medium">{medication.nameEn}</div>
                    {medication.form && (
                      <div className="text-xs text-gray-500">{medication.form}</div>
                    )}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {medication.activeIngredientEn}
                    {medication.strengthMg && (
                      <span className="text-xs text-gray-500"> ({medication.strengthMg}mg)</span>
                    )}
                  </td>
                  <td className="px-4 py-4">
                    {medication.category ? (
                      <Badge variant={getCategoryColor(medication.category)}>
                        {medication.category}
                      </Badge>
                    ) : (
                      <span className="text-sm text-gray-400">-</span>
                    )}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {medication.stockQuantity}
                  </td>
                  <td className="px-4 py-4 text-sm text-gray-600">
                    {formatPrice(medication.price)}
                  </td>
                  <td className="px-4 py-4">
                    <Badge variant={medication.inStock ? 'success' : 'error'}>
                      {medication.inStock ? t('inStock') : t('outOfStock')}
                    </Badge>
                  </td>
                  <td className="px-4 py-4">
                    <button
                      onClick={() => setSelectedMedication(medication)}
                      className="text-sm text-blue-600 hover:text-blue-800"
                    >
                      {t('view')}
                    </button>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      )}

      {/* Medication Viewer Modal */}
      <AnimatePresence>
        {selectedMedication && (
          <MedicationViewer
            medication={selectedMedication}
            onClose={() => setSelectedMedication(null)}
          />
        )}
      </AnimatePresence>
    </div>
  );
};
