'use client';

import { motion } from 'framer-motion';
import { useTranslations } from 'next-intl';
import { Badge } from '@/components/ui/Badge';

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

interface MedicationViewerProps {
  medication: Medication;
  onClose: () => void;
}

export const MedicationViewer = ({ medication, onClose }: MedicationViewerProps) => {
  const t = useTranslations('medications');

  const formatPrice = (price: string | null) => {
    if (!price) return '-';
    return `€${parseFloat(price).toFixed(2)}`;
  };

  return (
    <motion.div
      initial={{ opacity: 0 }}
      animate={{ opacity: 1 }}
      exit={{ opacity: 0 }}
      className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4"
      onClick={onClose}
    >
      <motion.div
        initial={{ scale: 0.95, opacity: 0 }}
        animate={{ scale: 1, opacity: 1 }}
        exit={{ scale: 0.95, opacity: 0 }}
        className="bg-white rounded-2xl w-full max-w-3xl max-h-[80vh] overflow-hidden"
        onClick={(e) => e.stopPropagation()}
      >
        {/* Header */}
        <div className="flex items-center justify-between p-4 border-b border-gray-100">
          <div className="flex items-center gap-3">
            <h2 className="font-medium">{medication.nameEn}</h2>
            <Badge variant={medication.inStock ? 'success' : 'error'}>
              {medication.inStock ? t('inStock') : t('outOfStock')}
            </Badge>
            {medication.requiresPrescription && (
              <Badge variant="warning">{t('requiresPrescription')}</Badge>
            )}
          </div>
          <button
            onClick={onClose}
            className="p-2 hover:bg-gray-100 rounded-lg transition-colors"
          >
            <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        {/* Content */}
        <div className="p-4 overflow-y-auto max-h-[calc(80vh-120px)]">
          {/* Basic Info */}
          <div className="mb-6 p-4 bg-gray-50 rounded-xl">
            <h3 className="text-sm font-medium text-gray-500 mb-3">{t('basicInfo')}</h3>
            <div className="grid grid-cols-2 gap-4 text-sm">
              <div>
                <span className="text-gray-500">{t('name')} (EN):</span>
                <span className="ml-2 font-medium">{medication.nameEn}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('name')} (DE):</span>
                <span className="ml-2 font-medium">{medication.nameDe}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('name')} (HE):</span>
                <span className="ml-2 font-medium">{medication.nameHe}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('form')}:</span>
                <span className="ml-2">{medication.form || '-'}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('activeIngredient')} (EN):</span>
                <span className="ml-2">{medication.activeIngredientEn}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('activeIngredient')} (DE):</span>
                <span className="ml-2">{medication.activeIngredientDe}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('activeIngredient')} (HE):</span>
                <span className="ml-2">{medication.activeIngredientHe}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('strength')}:</span>
                <span className="ml-2">
                  {medication.strengthMg ? `${medication.strengthMg} mg` : '-'}
                </span>
              </div>
              <div>
                <span className="text-gray-500">{t('category')}:</span>
                <span className="ml-2">{medication.category || '-'}</span>
              </div>
            </div>
          </div>

          {/* Stock Info */}
          <div className="mb-6 p-4 bg-blue-50 rounded-xl">
            <h3 className="text-sm font-medium text-gray-500 mb-3">{t('stockInfo')}</h3>
            <div className="grid grid-cols-3 gap-4 text-sm">
              <div>
                <span className="text-gray-500">{t('stock')}:</span>
                <span className="ml-2 font-medium">{medication.stockQuantity}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('price')}:</span>
                <span className="ml-2 font-medium">{formatPrice(medication.price)}</span>
              </div>
              <div>
                <span className="text-gray-500">{t('status')}:</span>
                <span className="ml-2">
                  {medication.inStock ? t('inStock') : t('outOfStock')}
                </span>
              </div>
            </div>
          </div>

          {/* Description */}
          {(medication.descriptionEn || medication.descriptionDe || medication.descriptionHe) && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('description')}</h3>
              <div className="space-y-3">
                {medication.descriptionEn && (
                  <div className="p-3 bg-gray-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">English</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.descriptionEn}</p>
                  </div>
                )}
                {medication.descriptionDe && (
                  <div className="p-3 bg-gray-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">Deutsch</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.descriptionDe}</p>
                  </div>
                )}
                {medication.descriptionHe && (
                  <div className="p-3 bg-gray-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">עברית</div>
                    <p className="text-sm whitespace-pre-wrap" dir="rtl">{medication.descriptionHe}</p>
                  </div>
                )}
              </div>
            </div>
          )}

          {/* Instructions */}
          {(medication.instructionsEn || medication.instructionsDe || medication.instructionsHe) && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('instructions')}</h3>
              <div className="space-y-3">
                {medication.instructionsEn && (
                  <div className="p-3 bg-green-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">English</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.instructionsEn}</p>
                  </div>
                )}
                {medication.instructionsDe && (
                  <div className="p-3 bg-green-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">Deutsch</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.instructionsDe}</p>
                  </div>
                )}
                {medication.instructionsHe && (
                  <div className="p-3 bg-green-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">עברית</div>
                    <p className="text-sm whitespace-pre-wrap" dir="rtl">{medication.instructionsHe}</p>
                  </div>
                )}
              </div>
            </div>
          )}

          {/* Usage Instructions */}
          {(medication.usageInstructionsEn || medication.usageInstructionsDe || medication.usageInstructionsHe) && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('usageInfo')}</h3>
              <div className="space-y-3">
                {medication.usageInstructionsEn && (
                  <div className="p-3 bg-teal-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">English</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.usageInstructionsEn}</p>
                  </div>
                )}
                {medication.usageInstructionsDe && (
                  <div className="p-3 bg-teal-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">Deutsch</div>
                    <p className="text-sm whitespace-pre-wrap">{medication.usageInstructionsDe}</p>
                  </div>
                )}
                {medication.usageInstructionsHe && (
                  <div className="p-3 bg-teal-50 rounded-xl">
                    <div className="text-xs text-gray-500 mb-1">עברית</div>
                    <p className="text-sm whitespace-pre-wrap" dir="rtl">{medication.usageInstructionsHe}</p>
                  </div>
                )}
              </div>
              {(medication.maxDailyDose || medication.ageRestriction > 0) && (
                <div className="mt-3 p-3 bg-gray-50 rounded-xl">
                  <div className="grid grid-cols-2 gap-4 text-sm">
                    {medication.maxDailyDose && (
                      <div>
                        <span className="text-gray-500">{t('maxDailyDose')}:</span>
                        <span className="ml-2">{medication.maxDailyDose}</span>
                      </div>
                    )}
                    {medication.ageRestriction > 0 && (
                      <div>
                        <span className="text-gray-500">{t('ageRestriction')}:</span>
                        <span className="ml-2">{medication.ageRestriction}+</span>
                      </div>
                    )}
                  </div>
                </div>
              )}
            </div>
          )}

          {/* Warnings */}
          {medication.warnings && medication.warnings.length > 0 && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('warnings')}</h3>
              <div className="p-3 bg-red-50 rounded-xl">
                <ul className="space-y-2">
                  {medication.warnings.map((warning, index) => (
                    <li key={index} className="text-sm flex items-start gap-2">
                      <span className="text-red-500 mt-1">⚠️</span>
                      <span>{warning}</span>
                    </li>
                  ))}
                </ul>
              </div>
            </div>
          )}

          {/* Side Effects */}
          {medication.sideEffects && medication.sideEffects.length > 0 && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('sideEffects')}</h3>
              <div className="p-3 bg-yellow-50 rounded-xl">
                <ul className="space-y-2">
                  {medication.sideEffects.map((effect, index) => (
                    <li key={index} className="text-sm flex items-start gap-2">
                      <span className="text-yellow-600 mt-1">•</span>
                      <span>{effect}</span>
                    </li>
                  ))}
                </ul>
              </div>
            </div>
          )}

          {/* Symptom Keywords */}
          {medication.symptomKeywords && medication.symptomKeywords.length > 0 && (
            <div className="mb-6">
              <h3 className="text-sm font-medium text-gray-500 mb-3">{t('symptomKeywords')}</h3>
              <div className="flex flex-wrap gap-2">
                {medication.symptomKeywords.map((keyword, index) => (
                  <Badge key={index} variant="info">
                    {keyword}
                  </Badge>
                ))}
              </div>
            </div>
          )}

          {/* Metadata */}
          <div className="p-4 bg-gray-50 rounded-xl text-xs text-gray-500">
            <div className="grid grid-cols-2 gap-2">
              <div>
                <span>ID:</span>
                <code className="ml-2 bg-gray-100 px-2 py-1 rounded">{medication.id}</code>
              </div>
              <div>
                <span>{t('createdAt')}:</span>
                <span className="ml-2">{new Date(medication.createdAt).toLocaleString()}</span>
              </div>
            </div>
          </div>
        </div>
      </motion.div>
    </motion.div>
  );
};
