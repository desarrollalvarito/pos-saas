-- Script completo para migrar a la estructura de empresa y sucursales
-- Ejecutar en el siguiente orden:

-- 1. Primero actualizar el enum user_role
-- Paso 1: Crear una nueva columna con el enum actualizado
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS role_new TEXT;

-- Paso 2: Migrar los datos existentes
-- Mapear 'administrator' -> 'company_admin'
UPDATE public.profiles SET role_new = 'company_admin' WHERE role::text = 'administrator';
-- Mapear 'seller' -> 'employee'
UPDATE public.profiles SET role_new = 'employee' WHERE role::text = 'seller';
-- Mantener 'client' como está
UPDATE public.profiles SET role_new = 'client' WHERE role::text = 'client';

-- Paso 3: Eliminar la columna antigua y renombrar la nueva
ALTER TABLE public.profiles DROP COLUMN IF EXISTS role CASCADE;
ALTER TABLE public.profiles RENAME COLUMN role_new TO role;

-- Paso 4: Crear el nuevo enum
DROP TYPE IF EXISTS public.user_role CASCADE;
CREATE TYPE public.user_role AS ENUM ('company_admin', 'branch_manager', 'employee', 'client');

-- Paso 5: Establecer la columna role para usar el nuevo enum
ALTER TABLE public.profiles ALTER COLUMN role TYPE public.user_role USING role::public.user_role;

-- 2. Crear tabla de empresas
CREATE TABLE IF NOT EXISTS public.companies (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slogan TEXT,
    logo_url TEXT,
    description TEXT,
    address TEXT,
    phone VARCHAR(50),
    email VARCHAR(255),
    website TEXT,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 3. Crear tabla de sucursales
CREATE TABLE IF NOT EXISTS public.branches (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    company_id UUID NOT NULL REFERENCES public.companies(id) ON DELETE CASCADE,
    name VARCHAR(255) NOT NULL,
    address TEXT,
    phone VARCHAR(50),
    email VARCHAR(255),
    manager_id UUID,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- 4. Actualizar tabla profiles con nuevos campos
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS company_id UUID REFERENCES public.companies(id) ON DELETE CASCADE;
ALTER TABLE public.profiles ADD COLUMN IF NOT EXISTS branch_id UUID REFERENCES public.branches(id) ON DELETE SET NULL;

-- 5. Crear índices
CREATE INDEX IF NOT EXISTS idx_companies_name ON public.companies(name);
CREATE INDEX IF NOT EXISTS idx_branches_company_id ON public.branches(company_id);
CREATE INDEX IF NOT EXISTS idx_branches_manager_id ON public.branches(manager_id);
CREATE INDEX IF NOT EXISTS idx_profiles_company_id ON public.profiles(company_id);
CREATE INDEX IF NOT EXISTS idx_profiles_branch_id ON public.profiles(branch_id);

-- 6. Políticas RLS para companies
ALTER TABLE public.companies ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Company admins can view their company" ON public.companies;
CREATE POLICY "Company admins can view their company" ON public.companies
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.company_id = companies.id
            AND profiles.role = 'company_admin'
        )
    );

DROP POLICY IF EXISTS "Company admins can update their company" ON public.companies;
CREATE POLICY "Company admins can update their company" ON public.companies
    FOR UPDATE USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.company_id = companies.id
            AND profiles.role = 'company_admin'
        )
    );

-- 7. Políticas RLS para branches
ALTER TABLE public.branches ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Company users can view branches of their company" ON public.branches;
CREATE POLICY "Company users can view branches of their company" ON public.branches
    FOR SELECT USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.company_id = branches.company_id
        )
    );

DROP POLICY IF EXISTS "Company admins can manage branches" ON public.branches;
CREATE POLICY "Company admins can manage branches" ON public.branches
    FOR ALL USING (
        EXISTS (
            SELECT 1 FROM public.profiles
            WHERE profiles.id = auth.uid()
            AND profiles.company_id = branches.company_id
            AND profiles.role = 'company_admin'
        )
    );

-- 8. Actualizar políticas RLS para profiles
-- Funciones helper para evitar recursión al consultar la misma tabla en políticas.
CREATE OR REPLACE FUNCTION public.current_user_profile()
RETURNS public.profiles
LANGUAGE SQL STABLE SECURITY DEFINER AS $$
  SELECT * FROM public.profiles WHERE id = auth.uid()::uuid;
$$;

CREATE OR REPLACE FUNCTION public.is_current_user_company_admin()
RETURNS BOOLEAN
LANGUAGE SQL STABLE SECURITY DEFINER AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.profiles
    WHERE id = auth.uid()::uuid
      AND role = 'company_admin'
  );
$$;

CREATE OR REPLACE FUNCTION public.current_user_company_id()
RETURNS UUID
LANGUAGE SQL STABLE SECURITY DEFINER AS $$
  SELECT company_id FROM public.profiles WHERE id = auth.uid()::uuid;
$$;

DROP POLICY IF EXISTS "Users can view own profile" ON public.profiles;
CREATE POLICY "Users can view own profile" ON public.profiles
    FOR SELECT USING (auth.uid() = id);

DROP POLICY IF EXISTS "Company admins can view company profiles" ON public.profiles;
CREATE POLICY "Company admins can view company profiles" ON public.profiles
    FOR SELECT USING (
        (auth.uid() = id)
        OR (
          public.is_current_user_company_admin()
          AND company_id = public.current_user_company_id()
        )
    );

DROP POLICY IF EXISTS "Users can update own profile" ON public.profiles;
CREATE POLICY "Users can update own profile" ON public.profiles
    FOR UPDATE USING (auth.uid() = id);

DROP POLICY IF EXISTS "Company admins can manage company users" ON public.profiles;
CREATE POLICY "Company admins can manage company users" ON public.profiles
    FOR ALL USING (
      (auth.uid() = id)
      OR (
        public.is_current_user_company_admin()
        AND company_id = public.current_user_company_id()
      )
    );

-- 9. Función para actualizar updated_at
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = TIMEZONE('utc'::text, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- 10. Triggers para actualizar updated_at
DROP TRIGGER IF EXISTS handle_companies_updated_at ON public.companies;
CREATE TRIGGER handle_companies_updated_at
    BEFORE UPDATE ON public.companies
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();

DROP TRIGGER IF EXISTS handle_branches_updated_at ON public.branches;
CREATE TRIGGER handle_branches_updated_at
    BEFORE UPDATE ON public.branches
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();