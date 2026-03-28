-- Script para actualizar las tablas existentes con branch_id
-- Ejecutar DESPUÉS del complete_migration.sql

-- Actualizar tablas existentes para incluir branch_id, client_id y campos faltantes
ALTER TABLE public.services ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.services ADD COLUMN IF NOT EXISTS description TEXT;
ALTER TABLE public.services ADD COLUMN IF NOT EXISTS is_spa BOOLEAN DEFAULT false;
ALTER TABLE public.services ADD COLUMN IF NOT EXISTS is_active BOOLEAN DEFAULT true;

ALTER TABLE public.products ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS brand TEXT;
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS stock_quantity INT DEFAULT 0;
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS image_url TEXT;

ALTER TABLE public.bookings ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.bookings ADD COLUMN IF NOT EXISTS client_id UUID REFERENCES public.profiles(id) ON DELETE SET NULL;
ALTER TABLE public.bookings ADD COLUMN IF NOT EXISTS status TEXT DEFAULT 'pending';

ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS client_id UUID REFERENCES public.profiles(id) ON DELETE SET NULL;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS booking_id UUID REFERENCES public.bookings(id) ON DELETE SET NULL;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS payment_method TEXT;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS total_amount NUMERIC(10,2) DEFAULT 0;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS items JSONB;

-- Crear índices para las nuevas columnas
CREATE INDEX IF NOT EXISTS idx_services_branch_id ON public.services(branch_id);
CREATE INDEX IF NOT EXISTS idx_products_branch_id ON public.products(branch_id);
CREATE INDEX IF NOT EXISTS idx_bookings_branch_id ON public.bookings(branch_id);
CREATE INDEX IF NOT EXISTS idx_sales_branch_id ON public.sales(branch_id);

-- Actualizar políticas RLS para services
ALTER TABLE public.services ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Branch users can view branch services" ON public.services;
CREATE POLICY "Branch users can view branch services" ON public.services
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = services.branch_id
        )
    );

DROP POLICY IF EXISTS "Branch managers and admins can manage services" ON public.services;
CREATE POLICY "Branch managers and admins can manage services" ON public.services
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = services.branch_id
            AND profiles.role IN ('branch_manager', 'company_admin')
        )
    );

-- Actualizar políticas RLS para products
ALTER TABLE public.products ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Branch users can view branch products" ON public.products;
CREATE POLICY "Branch users can view branch products" ON public.products
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = products.branch_id
        )
    );

DROP POLICY IF EXISTS "Branch managers and admins can manage products" ON public.products;
CREATE POLICY "Branch managers and admins can manage products" ON public.products
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = products.branch_id
            AND profiles.role IN ('branch_manager', 'company_admin')
        )
    );

-- Actualizar políticas RLS para bookings
ALTER TABLE public.bookings ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Branch users can view branch bookings" ON public.bookings;
CREATE POLICY "Branch users can view branch bookings" ON public.bookings
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = bookings.branch_id
        )
    );

DROP POLICY IF EXISTS "Clients can view their own bookings" ON public.bookings;
CREATE POLICY "Clients can view their own bookings" ON public.bookings
    FOR SELECT USING (auth.uid() = client_id);

DROP POLICY IF EXISTS "Clients can create bookings" ON public.bookings;
CREATE POLICY "Clients can create bookings" ON public.bookings
    FOR INSERT WITH CHECK (auth.uid() = client_id);

DROP POLICY IF EXISTS "Branch staff can manage bookings" ON public.bookings;
CREATE POLICY "Branch staff can manage bookings" ON public.bookings
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = bookings.branch_id
            AND profiles.role IN ('branch_manager', 'employee', 'company_admin')
        )
    );

-- Actualizar políticas RLS para sales
ALTER TABLE public.sales ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Branch users can view branch sales" ON public.sales;
CREATE POLICY "Branch users can view branch sales" ON public.sales
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
        )
    );

DROP POLICY IF EXISTS "Branch staff can create sales" ON public.sales;
CREATE POLICY "Branch staff can create sales" ON public.sales
    FOR INSERT WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
            AND profiles.role IN ('branch_manager', 'employee', 'company_admin')
        )
    );

DROP POLICY IF EXISTS "Branch managers and admins can manage sales" ON public.sales;
CREATE POLICY "Branch managers and admins can manage sales" ON public.sales
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
            AND profiles.role IN ('branch_manager', 'company_admin')
        )
    );