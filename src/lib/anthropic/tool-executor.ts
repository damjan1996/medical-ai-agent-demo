import {
  findMedicationByName,
  checkStockFast,
  searchMedications,
  getAllMedications,
  checkInteractionCached,
  findBySymptom,
  MedicationData
} from '@/lib/cache/medications';
import { ToolName, ToolResult } from './tools';

type LangSuffix = '_en' | '_he' | '_de';

// Helper to get localized field
function getLocalizedField(med: MedicationData, field: string, langSuffix: LangSuffix): string {
  const key = `${field}${langSuffix}` as keyof MedicationData;
  return (med[key] as string) || '';
}

export async function executeToolCall(
  toolName: ToolName,
  input: Record<string, unknown>,
  language: string
): Promise<ToolResult> {
  const getLangSuffix = (): LangSuffix => {
    if (language === 'he') return '_he';
    if (language === 'de') return '_de';
    return '_en';
  };

  const langSuffix = getLangSuffix();

  // WARNING: Ensure no duplicate case statements below - TypeScript won't catch duplicate string literals
  // Each tool name should appear exactly once in this switch statement
  switch (toolName) {
    case 'get_medication_info': {
      const query = input.query as string;
      const strength_mg = input.strength_mg as number | undefined;

      // Use cache instead of DB query - MUCH faster
      let results = await searchMedications(query, 5);

      // Filter by strength if specified
      if (strength_mg && results.length > 0) {
        results = results.filter(med => med.strength_mg === strength_mg);
      }

      if (results.length === 0) {
        return {
          success: true,
          data: {
            found: false,
            message: 'Medication not found in our database.',
          },
        };
      }

      const formattedData = results.map((med) => ({
        id: med.id,
        name: getLocalizedField(med, 'name', langSuffix),
        active_ingredient: getLocalizedField(med, 'active_ingredient', langSuffix),
        strength_mg: med.strength_mg,
        form: med.form,
        instructions: getLocalizedField(med, 'instructions', langSuffix),
        description: getLocalizedField(med, 'description', langSuffix),
        requires_prescription: med.requires_prescription,
        in_stock: med.in_stock,
        price: med.price,
        category: med.category,
      }));

      return { success: true, data: { found: true, medications: formattedData } };
    }

    case 'check_stock': {
      const medication_name = input.medication_name as string;
      if (!medication_name) {
        return { success: false, error: 'Medication name required' };
      }

      const cached = await checkStockFast(medication_name);
      if (cached.found) {
        return {
          success: true,
          data: {
            found: true,
            name: cached.name,
            in_stock: cached.inStock,
            available: cached.inStock,
          },
        };
      }

      return {
        success: true,
        data: {
          found: false,
          message: language === 'de'
            ? 'Medikament nicht gefunden.'
            : language === 'he'
            ? 'התרופה לא נמצאה.'
            : 'Medication not found.',
        },
      };
    }

    case 'get_alternatives': {
      const original_medication_name = input.original_medication_name as string;
      if (!original_medication_name) {
        return { success: false, error: 'Original medication name required' };
      }

      const original = await findMedicationByName(original_medication_name);
      if (!original) {
        return {
          success: true,
          data: { found: false, alternatives: [] },
        };
      }

      const allMeds = await getAllMedications();
      const ingredient = original.active_ingredient_en.toLowerCase();

      const alternatives = allMeds
        .filter(med => med.active_ingredient_en?.toLowerCase().includes(ingredient) && med.in_stock)
        .map(med => ({
          name: getLocalizedField(med, 'name', langSuffix),
          strength_mg: med.strength_mg,
          price: med.price,
        }));

      return {
        success: true,
        data: { alternatives, count: alternatives.length },
      };
    }

    case 'check_interactions': {
      const drug_a = input.drug_a as string;
      const drug_b = input.drug_b as string;

      // Use cache to find medications
      const medA = await findMedicationByName(drug_a);
      const medB = await findMedicationByName(drug_b);

      if (!medA || !medB) {
        return {
          success: true,
          data: {
            found: false,
            has_interaction: false,
            message: language === 'de'
              ? 'Medikament nicht gefunden. Bitte Apotheker konsultieren.'
              : language === 'he'
              ? 'התרופה לא נמצאה. אנא התייעצו עם רוקח.'
              : 'Medication not found. Please consult pharmacist.',
          },
        };
      }

      // Check interactions from cache - no DB query
      const interaction = await checkInteractionCached(medA.id, medB.id);

      if (!interaction) {
        return {
          success: true,
          data: {
            has_interaction: false,
            message: language === 'de'
              ? 'Keine Wechselwirkungen bekannt.'
              : language === 'he'
              ? 'לא נמצאו אינטראקציות.'
              : 'No known interactions.',
          },
        };
      }

      const descKey = langSuffix === '_de' ? 'descriptionDe' : langSuffix === '_he' ? 'descriptionHe' : 'descriptionEn';
      const recKey = langSuffix === '_de' ? 'recommendationDe' : langSuffix === '_he' ? 'recommendationHe' : 'recommendationEn';

      return {
        success: true,
        data: {
          has_interaction: true,
          severity: interaction.severity,
          description: interaction[descKey] || interaction.descriptionEn,
          recommendation: interaction[recKey] || interaction.recommendationEn,
        },
      };
    }

    case 'transfer_to_pharmacist': {
      // Return minimal data - let Claude handle the response text
      return {
        success: true,
        data: { transferred: true },
      };
    }

    case 'find_by_symptom': {
      const symptom = input.symptom as string;
      if (!symptom) {
        return { success: false, error: 'Symptom required' };
      }

      // Use cache to find medications by symptom - fully from cache
      const results = await findBySymptom(symptom);

      if (results.length === 0) {
        return {
          success: true,
          data: {
            found: false,
            message: language === 'de'
              ? 'Keine passenden rezeptfreien Medikamente gefunden.'
              : language === 'he'
              ? 'לא נמצאו תרופות ללא מרשם מתאימות.'
              : 'No matching over-the-counter medications found.',
          },
        };
      }

      const formattedData = results.map((med) => ({
        id: med.id,
        name: getLocalizedField(med, 'name', langSuffix),
        active_ingredient: getLocalizedField(med, 'active_ingredient', langSuffix),
        strength_mg: med.strength_mg,
        form: med.form,
        instructions: getLocalizedField(med, 'instructions', langSuffix),
        description: getLocalizedField(med, 'description', langSuffix),
        in_stock: med.in_stock,
        price: med.price,
        category: med.category,
      }));

      return { success: true, data: { found: true, medications: formattedData, count: formattedData.length } };
    }

    default:
      return { success: false, error: `Unknown tool: ${toolName}` };
  }
}
