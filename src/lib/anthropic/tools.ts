import Anthropic from '@anthropic-ai/sdk';

export const PHARMACY_TOOLS: Anthropic.Tool[] = [
  {
    name: 'get_medication_info',
    description: 'Get medication details by name or ingredient',
    input_schema: {
      type: 'object' as const,
      properties: {
        query: { type: 'string', description: 'Medication name or ingredient' },
        strength_mg: { type: 'number', description: 'Strength in mg (optional)' },
      },
      required: ['query'],
    },
  },
  {
    name: 'check_stock',
    description: 'Check if medication is in stock',
    input_schema: {
      type: 'object' as const,
      properties: {
        medication_name: { type: 'string', description: 'Medication name' },
      },
      required: ['medication_name'],
    },
  },
  {
    name: 'get_alternatives',
    description: 'Find alternatives with same active ingredient',
    input_schema: {
      type: 'object' as const,
      properties: {
        original_medication_name: { type: 'string', description: 'Original medication' },
      },
      required: ['original_medication_name'],
    },
  },
  {
    name: 'check_interactions',
    description: 'Check drug interactions between two medications',
    input_schema: {
      type: 'object' as const,
      properties: {
        drug_a: { type: 'string', description: 'First drug' },
        drug_b: { type: 'string', description: 'Second drug' },
      },
      required: ['drug_a', 'drug_b'],
    },
  },
  {
    name: 'transfer_to_pharmacist',
    description: 'Transfer to pharmacist for medical advice or safety concerns',
    input_schema: {
      type: 'object' as const,
      properties: {
        reason: { type: 'string', enum: ['medical_advice', 'safety', 'complex', 'customer_request'] },
        summary: { type: 'string', description: 'Brief summary' },
      },
      required: ['reason', 'summary'],
    },
  },
  {
    name: 'find_by_symptom',
    description: 'Search for over-the-counter medications that treat specific symptoms',
    input_schema: {
      type: 'object' as const,
      properties: {
        symptom: { type: 'string', description: 'Symptom to search for' },
      },
      required: ['symptom'],
    },
  },
];

export type ToolName =
  | 'get_medication_info'
  | 'check_stock'
  | 'get_alternatives'
  | 'check_interactions'
  | 'transfer_to_pharmacist'
  | 'find_by_symptom';

export interface ToolResult {
  success: boolean;
  data?: Record<string, unknown>;
  error?: string;
}
