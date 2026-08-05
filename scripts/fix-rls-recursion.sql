-- =====================================================
-- FIX RLS INFINITE RECURSION
-- Run this in Supabase SQL Editor
-- =====================================================

-- 1. Drop ALL existing policies on affected tables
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

-- 2. Create a secure function to check admin status (avoids recursion)
CREATE OR REPLACE FUNCTION public.is_admin()
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (
        SELECT 1 FROM public.customers
        WHERE id = auth.uid() AND is_admin = true
    );
END;
$$ LANGUAGE plpgsql SECURITY DEFINER STABLE;

-- 3. Create simple, non-recursive policies for CUSTOMERS
-- Users can see and update their own data
CREATE POLICY "customers_select_own" ON public.customers
    FOR SELECT USING (auth.uid() = id);

CREATE POLICY "customers_update_own" ON public.customers
    FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "customers_insert_own" ON public.customers
    FOR INSERT WITH CHECK (auth.uid() = id);

-- 4. Create policies for CONVERSATIONS
CREATE POLICY "conversations_select_own" ON public.conversations
    FOR SELECT USING (customer_id = auth.uid());

CREATE POLICY "conversations_insert_own" ON public.conversations
    FOR INSERT WITH CHECK (customer_id = auth.uid());

CREATE POLICY "conversations_update_own" ON public.conversations
    FOR UPDATE USING (customer_id = auth.uid());

CREATE POLICY "conversations_delete_own" ON public.conversations
    FOR DELETE USING (customer_id = auth.uid());

-- 5. Create policies for MESSAGES
CREATE POLICY "messages_select_own" ON public.messages
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.conversations
            WHERE conversations.id = messages.conversation_id
            AND conversations.customer_id = auth.uid()
        )
    );

CREATE POLICY "messages_insert_own" ON public.messages
    FOR INSERT WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.conversations
            WHERE conversations.id = messages.conversation_id
            AND conversations.customer_id = auth.uid()
        )
    );

-- 6. Verify the setup
SELECT 'Policies created successfully!' as status;

-- 7. Check if your user has a customer record
SELECT
    au.id as user_id,
    au.email,
    c.id as customer_id,
    CASE WHEN c.id IS NOT NULL THEN 'OK' ELSE 'MISSING!' END as status
FROM auth.users au
LEFT JOIN public.customers c ON au.id = c.id
WHERE au.id = auth.uid();
