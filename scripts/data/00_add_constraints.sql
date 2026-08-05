-- =====================================================
-- ADD UNIQUE CONSTRAINTS FOR ON CONFLICT CLAUSES
-- Run this FIRST before loading any data files
-- =====================================================

-- Medications: unique constraint on name_en
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'medications_name_en_unique'
    ) THEN
        ALTER TABLE public.medications
        ADD CONSTRAINT medications_name_en_unique UNIQUE (name_en);
    END IF;
END $$;

-- Symptoms: unique constraint on name_en
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'symptoms_name_en_unique'
    ) THEN
        ALTER TABLE public.symptoms
        ADD CONSTRAINT symptoms_name_en_unique UNIQUE (name_en);
    END IF;
END $$;

-- Drug interactions: unique constraint on medication pair
-- Note: This is already defined in the table with UNIQUE(medication_1_id, medication_2_id)
-- but we ensure it exists
DO $$
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM pg_constraint
        WHERE conname = 'drug_interactions_medication_1_id_medication_2_id_key'
    ) THEN
        ALTER TABLE public.drug_interactions
        ADD CONSTRAINT drug_interactions_medication_1_id_medication_2_id_key
        UNIQUE (medication_1_id, medication_2_id);
    END IF;
END $$;

-- Symptom_medications already has UNIQUE(symptom_id, medication_id) from table definition

SELECT 'Constraints added successfully!' as status;
