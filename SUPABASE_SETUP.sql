-- =============================================================
-- Avinash Pro Med-Care ERP - Supabase Setup
-- Paste this entire script into Supabase SQL Editor and click "Run"
-- URL: https://xnbzwybxlxfuezbrgxbx.supabase.co
-- =============================================================

-- 1. INVENTORY TABLE (Entry Medicine)
CREATE TABLE IF NOT EXISTS public.inventory (
    id BIGSERIAL PRIMARY KEY,
    sn INTEGER,
    name TEXT NOT NULL,
    stock_a TEXT DEFAULT '0',
    stock_s TEXT DEFAULT '3',
    exp TEXT,
    pack NUMERIC DEFAULT 1,
    mrp NUMERIC DEFAULT 0,
    qty NUMERIC DEFAULT 1,
    unit TEXT DEFAULT 'Tab',
    prate NUMERIC DEFAULT 0,
    margin NUMERIC DEFAULT 0,
    gst NUMERIC DEFAULT 0,
    dis NUMERIC DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 2. RECEIPTS TABLE (Bill Generate)
CREATE TABLE IF NOT EXISTS public.receipts (
    id BIGSERIAL PRIMARY KEY,
    receipt_no TEXT UNIQUE NOT NULL,
    date DATE NOT NULL,
    p_name TEXT,
    p_mob TEXT,
    p_add TEXT,
    items JSONB NOT NULL DEFAULT '[]'::jsonb,
    net_amount NUMERIC DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. DUES TABLE (Due Detail with payment history)
CREATE TABLE IF NOT EXISTS public.dues (
    id BIGSERIAL PRIMARY KEY,
    date DATE NOT NULL,
    receipt_no TEXT,
    p_name TEXT,
    p_mob TEXT,
    p_add TEXT,
    due_amount NUMERIC NOT NULL DEFAULT 0,
    paid_amount NUMERIC DEFAULT 0,
    payment_history JSONB DEFAULT '[]'::jsonb,
    status TEXT DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. NOTES TABLE (Note Medicine)
CREATE TABLE IF NOT EXISTS public.notes (
    id BIGSERIAL PRIMARY KEY,
    sn TEXT,
    name TEXT NOT NULL,
    date TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5. RETURNS TABLE (Return Medicine log)
CREATE TABLE IF NOT EXISTS public.returns (
    id BIGSERIAL PRIMARY KEY,
    receipt_no TEXT,
    med_name TEXT,
    qty NUMERIC,
    unit TEXT,
    refund_amount NUMERIC,
    date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 6. CREDENTIALS TABLE (Admin login)
CREATE TABLE IF NOT EXISTS public.credentials (
    id BIGSERIAL PRIMARY KEY,
    username TEXT NOT NULL,
    password TEXT NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Insert default admin if no row exists
INSERT INTO public.credentials (username, password)
SELECT 'Avinash', 'Avinash'
WHERE NOT EXISTS (SELECT 1 FROM public.credentials);

-- =============================================================
-- ENABLE ROW LEVEL SECURITY & PUBLIC POLICIES (anon key access)
-- =============================================================

ALTER TABLE public.inventory   ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.receipts    ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.dues        ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notes       ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.returns     ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.credentials ENABLE ROW LEVEL SECURITY;

-- INVENTORY policies
DROP POLICY IF EXISTS "anon all inventory" ON public.inventory;
CREATE POLICY "anon all inventory" ON public.inventory
    FOR ALL USING (true) WITH CHECK (true);

-- RECEIPTS policies
DROP POLICY IF EXISTS "anon all receipts" ON public.receipts;
CREATE POLICY "anon all receipts" ON public.receipts
    FOR ALL USING (true) WITH CHECK (true);

-- DUES policies
DROP POLICY IF EXISTS "anon all dues" ON public.dues;
CREATE POLICY "anon all dues" ON public.dues
    FOR ALL USING (true) WITH CHECK (true);

-- NOTES policies
DROP POLICY IF EXISTS "anon all notes" ON public.notes;
CREATE POLICY "anon all notes" ON public.notes
    FOR ALL USING (true) WITH CHECK (true);

-- RETURNS policies
DROP POLICY IF EXISTS "anon all returns" ON public.returns;
CREATE POLICY "anon all returns" ON public.returns
    FOR ALL USING (true) WITH CHECK (true);

-- CREDENTIALS policies
DROP POLICY IF EXISTS "anon all credentials" ON public.credentials;
CREATE POLICY "anon all credentials" ON public.credentials
    FOR ALL USING (true) WITH CHECK (true);

-- =============================================================
-- ENABLE REALTIME for QR Connect feature
-- =============================================================
-- This is handled by Supabase's Realtime broadcast (no table needed),
-- but ensure Realtime is turned ON in Supabase dashboard:
-- Database -> Replication -> Make sure Realtime is enabled

-- =============================================================
-- DONE! Your database is ready.
-- =============================================================
SELECT 'Setup completed successfully!' AS status;
