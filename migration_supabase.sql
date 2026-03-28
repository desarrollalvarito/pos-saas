-- migration_supabase.sql
-- Script de migración para Supabase a partir del esquema anterior.
-- Ejecútalo en SQL editor de Supabase o psql con privilegios suficientes.

-- 1) Enums
DO $$
BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'admin_role') THEN
    CREATE TYPE public.admin_role AS ENUM ('admin', 'employee', 'client');
  ELSE
    BEGIN
      -- Si el enum ya existe, añadir valores faltantes sin interrumpir si existen.
      ALTER TYPE public.admin_role ADD VALUE IF NOT EXISTS 'admin';
      ALTER TYPE public.admin_role ADD VALUE IF NOT EXISTS 'employee';
      ALTER TYPE public.admin_role ADD VALUE IF NOT EXISTS 'client';
    EXCEPTION WHEN duplicate_object THEN
      -- Ignorar
    END;
  END IF;
END$$;

-- 2) Tablas base (CREATE IF NOT EXISTS para evitar conflicto con esquema existente)
CREATE TABLE IF NOT EXISTS public.companies (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  name varchar NOT NULL,
  slogan text,
  logo_url text,
  description text,
  address text,
  phone varchar,
  email varchar,
  website text,
  tax_id text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  CONSTRAINT companies_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.branches (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  name varchar NOT NULL,
  address text,
  phone varchar,
  email varchar,
  manager_id uuid,
  logo_url text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  CONSTRAINT branches_pkey PRIMARY KEY (id),
  CONSTRAINT branches_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT branches_manager_id_fkey FOREIGN KEY (manager_id) REFERENCES public.profiles(id)
);

CREATE TABLE IF NOT EXISTS public.clients (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  first_name text NOT NULL,
  last_name text NOT NULL,
  phone text,
  email text,
  business_name text,
  tax_id text,
  company_id uuid NOT NULL,
  auth_user_id uuid,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  CONSTRAINT clients_pkey PRIMARY KEY (id),
  CONSTRAINT clients_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT clients_auth_user_id_fkey FOREIGN KEY (auth_user_id) REFERENCES auth.users(id)
);

CREATE TABLE IF NOT EXISTS public.profiles (
  id uuid NOT NULL,
  first_name text NOT NULL,
  last_name text NOT NULL,
  phone text,
  email text,
  company_id uuid NOT NULL,
  subscription_tier text DEFAULT 'free',
  tax_id text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  user_role public.admin_role NOT NULL DEFAULT 'admin',
  CONSTRAINT profiles_pkey PRIMARY KEY (id),
  CONSTRAINT profiles_id_fkey FOREIGN KEY (id) REFERENCES auth.users(id),
  CONSTRAINT profiles_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id)
);

CREATE TABLE IF NOT EXISTS public.employee_branches (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  profile_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  is_active boolean DEFAULT true,
  assigned_at timestamptz DEFAULT now(),
  assigned_by uuid,
  CONSTRAINT employee_branches_pkey PRIMARY KEY (id),
  CONSTRAINT employee_branches_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id),
  CONSTRAINT employee_branches_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id)
);

CREATE TABLE IF NOT EXISTS public.tax_rates (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  name text NOT NULL,
  rate numeric NOT NULL CHECK (rate >= 0),
  description text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  created_by uuid,
  updated_by uuid,
  CONSTRAINT tax_rates_pkey PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS public.products (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  profile_id uuid NOT NULL,
  name text NOT NULL,
  brand text,
  description text,
  stock_quantity integer DEFAULT 0,
  price numeric NOT NULL,
  tax_rate_id uuid,
  image_url text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  CONSTRAINT products_pkey PRIMARY KEY (id),
  CONSTRAINT products_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT products_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id),
  CONSTRAINT products_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id),
  CONSTRAINT products_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

CREATE TABLE IF NOT EXISTS public.services (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  profile_id uuid NOT NULL,
  name text NOT NULL,
  description text,
  price numeric NOT NULL,
  duration_minutes integer DEFAULT 30,
  is_global boolean DEFAULT false,
  tax_rate_id uuid,
  image_url text,
  is_active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  created_by uuid,
  updated_by uuid,
  CONSTRAINT services_pkey PRIMARY KEY (id),
  CONSTRAINT services_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT services_profile_id_fkey FOREIGN KEY (profile_id) REFERENCES public.profiles(id),
  CONSTRAINT services_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

CREATE TABLE IF NOT EXISTS public.service_branches (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  service_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  CONSTRAINT service_branches_pkey PRIMARY KEY (id),
  CONSTRAINT service_branches_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.services(id),
  CONSTRAINT service_branches_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id)
);

CREATE TABLE IF NOT EXISTS public.bookings (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  service_id uuid NOT NULL,
  client_id uuid NOT NULL,
  created_by uuid,
  start_time timestamptz NOT NULL,
  end_time timestamptz,
  status text DEFAULT 'pending',
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  updated_by uuid,
  CONSTRAINT bookings_pkey PRIMARY KEY (id),
  CONSTRAINT bookings_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT bookings_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id),
  CONSTRAINT bookings_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.services(id),
  CONSTRAINT bookings_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id),
  CONSTRAINT bookings_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id)
);

ALTER TABLE public.bookings DROP COLUMN IF EXISTS is_expired;

CREATE TABLE IF NOT EXISTS public.product_orders (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  product_id uuid NOT NULL,
  client_id uuid NOT NULL,
  created_by uuid,
  quantity integer NOT NULL DEFAULT 1,
  unit_price numeric NOT NULL,
  tax_rate_id uuid,
  status text DEFAULT 'pending',
  delivery_date timestamptz,
  notes text,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  deleted_at timestamptz,
  updated_by uuid,
  CONSTRAINT product_orders_pkey PRIMARY KEY (id),
  CONSTRAINT product_orders_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT product_orders_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id),
  CONSTRAINT product_orders_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id),
  CONSTRAINT product_orders_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id),
  CONSTRAINT product_orders_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id),
  CONSTRAINT product_orders_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

CREATE TABLE IF NOT EXISTS public.sales (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  company_id uuid NOT NULL,
  branch_id uuid NOT NULL,
  client_id uuid NOT NULL,
  created_by uuid NOT NULL,
  payment_method text,
  subtotal numeric DEFAULT 0,
  tax_amount numeric DEFAULT 0,
  total_amount numeric DEFAULT 0,
  description text,
  receipt_year integer NOT NULL,
  receipt_number integer NOT NULL,
  receipt_code text,
  sale_date timestamptz DEFAULT now(),
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  updated_by uuid,
  deleted_at timestamptz,
  CONSTRAINT sales_pkey PRIMARY KEY (id),
  CONSTRAINT sales_company_id_fkey FOREIGN KEY (company_id) REFERENCES public.companies(id),
  CONSTRAINT sales_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id),
  CONSTRAINT sales_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id),
  CONSTRAINT sales_created_by_fkey FOREIGN KEY (created_by) REFERENCES public.profiles(id)
);

CREATE TABLE IF NOT EXISTS public.sales_bookings (
  sale_id uuid NOT NULL,
  booking_id uuid NOT NULL,
  CONSTRAINT sales_bookings_pkey PRIMARY KEY (sale_id, booking_id),
  CONSTRAINT sales_bookings_sale_id_fkey FOREIGN KEY (sale_id) REFERENCES public.sales(id),
  CONSTRAINT sales_bookings_booking_id_fkey FOREIGN KEY (booking_id) REFERENCES public.bookings(id)
);

CREATE TABLE IF NOT EXISTS public.sales_products (
  sale_id uuid NOT NULL,
  product_id uuid NOT NULL,
  quantity integer NOT NULL DEFAULT 1,
  unit_price numeric NOT NULL,
  tax_rate_id uuid,
  CONSTRAINT sales_products_pkey PRIMARY KEY (sale_id, product_id),
  CONSTRAINT sales_products_sale_id_fkey FOREIGN KEY (sale_id) REFERENCES public.sales(id),
  CONSTRAINT sales_products_product_id_fkey FOREIGN KEY (product_id) REFERENCES public.products(id),
  CONSTRAINT sales_products_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

CREATE TABLE IF NOT EXISTS public.sales_services (
  sale_id uuid NOT NULL,
  service_id uuid NOT NULL,
  quantity integer NOT NULL DEFAULT 1,
  unit_price numeric NOT NULL,
  tax_rate_id uuid,
  CONSTRAINT sales_services_pkey PRIMARY KEY (sale_id, service_id),
  CONSTRAINT sales_services_sale_id_fkey FOREIGN KEY (sale_id) REFERENCES public.sales(id),
  CONSTRAINT sales_services_service_id_fkey FOREIGN KEY (service_id) REFERENCES public.services(id),
  CONSTRAINT sales_services_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

CREATE TABLE IF NOT EXISTS public.sales_product_orders (
  sale_id uuid NOT NULL,
  order_id uuid NOT NULL,
  quantity integer NOT NULL DEFAULT 1,
  unit_price numeric NOT NULL,
  tax_rate_id uuid,
  CONSTRAINT sales_product_orders_pkey PRIMARY KEY (sale_id, order_id),
  CONSTRAINT sales_product_orders_sale_id_fkey FOREIGN KEY (sale_id) REFERENCES public.sales(id),
  CONSTRAINT sales_product_orders_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.product_orders(id),
  CONSTRAINT sales_product_orders_tax_rate_id_fkey FOREIGN KEY (tax_rate_id) REFERENCES public.tax_rates(id)
);

-- 3) Ajustes de columna para esquema previo
ALTER TABLE public.profiles
  ALTER COLUMN user_role SET DATA TYPE public.admin_role USING user_role::public.admin_role,
  ALTER COLUMN user_role SET DEFAULT 'admin';

ALTER TABLE public.bookings
  DROP COLUMN IF EXISTS is_expired;

-- 4) Secuencia y trigger de numeración por año
CREATE SEQUENCE IF NOT EXISTS public.sales_receipt_number_seq MINVALUE 1 START 1 CACHE 1;

CREATE OR REPLACE FUNCTION public.sales_receipt_number_fn()
RETURNS trigger AS $$
BEGIN
  IF NEW.receipt_year IS NULL THEN
    NEW.receipt_year := EXTRACT(YEAR FROM now())::integer;
  END IF;

  IF NEW.receipt_number IS NULL THEN
    IF NOT EXISTS (SELECT 1 FROM pg_class WHERE relname = 'sales_receipt_number_seq') THEN
      CREATE SEQUENCE public.sales_receipt_number_seq;
    END IF;

    NEW.receipt_number := nextval('public.sales_receipt_number_seq');
  END IF;

  NEW.receipt_code := to_char(NEW.receipt_year, 'FM0000') || '-' || lpad(NEW.receipt_number::text, 6, '0');
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS sales_receipt_number_trigger ON public.sales;
CREATE TRIGGER sales_receipt_number_trigger
BEFORE INSERT ON public.sales
FOR EACH ROW
EXECUTE FUNCTION public.sales_receipt_number_fn();

-- 5) Función para reset anual - opcional ejecutar manualmente al año nuevo
CREATE OR REPLACE FUNCTION public.reset_sales_receipt_number_seq_to_year(curr_year integer)
RETURNS void AS $$
BEGIN
  PERFORM setval('public.sales_receipt_number_seq', 0, false);
  UPDATE public.sales
  SET receipt_year = curr_year
  WHERE receipt_year < curr_year;
END;
$$ LANGUAGE plpgsql;

-- 6) Semillas opcionales (descomentar para ejecutar)
-- INSERT INTO public.tax_rates (name, rate, description, created_by) VALUES ('IVA', 0.16, 'Impuesto al valor agregado 16%', NULL);
-- ... (luego de ejecutar, usar seed_data.sql creado previamente)
