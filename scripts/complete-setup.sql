-- =====================================================
-- PharmAssist Complete Database Setup
-- Run this ONCE in Supabase SQL Editor
-- =====================================================

-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- 1. MEDICATIONS TABLE (must be created FIRST)
-- =====================================================
CREATE TABLE IF NOT EXISTS public.medications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name_en TEXT NOT NULL,
    name_de TEXT NOT NULL,
    name_he TEXT NOT NULL,
    active_ingredient_en TEXT,
    active_ingredient_de TEXT,
    active_ingredient_he TEXT,
    strength_mg DECIMAL,
    form TEXT CHECK (form IN ('tablet', 'capsule', 'syrup', 'cream', 'ointment', 'drops', 'injection', 'powder', 'spray', 'nasal_spray', 'eye_drops', 'chewable_tablet', 'suppository', 'patch')),
    category TEXT CHECK (category IN ('pain_relief', 'cold_flu', 'allergy', 'digestive', 'skin_care', 'vitamins', 'antibiotics', 'cardiovascular', 'diabetes', 'mental_health', 'sleep', 'eye_care', 'first_aid', 'other')),
    instructions_en TEXT,
    instructions_de TEXT,
    instructions_he TEXT,
    description_en TEXT,
    description_de TEXT,
    description_he TEXT,
    usage_instructions_en TEXT,
    usage_instructions_de TEXT,
    usage_instructions_he TEXT,
    requires_prescription BOOLEAN DEFAULT false,
    in_stock BOOLEAN DEFAULT true,
    stock_quantity INTEGER DEFAULT 0,
    price DECIMAL(10,2),
    warnings TEXT[],
    side_effects TEXT[],
    symptom_keywords TEXT[],
    age_restriction INTEGER DEFAULT 0,
    max_daily_dose TEXT,
    image_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- 2. CUSTOMERS TABLE (extends Supabase Auth users)
-- =====================================================
CREATE TABLE IF NOT EXISTS public.customers (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT UNIQUE NOT NULL,
    first_name TEXT,
    last_name TEXT,
    date_of_birth DATE,
    gender TEXT CHECK (gender IN ('male', 'female', 'other', 'prefer_not_to_say')),
    phone TEXT,
    street TEXT,
    house_number TEXT,
    postal_code TEXT,
    city TEXT,
    country TEXT DEFAULT 'Germany',
    insurance_provider TEXT,
    insurance_number TEXT,
    allergies TEXT[],
    chronic_conditions TEXT[],
    current_medications TEXT[],
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    preferred_language TEXT DEFAULT 'de' CHECK (preferred_language IN ('en', 'de', 'he')),
    marketing_consent BOOLEAN DEFAULT false,
    is_admin BOOLEAN DEFAULT false,
    terms_accepted_at TIMESTAMPTZ,
    email_verified_at TIMESTAMPTZ,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- 3. CONVERSATIONS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS public.conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    customer_id UUID REFERENCES public.customers(id) ON DELETE CASCADE,
    session_id TEXT UNIQUE NOT NULL,
    channel TEXT NOT NULL CHECK (channel IN ('chat', 'voice')),
    language TEXT DEFAULT 'de',
    title TEXT,
    summary TEXT,
    status TEXT DEFAULT 'active' CHECK (status IN ('active', 'completed', 'archived')),
    started_at TIMESTAMPTZ DEFAULT NOW(),
    ended_at TIMESTAMPTZ,
    last_message_at TIMESTAMPTZ DEFAULT NOW(),
    metadata JSONB DEFAULT '{}'::jsonb
);

-- =====================================================
-- 4. MESSAGES TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS public.messages (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    conversation_id UUID REFERENCES public.conversations(id) ON DELETE CASCADE,
    role TEXT NOT NULL CHECK (role IN ('user', 'assistant', 'system')),
    content TEXT NOT NULL,
    tool_calls JSONB,
    audio_url TEXT,
    duration_seconds FLOAT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- 5. SYMPTOMS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS public.symptoms (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name_en TEXT NOT NULL,
    name_de TEXT NOT NULL,
    name_he TEXT NOT NULL,
    category TEXT NOT NULL,
    severity_levels TEXT[] DEFAULT ARRAY['mild', 'moderate', 'severe'],
    common_causes_en TEXT[],
    common_causes_de TEXT[],
    common_causes_he TEXT[],
    when_to_see_doctor_en TEXT,
    when_to_see_doctor_de TEXT,
    when_to_see_doctor_he TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- =====================================================
-- 6. SYMPTOM_MEDICATIONS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS public.symptom_medications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    symptom_id UUID REFERENCES public.symptoms(id) ON DELETE CASCADE,
    medication_id UUID REFERENCES public.medications(id) ON DELETE CASCADE,
    effectiveness_rating INTEGER CHECK (effectiveness_rating BETWEEN 1 AND 5),
    is_first_choice BOOLEAN DEFAULT false,
    notes_en TEXT,
    notes_de TEXT,
    notes_he TEXT,
    contraindications TEXT[],
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(symptom_id, medication_id)
);

-- =====================================================
-- 7. DRUG INTERACTIONS TABLE
-- =====================================================
CREATE TABLE IF NOT EXISTS public.drug_interactions (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    medication_1_id UUID REFERENCES public.medications(id) ON DELETE CASCADE,
    medication_2_id UUID REFERENCES public.medications(id) ON DELETE CASCADE,
    severity TEXT CHECK (severity IN ('mild', 'moderate', 'severe', 'contraindicated')),
    description_en TEXT,
    description_de TEXT,
    description_he TEXT,
    recommendation_en TEXT,
    recommendation_de TEXT,
    recommendation_he TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(medication_1_id, medication_2_id)
);

-- =====================================================
-- 8. CREATE INDEXES
-- =====================================================
CREATE INDEX IF NOT EXISTS idx_customers_email ON public.customers(email);
CREATE INDEX IF NOT EXISTS idx_customers_is_admin ON public.customers(is_admin);
CREATE INDEX IF NOT EXISTS idx_conversations_customer_id ON public.conversations(customer_id);
CREATE INDEX IF NOT EXISTS idx_conversations_session_id ON public.conversations(session_id);
CREATE INDEX IF NOT EXISTS idx_messages_conversation_id ON public.messages(conversation_id);
CREATE INDEX IF NOT EXISTS idx_medications_category ON public.medications(category);
CREATE INDEX IF NOT EXISTS idx_medications_in_stock ON public.medications(in_stock);
CREATE INDEX IF NOT EXISTS idx_medications_symptom_keywords ON public.medications USING GIN(symptom_keywords);

-- =====================================================
-- 9. ENABLE ROW LEVEL SECURITY
-- =====================================================
ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.symptoms ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.symptom_medications ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.medications ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.drug_interactions ENABLE ROW LEVEL SECURITY;

-- =====================================================
-- 10. RLS POLICIES
-- =====================================================

-- Drop existing policies if they exist (to avoid conflicts)
DROP POLICY IF EXISTS "Users can view own customer data" ON public.customers;
DROP POLICY IF EXISTS "Users can update own customer data" ON public.customers;
DROP POLICY IF EXISTS "Users can insert own customer data" ON public.customers;
DROP POLICY IF EXISTS "Admins can view all customers" ON public.customers;
DROP POLICY IF EXISTS "Service role can manage all customers" ON public.customers;

DROP POLICY IF EXISTS "Users can view own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Users can create own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Users can update own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Admins can view all conversations" ON public.conversations;
DROP POLICY IF EXISTS "Service role can manage all conversations" ON public.conversations;

DROP POLICY IF EXISTS "Users can view own messages" ON public.messages;
DROP POLICY IF EXISTS "Users can create messages in own conversations" ON public.messages;
DROP POLICY IF EXISTS "Admins can view all messages" ON public.messages;
DROP POLICY IF EXISTS "Service role can manage all messages" ON public.messages;

DROP POLICY IF EXISTS "Anyone can view symptoms" ON public.symptoms;
DROP POLICY IF EXISTS "Anyone can view symptom_medications" ON public.symptom_medications;
DROP POLICY IF EXISTS "Anyone can view medications" ON public.medications;
DROP POLICY IF EXISTS "Anyone can view drug_interactions" ON public.drug_interactions;

-- Customers policies
CREATE POLICY "Users can view own customer data" ON public.customers
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own customer data" ON public.customers
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own customer data" ON public.customers
    FOR INSERT WITH CHECK (auth.uid() = id);

CREATE POLICY "Admins can view all customers" ON public.customers
    FOR SELECT USING (
        EXISTS (SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true)
    );

-- Conversations policies
CREATE POLICY "Users can view own conversations" ON public.conversations
    FOR SELECT USING (customer_id = auth.uid());

CREATE POLICY "Users can create own conversations" ON public.conversations
    FOR INSERT WITH CHECK (customer_id = auth.uid());

CREATE POLICY "Users can update own conversations" ON public.conversations
    FOR UPDATE USING (customer_id = auth.uid());

CREATE POLICY "Admins can view all conversations" ON public.conversations
    FOR SELECT USING (
        EXISTS (SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true)
    );

-- Messages policies
CREATE POLICY "Users can view own messages" ON public.messages
    FOR SELECT USING (
        conversation_id IN (SELECT id FROM public.conversations WHERE customer_id = auth.uid())
    );

CREATE POLICY "Users can create messages in own conversations" ON public.messages
    FOR INSERT WITH CHECK (
        conversation_id IN (SELECT id FROM public.conversations WHERE customer_id = auth.uid())
    );

CREATE POLICY "Admins can view all messages" ON public.messages
    FOR SELECT USING (
        EXISTS (SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true)
    );

-- Public data policies (everyone can read)
CREATE POLICY "Anyone can view symptoms" ON public.symptoms FOR SELECT USING (true);
CREATE POLICY "Anyone can view symptom_medications" ON public.symptom_medications FOR SELECT USING (true);
CREATE POLICY "Anyone can view medications" ON public.medications FOR SELECT USING (true);
CREATE POLICY "Anyone can view drug_interactions" ON public.drug_interactions FOR SELECT USING (true);

-- =====================================================
-- 11. TRIGGERS
-- =====================================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

DROP TRIGGER IF EXISTS update_customers_updated_at ON public.customers;
CREATE TRIGGER update_customers_updated_at
    BEFORE UPDATE ON public.customers
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

DROP TRIGGER IF EXISTS update_medications_updated_at ON public.medications;
CREATE TRIGGER update_medications_updated_at
    BEFORE UPDATE ON public.medications
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- 12. AUTO-CREATE CUSTOMER ON SIGNUP
-- =====================================================
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.customers (id, email, first_name, last_name)
    VALUES (
        NEW.id,
        NEW.email,
        COALESCE(NEW.raw_user_meta_data->>'first_name', ''),
        COALESCE(NEW.raw_user_meta_data->>'last_name', '')
    );
    RETURN NEW;
END;
$$ language 'plpgsql' SECURITY DEFINER;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- =====================================================
-- 13. SEED MEDICATIONS DATA
-- =====================================================
INSERT INTO public.medications (
    name_en, name_de, name_he,
    active_ingredient_en, active_ingredient_de, active_ingredient_he,
    strength_mg, form, category,
    instructions_en, instructions_de, instructions_he,
    description_en, description_de, description_he,
    requires_prescription, in_stock, stock_quantity, price,
    warnings, side_effects, symptom_keywords, age_restriction, max_daily_dose
) VALUES
-- Ibuprofen
(
    'Ibuprofen 400mg', 'Ibuprofen 400mg', 'איבופרופן 400 מ"ג',
    'Ibuprofen', 'Ibuprofen', 'איבופרופן',
    400, 'tablet', 'pain_relief',
    'Take 1-2 tablets every 6-8 hours with food. Do not exceed 6 tablets in 24 hours.',
    'Nehmen Sie 1-2 Tabletten alle 6-8 Stunden mit dem Essen ein. Überschreiten Sie nicht 6 Tabletten in 24 Stunden.',
    'קחו 1-2 טבליות כל 6-8 שעות עם אוכל. אל תעברו על 6 טבליות ב-24 שעות.',
    'Non-steroidal anti-inflammatory drug (NSAID) for pain, fever, and inflammation.',
    'Nichtsteroidales Antirheumatikum (NSAR) gegen Schmerzen, Fieber und Entzündungen.',
    'תרופה נוגדת דלקת לא סטרואידית לכאב, חום ודלקת.',
    false, true, 250, 7.99,
    ARRAY['Do not use if allergic to NSAIDs', 'Avoid if you have stomach ulcers'],
    ARRAY['Stomach upset', 'Nausea', 'Dizziness'],
    ARRAY['pain', 'headache', 'back pain', 'muscle pain', 'toothache', 'fever', 'inflammation'],
    12, '2400mg'
),
-- Paracetamol
(
    'Paracetamol 500mg', 'Paracetamol 500mg', 'פרצטמול 500 מ"ג',
    'Paracetamol', 'Paracetamol', 'פרצטמול',
    500, 'tablet', 'pain_relief',
    'Take 1-2 tablets every 4-6 hours. Do not exceed 8 tablets in 24 hours.',
    'Nehmen Sie 1-2 Tabletten alle 4-6 Stunden ein. Überschreiten Sie nicht 8 Tabletten in 24 Stunden.',
    'קחו 1-2 טבליות כל 4-6 שעות. אל תעברו על 8 טבליות ב-24 שעות.',
    'Pain reliever and fever reducer. Gentle on the stomach.',
    'Schmerzmittel und Fiebersenker. Magenfreundlich.',
    'משכך כאבים ומוריד חום. עדין לקיבה.',
    false, true, 500, 4.99,
    ARRAY['Do not exceed recommended dose', 'Avoid alcohol while taking'],
    ARRAY['Rarely causes side effects when used correctly'],
    ARRAY['pain', 'headache', 'fever', 'cold', 'flu', 'toothache'],
    0, '4000mg'
),
-- Aspirin
(
    'Aspirin 500mg', 'Aspirin 500mg', 'אספירין 500 מ"ג',
    'Acetylsalicylic acid', 'Acetylsalicylsäure', 'חומצה אצטילסליצילית',
    500, 'tablet', 'pain_relief',
    'Take 1-2 tablets every 4-6 hours. Do not exceed 8 tablets in 24 hours.',
    'Nehmen Sie 1-2 Tabletten alle 4-6 Stunden. Überschreiten Sie nicht 8 Tabletten in 24 Stunden.',
    'קחו 1-2 טבליות כל 4-6 שעות. אל תעברו על 8 טבליות ב-24 שעות.',
    'Pain reliever, fever reducer, and anti-inflammatory.',
    'Schmerzmittel, Fiebersenker und entzündungshemmend.',
    'משכך כאבים, מוריד חום ונוגד דלקת.',
    false, true, 300, 5.49,
    ARRAY['Not for children under 16', 'Avoid if you have stomach problems'],
    ARRAY['Stomach irritation', 'Increased bleeding tendency'],
    ARRAY['pain', 'headache', 'fever', 'inflammation', 'heart protection'],
    16, '4000mg'
),
-- Grippostad C
(
    'Grippostad C', 'Grippostad C', 'גריפוסטד C',
    'Paracetamol, Vitamin C, Caffeine', 'Paracetamol, Vitamin C, Coffein', 'פרצטמול, ויטמין C, קפאין',
    500, 'powder', 'cold_flu',
    'Dissolve 1 sachet in hot water every 6-8 hours. Maximum 4 sachets per day.',
    'Lösen Sie 1 Beutel in heißem Wasser alle 6-8 Stunden auf. Maximal 4 Beutel pro Tag.',
    'המיסו שקית אחת במים חמים כל 6-8 שעות. מקסימום 4 שקיות ליום.',
    'Hot drink for relief of cold and flu symptoms.',
    'Heißgetränk zur Linderung von Erkältungs- und Grippesymptomen.',
    'משקה חם להקלה על תסמיני הצטננות ושפעת.',
    false, true, 180, 8.99,
    ARRAY['Do not combine with other paracetamol products', 'Contains caffeine'],
    ARRAY['Nervousness', 'Insomnia', 'Stomach upset'],
    ARRAY['cold', 'flu', 'fever', 'runny nose', 'sore throat', 'body aches'],
    12, '4 sachets'
),
-- Nasal Spray
(
    'Nasal Decongestant Spray', 'Nasenspray Abschwellend', 'תרסיס אף לטיפול בגודש',
    'Oxymetazoline', 'Oxymetazolin', 'אוקסימטאזולין',
    0.5, 'nasal_spray', 'cold_flu',
    'Spray 1-2 times in each nostril every 10-12 hours. Do not use for more than 7 days.',
    'Sprühen Sie 1-2 Mal in jedes Nasenloch alle 10-12 Stunden. Nicht länger als 7 Tage verwenden.',
    'התזו 1-2 פעמים בכל נחיר כל 10-12 שעות. אל תשתמשו יותר מ-7 ימים.',
    'Decongestant nasal spray for blocked nose.',
    'Abschwellendes Nasenspray zur Linderung bei verstopfter Nase.',
    'תרסיס אף לטיפול בגודש באף.',
    false, true, 120, 6.49,
    ARRAY['Do not use for more than 7 days', 'Rebound congestion may occur'],
    ARRAY['Burning sensation', 'Sneezing', 'Dry nose'],
    ARRAY['blocked nose', 'stuffy nose', 'nasal congestion', 'cold', 'sinusitis'],
    6, '3 sprays per nostril per day'
),
-- Cetirizine
(
    'Cetirizine 10mg', 'Cetirizin 10mg', 'צטיריזין 10 מ"ג',
    'Cetirizine', 'Cetirizin', 'צטיריזין',
    10, 'tablet', 'allergy',
    'Take 1 tablet once daily.',
    'Nehmen Sie 1 Tablette einmal täglich ein.',
    'קחו טבליה אחת פעם ביום.',
    'Non-drowsy antihistamine for allergy relief.',
    'Nicht müde machendes Antihistaminikum zur Allergielinderung.',
    'אנטיהיסטמין שלא גורם לנמנום להקלה על אלרגיות.',
    false, true, 200, 9.99,
    ARRAY['May cause drowsiness in some people', 'Avoid alcohol'],
    ARRAY['Drowsiness', 'Dry mouth', 'Headache'],
    ARRAY['allergy', 'hay fever', 'allergic rhinitis', 'itching', 'hives', 'sneezing'],
    6, '10mg'
),
-- Omeprazole
(
    'Omeprazole 20mg', 'Omeprazol 20mg', 'אומפראזול 20 מ"ג',
    'Omeprazole', 'Omeprazol', 'אומפראזול',
    20, 'capsule', 'digestive',
    'Take 1 capsule daily before breakfast.',
    'Nehmen Sie 1 Kapsel täglich vor dem Frühstück.',
    'קחו כמוסה אחת ביום לפני ארוחת הבוקר.',
    'Proton pump inhibitor for heartburn and acid reflux.',
    'Protonenpumpenhemmer gegen Sodbrennen und Reflux.',
    'מעכב משאבת פרוטונים לצרבת וריפלוקס חומצי.',
    false, true, 90, 12.99,
    ARRAY['Do not use for more than 14 days without medical advice'],
    ARRAY['Headache', 'Diarrhea', 'Stomach pain'],
    ARRAY['heartburn', 'acid reflux', 'stomach acid', 'indigestion', 'GERD'],
    18, '20mg'
),
-- Loperamide
(
    'Loperamide 2mg', 'Loperamid 2mg', 'לופרמיד 2 מ"ג',
    'Loperamide', 'Loperamid', 'לופרמיד',
    2, 'capsule', 'digestive',
    'Take 2 capsules initially, then 1 after each loose stool. Maximum 8 per day.',
    'Nehmen Sie anfangs 2 Kapseln, dann 1 nach jedem weichen Stuhl. Maximal 8 pro Tag.',
    'קחו 2 כמוסות בהתחלה, ואז 1 אחרי כל שלשול. מקסימום 8 ליום.',
    'Anti-diarrheal medication.',
    'Mittel gegen Durchfall.',
    'תרופה נגד שלשול.',
    false, true, 100, 6.99,
    ARRAY['Do not use for bloody diarrhea', 'Do not use for more than 2 days'],
    ARRAY['Constipation', 'Bloating', 'Dizziness'],
    ARRAY['diarrhea', 'loose stool', 'traveler diarrhea', 'upset stomach'],
    12, '16mg'
),
-- Hydrocortisone Cream
(
    'Hydrocortisone Cream 1%', 'Hydrocortison-Creme 1%', 'קרם הידרוקורטיזון 1%',
    'Hydrocortisone', 'Hydrocortison', 'הידרוקורטיזון',
    10, 'cream', 'skin_care',
    'Apply a thin layer to affected area 1-2 times daily.',
    'Tragen Sie eine dünne Schicht 1-2 mal täglich auf die betroffene Stelle auf.',
    'מרחו שכבה דקה על האזור הפגוע 1-2 פעמים ביום.',
    'Mild corticosteroid cream for itching and skin irritation.',
    'Milde Kortikosteroid-Creme gegen Juckreiz und Hautreizung.',
    'קרם קורטיקוסטרואיד קל נגד גרד וגירוי בעור.',
    false, true, 80, 7.49,
    ARRAY['Not for long-term use', 'Do not use on infected skin'],
    ARRAY['Skin thinning', 'Burning sensation'],
    ARRAY['itching', 'rash', 'eczema', 'skin irritation', 'insect bites', 'dermatitis'],
    2, 'Apply 1-2 times daily'
),
-- Melatonin
(
    'Melatonin 3mg', 'Melatonin 3mg', 'מלטונין 3 מ"ג',
    'Melatonin', 'Melatonin', 'מלטונין',
    3, 'tablet', 'sleep',
    'Take 1 tablet 30 minutes before bedtime.',
    'Nehmen Sie 1 Tablette 30 Minuten vor dem Schlafengehen ein.',
    'קחו טבליה אחת 30 דקות לפני השינה.',
    'Natural sleep hormone supplement for sleep difficulties.',
    'Natürliches Schlafhormon-Präparat bei Schlafstörungen.',
    'תוסף הורמון שינה טבעי לקשיי שינה.',
    false, true, 90, 11.99,
    ARRAY['May cause drowsiness', 'Do not drive after taking'],
    ARRAY['Drowsiness', 'Headache', 'Dizziness'],
    ARRAY['sleep', 'insomnia', 'jet lag', 'sleep problems', 'difficulty falling asleep'],
    18, '10mg'
),
-- Vitamin D3
(
    'Vitamin D3 1000 IU', 'Vitamin D3 1000 IE', 'ויטמין D3 1000 יחב"ל',
    'Cholecalciferol', 'Cholecalciferol', 'כולקלציפרול',
    NULL, 'tablet', 'vitamins',
    'Take 1 tablet daily with a meal.',
    'Nehmen Sie 1 Tablette täglich zu einer Mahlzeit ein.',
    'קחו טבליה אחת ביום עם ארוחה.',
    'Essential vitamin for bone health and immune function.',
    'Essentielles Vitamin für Knochengesundheit und Immunfunktion.',
    'ויטמין חיוני לבריאות העצמות ותפקוד המערכת החיסונית.',
    false, true, 200, 9.99,
    ARRAY['Do not exceed recommended dose'],
    ARRAY['Usually well tolerated'],
    ARRAY['vitamin deficiency', 'bone health', 'immune support', 'fatigue'],
    0, '4000 IU'
),
-- Vitamin C
(
    'Vitamin C 1000mg', 'Vitamin C 1000mg', 'ויטמין C 1000 מ"ג',
    'Ascorbic acid', 'Ascorbinsäure', 'חומצה אסקורבית',
    1000, 'tablet', 'vitamins',
    'Take 1 tablet daily.',
    'Nehmen Sie 1 Tablette täglich ein.',
    'קחו טבליה אחת ביום.',
    'Antioxidant vitamin for immune support.',
    'Antioxidatives Vitamin für Immununterstützung.',
    'ויטמין נוגד חמצון לתמיכה במערכת החיסונית.',
    false, true, 180, 8.49,
    ARRAY['High doses may cause diarrhea'],
    ARRAY['Stomach upset at high doses'],
    ARRAY['immune support', 'cold prevention', 'antioxidant', 'skin health'],
    0, '2000mg'
),
-- Artificial Tears
(
    'Artificial Tears', 'Künstliche Tränen', 'דמעות מלאכותיות',
    'Hypromellose', 'Hypromellose', 'היפרומלוז',
    NULL, 'eye_drops', 'eye_care',
    'Apply 1-2 drops in affected eye(s) as needed.',
    'Bei Bedarf 1-2 Tropfen in das betroffene Auge/die Augen geben.',
    'הטיפו 1-2 טיפות בעין/עיניים הפגועות לפי הצורך.',
    'Lubricating eye drops for dry or tired eyes.',
    'Befeuchtende Augentropfen für trockene oder müde Augen.',
    'טיפות עיניים מלחלחות לעיניים יבשות או עייפות.',
    false, true, 100, 7.99,
    ARRAY['Remove contact lenses before use'],
    ARRAY['Temporary blurred vision', 'Mild stinging'],
    ARRAY['dry eyes', 'tired eyes', 'eye irritation', 'screen fatigue'],
    0, 'Use as needed'
),
-- Electrolyte Solution
(
    'Electrolyte Solution', 'Elektrolytlösung', 'תמיסת אלקטרוליטים',
    'Sodium, Potassium, Glucose', 'Natrium, Kalium, Glucose', 'נתרן, אשלגן, גלוקוז',
    NULL, 'powder', 'first_aid',
    'Dissolve 1 sachet in 200ml of water. Drink slowly.',
    'Lösen Sie 1 Beutel in 200ml Wasser auf. Langsam trinken.',
    'המיסו שקית אחת ב-200 מ"ל מים. שתו לאט.',
    'Oral rehydration solution for dehydration.',
    'Orale Rehydratationslösung gegen Dehydrierung.',
    'תמיסה לשתייה להחזרת נוזלים.',
    false, true, 50, 8.99,
    ARRAY['See doctor if symptoms persist'],
    ARRAY['Generally well tolerated'],
    ARRAY['dehydration', 'diarrhea', 'vomiting', 'sports recovery', 'hangover'],
    0, 'As needed'
);

-- =====================================================
-- 14. SEED SYMPTOMS DATA
-- =====================================================
INSERT INTO public.symptoms (
    name_en, name_de, name_he, category,
    common_causes_en, common_causes_de, common_causes_he,
    when_to_see_doctor_en, when_to_see_doctor_de, when_to_see_doctor_he
) VALUES
(
    'Headache', 'Kopfschmerzen', 'כאב ראש', 'pain',
    ARRAY['Tension', 'Stress', 'Dehydration', 'Eye strain', 'Lack of sleep'],
    ARRAY['Anspannung', 'Stress', 'Dehydrierung', 'Augenbelastung', 'Schlafmangel'],
    ARRAY['מתח', 'לחץ', 'התייבשות', 'עייפות עיניים', 'חוסר שינה'],
    'Seek help if headache is sudden and severe, with fever, stiff neck, or vision problems.',
    'Suchen Sie Hilfe, wenn die Kopfschmerzen plötzlich und stark sind, mit Fieber, steifem Nacken oder Sehproblemen.',
    'פנו לעזרה אם כאב הראש פתאומי וחמור, עם חום, צוואר נוקשה או בעיות ראייה.'
),
(
    'Cold Symptoms', 'Erkältungssymptome', 'תסמיני הצטננות', 'respiratory',
    ARRAY['Viral infection', 'Weakened immune system', 'Contact with infected person'],
    ARRAY['Virusinfektion', 'Geschwächtes Immunsystem', 'Kontakt mit infizierter Person'],
    ARRAY['זיהום נגיפי', 'מערכת חיסונית מוחלשת', 'מגע עם אדם נגוע'],
    'See a doctor if symptoms worsen after a week, or you have high fever or difficulty breathing.',
    'Suchen Sie einen Arzt auf, wenn sich die Symptome nach einer Woche verschlechtern, oder Sie hohes Fieber oder Atembeschwerden haben.',
    'פנו לרופא אם התסמינים מחמירים אחרי שבוע, או יש לכם חום גבוה או קשיי נשימה.'
),
(
    'Allergies', 'Allergien', 'אלרגיות', 'immune',
    ARRAY['Pollen', 'Dust mites', 'Pet dander', 'Mold', 'Food'],
    ARRAY['Pollen', 'Hausstaubmilben', 'Tierhaare', 'Schimmel', 'Nahrungsmittel'],
    ARRAY['אבקה', 'קרדית אבק', 'קשקשי חיות מחמד', 'עובש', 'מזון'],
    'Seek immediate help for severe reactions: difficulty breathing, swelling of face/throat.',
    'Suchen Sie sofort Hilfe bei schweren Reaktionen: Atembeschwerden, Schwellung von Gesicht/Hals.',
    'פנו לעזרה מיידית בתגובות חמורות: קשיי נשימה, נפיחות בפנים/גרון.'
),
(
    'Heartburn', 'Sodbrennen', 'צרבת', 'digestive',
    ARRAY['Acidic foods', 'Eating before bed', 'Obesity', 'Pregnancy'],
    ARRAY['Saure Lebensmittel', 'Essen vor dem Schlafengehen', 'Übergewicht', 'Schwangerschaft'],
    ARRAY['מזונות חומציים', 'אכילה לפני השינה', 'השמנה', 'הריון'],
    'See a doctor if heartburn occurs more than twice a week or causes difficulty swallowing.',
    'Suchen Sie einen Arzt auf, wenn Sodbrennen mehr als zweimal pro Woche auftritt oder Schluckbeschwerden verursacht.',
    'פנו לרופא אם צרבת מתרחשת יותר מפעמיים בשבוע או גורמת לקושי בבליעה.'
),
(
    'Insomnia', 'Schlaflosigkeit', 'נדודי שינה', 'sleep',
    ARRAY['Stress', 'Caffeine', 'Irregular schedule', 'Screen time before bed'],
    ARRAY['Stress', 'Koffein', 'Unregelmäßiger Zeitplan', 'Bildschirmzeit vor dem Schlafengehen'],
    ARRAY['לחץ', 'קפאין', 'לוח זמנים לא סדיר', 'זמן מסך לפני השינה'],
    'See a doctor if insomnia persists for more than a month or affects daily functioning.',
    'Suchen Sie einen Arzt auf, wenn die Schlaflosigkeit länger als einen Monat anhält oder den Alltag beeinträchtigt.',
    'פנו לרופא אם נדודי השינה נמשכים יותר מחודש או משפיעים על התפקוד היומיומי.'
),
(
    'Skin Irritation', 'Hautreizung', 'גירוי בעור', 'skin',
    ARRAY['Contact with irritants', 'Allergic reaction', 'Dry skin', 'Insect bites'],
    ARRAY['Kontakt mit Reizstoffen', 'Allergische Reaktion', 'Trockene Haut', 'Insektenstiche'],
    ARRAY['מגע עם חומרים מגרים', 'תגובה אלרגית', 'עור יבש', 'עקיצות חרקים'],
    'See a doctor if the rash is widespread, painful, infected, or accompanied by fever.',
    'Suchen Sie einen Arzt auf, wenn der Ausschlag weit verbreitet, schmerzhaft, infiziert oder von Fieber begleitet ist.',
    'פנו לרופא אם הפריחה נרחבת, כואבת, מזוהמת או מלווה בחום.'
);

-- =====================================================
-- 15. SEED DRUG INTERACTIONS
-- =====================================================
-- Get medication IDs first
DO $$
DECLARE
    ibuprofen_id UUID;
    aspirin_id UUID;
    paracetamol_id UUID;
    omeprazole_id UUID;
BEGIN
    SELECT id INTO ibuprofen_id FROM public.medications WHERE name_en = 'Ibuprofen 400mg' LIMIT 1;
    SELECT id INTO aspirin_id FROM public.medications WHERE name_en = 'Aspirin 500mg' LIMIT 1;
    SELECT id INTO paracetamol_id FROM public.medications WHERE name_en = 'Paracetamol 500mg' LIMIT 1;
    SELECT id INTO omeprazole_id FROM public.medications WHERE name_en = 'Omeprazole 20mg' LIMIT 1;

    -- Ibuprofen + Aspirin interaction
    IF ibuprofen_id IS NOT NULL AND aspirin_id IS NOT NULL THEN
        INSERT INTO public.drug_interactions (
            medication_1_id, medication_2_id, severity,
            description_en, description_de, description_he,
            recommendation_en, recommendation_de, recommendation_he
        ) VALUES (
            ibuprofen_id, aspirin_id, 'moderate',
            'Taking ibuprofen with aspirin may reduce the heart-protective effects of aspirin and increase risk of stomach bleeding.',
            'Die Einnahme von Ibuprofen mit Aspirin kann die herzschützende Wirkung von Aspirin verringern und das Risiko von Magenblutungen erhöhen.',
            'נטילת איבופרופן עם אספירין עלולה להפחית את ההשפעות המגנות על הלב של אספירין ולהגביר סיכון לדימום בקיבה.',
            'If you need both, take aspirin first, then wait at least 30 minutes before taking ibuprofen.',
            'Wenn Sie beide benötigen, nehmen Sie zuerst Aspirin und warten Sie mindestens 30 Minuten, bevor Sie Ibuprofen einnehmen.',
            'אם אתם צריכים את שניהם, קחו אספירין קודם ואז המתינו לפחות 30 דקות לפני נטילת איבופרופן.'
        ) ON CONFLICT DO NOTHING;
    END IF;

    -- Ibuprofen + Omeprazole interaction (beneficial)
    IF ibuprofen_id IS NOT NULL AND omeprazole_id IS NOT NULL THEN
        INSERT INTO public.drug_interactions (
            medication_1_id, medication_2_id, severity,
            description_en, description_de, description_he,
            recommendation_en, recommendation_de, recommendation_he
        ) VALUES (
            ibuprofen_id, omeprazole_id, 'mild',
            'Omeprazole may help protect the stomach when taking ibuprofen regularly.',
            'Omeprazol kann helfen, den Magen zu schützen, wenn Ibuprofen regelmäßig eingenommen wird.',
            'אומפראזול עשוי לעזור להגן על הקיבה בעת נטילת איבופרופן באופן קבוע.',
            'This combination can be beneficial for stomach protection. Take omeprazole 30 minutes before ibuprofen.',
            'Diese Kombination kann zum Magenschutz vorteilhaft sein. Nehmen Sie Omeprazol 30 Minuten vor Ibuprofen.',
            'שילוב זה יכול להיות מועיל להגנה על הקיבה. קחו אומפראזול 30 דקות לפני איבופרופן.'
        ) ON CONFLICT DO NOTHING;
    END IF;
END $$;

-- =====================================================
-- SETUP COMPLETE!
-- =====================================================
