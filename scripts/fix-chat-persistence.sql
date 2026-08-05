-- =====================================================
-- FIX CHAT PERSISTENCE
-- Run this in Supabase SQL Editor
-- =====================================================

-- 1. Create missing customer records for existing auth users
INSERT INTO public.customers (id, email)
SELECT au.id, au.email
FROM auth.users au
LEFT JOIN public.customers c ON au.id = c.id
WHERE c.id IS NULL
ON CONFLICT (id) DO NOTHING;

-- 2. Ensure the handle_new_user function exists
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER AS $$
BEGIN
    INSERT INTO public.customers (id, email)
    VALUES (NEW.id, NEW.email)
    ON CONFLICT (id) DO NOTHING;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- 3. Recreate the trigger
DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;
CREATE TRIGGER on_auth_user_created
    AFTER INSERT ON auth.users
    FOR EACH ROW EXECUTE FUNCTION public.handle_new_user();

-- 4. Ensure RLS is enabled
ALTER TABLE public.customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;

-- 5. Drop existing policies (to recreate them cleanly)
DROP POLICY IF EXISTS "Users can view own customer data" ON public.customers;
DROP POLICY IF EXISTS "Users can update own customer data" ON public.customers;
DROP POLICY IF EXISTS "Users can insert own customer data" ON public.customers;
DROP POLICY IF EXISTS "Users can view own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Users can create own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Users can update own conversations" ON public.conversations;
DROP POLICY IF EXISTS "Users can view own messages" ON public.messages;
DROP POLICY IF EXISTS "Users can create messages in own conversations" ON public.messages;

-- 6. Create RLS policies for customers
CREATE POLICY "Users can view own customer data" ON public.customers
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "Users can update own customer data" ON public.customers
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can insert own customer data" ON public.customers
    FOR INSERT WITH CHECK (auth.uid() = id);

-- 7. Create RLS policies for conversations
CREATE POLICY "Users can view own conversations" ON public.conversations
    FOR SELECT USING (customer_id = auth.uid());

CREATE POLICY "Users can create own conversations" ON public.conversations
    FOR INSERT WITH CHECK (customer_id = auth.uid());

CREATE POLICY "Users can update own conversations" ON public.conversations
    FOR UPDATE USING (customer_id = auth.uid());

-- 8. Create RLS policies for messages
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

-- 9. Verify setup - this should return your user
SELECT
    au.id as auth_user_id,
    au.email as auth_email,
    c.id as customer_id,
    c.email as customer_email
FROM auth.users au
LEFT JOIN public.customers c ON au.id = c.id
ORDER BY au.created_at DESC
LIMIT 5;
