-- =====================================================
-- PharmAssist Database Schema Setup
-- =====================================================

-- Enable necessary extensions
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- =====================================================
-- 1. CUSTOMERS TABLE (extends Supabase Auth users)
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

-- Add is_admin column if it doesn't exist (for existing installations)
ALTER TABLE public.customers ADD COLUMN IF NOT EXISTS is_admin BOOLEAN DEFAULT false;

-- =====================================================
-- 2. CONVERSATIONS TABLE (linked to customers)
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
-- 3. MESSAGES TABLE (for conversation history)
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
-- 4. SYMPTOMS TABLE (for symptom-based recommendations)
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
-- 5. SYMPTOM_MEDICATIONS TABLE (mapping symptoms to medications)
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
-- 6. UPDATE MEDICATIONS TABLE (add symptom keywords)
-- =====================================================
ALTER TABLE public.medications
ADD COLUMN IF NOT EXISTS symptom_keywords TEXT[],
ADD COLUMN IF NOT EXISTS description_en TEXT,
ADD COLUMN IF NOT EXISTS description_de TEXT,
ADD COLUMN IF NOT EXISTS description_he TEXT,
ADD COLUMN IF NOT EXISTS usage_instructions_en TEXT,
ADD COLUMN IF NOT EXISTS usage_instructions_de TEXT,
ADD COLUMN IF NOT EXISTS usage_instructions_he TEXT,
ADD COLUMN IF NOT EXISTS side_effects TEXT[],
ADD COLUMN IF NOT EXISTS age_restriction INTEGER DEFAULT 0,
ADD COLUMN IF NOT EXISTS max_daily_dose TEXT,
ADD COLUMN IF NOT EXISTS image_url TEXT;

-- =====================================================
-- 7. CREATE INDEXES FOR PERFORMANCE
-- =====================================================
CREATE INDEX IF NOT EXISTS idx_customers_email ON public.customers(email);
CREATE INDEX IF NOT EXISTS idx_conversations_customer_id ON public.conversations(customer_id);
CREATE INDEX IF NOT EXISTS idx_conversations_session_id ON public.conversations(session_id);
CREATE INDEX IF NOT EXISTS idx_messages_conversation_id ON public.messages(conversation_id);
CREATE INDEX IF NOT EXISTS idx_symptom_medications_symptom_id ON public.symptom_medications(symptom_id);
CREATE INDEX IF NOT EXISTS idx_symptom_medications_medication_id ON public.symptom_medications(medication_id);
CREATE INDEX IF NOT EXISTS idx_medications_symptom_keywords ON public.medications USING GIN(symptom_keywords);

-- =====================================================
-- 8. ROW LEVEL SECURITY (RLS) POLICIES
-- =====================================================

-- Enable RLS on all tables
ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.symptoms ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.symptom_medications ENABLE ROW LEVEL SECURITY;

-- Customers: Users can only access their own data
CREATE POLICY "Users can view own customer data" ON public.customers
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own customer data" ON public.customers
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own customer data" ON public.customers
    FOR INSERT WITH CHECK (auth.uid() = id);

-- Conversations: Users can only access their own conversations
CREATE POLICY "Users can view own conversations" ON public.conversations
    FOR SELECT USING (customer_id = auth.uid());

CREATE POLICY "Users can create own conversations" ON public.conversations
    FOR INSERT WITH CHECK (customer_id = auth.uid());

CREATE POLICY "Users can update own conversations" ON public.conversations
    FOR UPDATE USING (customer_id = auth.uid());

-- Messages: Users can only access messages from their conversations
CREATE POLICY "Users can view own messages" ON public.messages
    FOR SELECT USING (
        conversation_id IN (
            SELECT id FROM public.conversations WHERE customer_id = auth.uid()
        )
    );

CREATE POLICY "Users can create messages in own conversations" ON public.messages
    FOR INSERT WITH CHECK (
        conversation_id IN (
            SELECT id FROM public.conversations WHERE customer_id = auth.uid()
        )
    );

-- Symptoms and symptom_medications: Everyone can read (public data)
CREATE POLICY "Anyone can view symptoms" ON public.symptoms
    FOR SELECT USING (true);

CREATE POLICY "Anyone can view symptom_medications" ON public.symptom_medications
    FOR SELECT USING (true);

-- Service role bypass for API routes
CREATE POLICY "Service role can manage all customers" ON public.customers
    FOR ALL USING (auth.jwt()->>'role' = 'service_role');

CREATE POLICY "Service role can manage all conversations" ON public.conversations
    FOR ALL USING (auth.jwt()->>'role' = 'service_role');

CREATE POLICY "Service role can manage all messages" ON public.messages
    FOR ALL USING (auth.jwt()->>'role' = 'service_role');

-- Admin policies: Admins can view all data
CREATE POLICY "Admins can view all customers" ON public.customers
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true
        )
    );

CREATE POLICY "Admins can view all conversations" ON public.conversations
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true
        )
    );

CREATE POLICY "Admins can view all messages" ON public.messages
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.customers WHERE id = auth.uid() AND is_admin = true
        )
    );

-- =====================================================
-- 9. TRIGGERS FOR UPDATED_AT
-- =====================================================
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_customers_updated_at
    BEFORE UPDATE ON public.customers
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- =====================================================
-- 10. FUNCTION TO CREATE CUSTOMER PROFILE ON SIGNUP
-- =====================================================
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.customers (id, email)
    VALUES (NEW.id, NEW.email);
    RETURN NEW;
END;
$$ language 'plpgsql' SECURITY DEFINER;

-- Trigger to create customer profile on signup
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();
