-- Actualizar tablas existentes para incluir branch_id
ALTER TABLE public.services ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.products ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.bookings ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;
ALTER TABLE public.sales ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE CASCADE;

-- Crear índices para las nuevas columnas
CREATE INDEX IF NOT EXISTS idx_services_branch_id ON public.services(branch_id);
CREATE INDEX IF NOT EXISTS idx_products_branch_id ON public.products(branch_id);
CREATE INDEX IF NOT EXISTS idx_bookings_branch_id ON public.bookings(branch_id);
CREATE INDEX IF NOT EXISTS idx_sales_branch_id ON public.sales(branch_id);

-- Actualizar políticas RLS para services
DROP POLICY IF EXISTS "Users can view own services" ON public.services;
DROP POLICY IF EXISTS "Users can insert own services" ON public.services;
DROP POLICY IF EXISTS "Users can update own services" ON public.services;

CREATE POLICY "Branch users can view branch services" ON public.services
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = services.branch_id
        )
    );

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
DROP POLICY IF EXISTS "Users can view own products" ON public.products;
DROP POLICY IF EXISTS "Users can insert own products" ON public.products;
DROP POLICY IF EXISTS "Users can update own products" ON public.products;

CREATE POLICY "Branch users can view branch products" ON public.products
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = products.branch_id
        )
    );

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
DROP POLICY IF EXISTS "Users can view own bookings" ON public.bookings;
DROP POLICY IF EXISTS "Users can insert own bookings" ON public.bookings;
DROP POLICY IF EXISTS "Users can update own bookings" ON public.bookings;

CREATE POLICY "Branch users can view branch bookings" ON public.bookings
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = bookings.branch_id
        )
    );

CREATE POLICY "Clients can view their own bookings" ON public.bookings
    FOR SELECT USING (auth.uid() = client_id);

CREATE POLICY "Clients can create bookings" ON public.bookings
    FOR INSERT WITH CHECK (auth.uid() = client_id);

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
DROP POLICY IF EXISTS "Users can view own sales" ON public.sales;
DROP POLICY IF EXISTS "Users can insert own sales" ON public.sales;
DROP POLICY IF EXISTS "Users can update own sales" ON public.sales;

CREATE POLICY "Branch users can view branch sales" ON public.sales
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
        )
    );

CREATE POLICY "Branch staff can create sales" ON public.sales
    FOR INSERT WITH CHECK (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
            AND profiles.role IN ('branch_manager', 'employee', 'company_admin')
        )
    );

CREATE POLICY "Branch managers and admins can manage sales" ON public.sales
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.branch_id = sales.branch_id
            AND profiles.role IN ('branch_manager', 'company_admin')
        )
    );