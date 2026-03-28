-- Migration: Create clients table and update references
-- This migration creates a separate clients table for POS customers
-- and updates the foreign key references in sales and bookings tables

-- Create the clients table
CREATE TABLE IF NOT EXISTS public.clients (
  id uuid NOT NULL DEFAULT gen_random_uuid(),
  first_name text NOT NULL,
  last_name text NOT NULL,
  phone text,
  email text,
  business_name text,
  branch_id uuid,
  created_at timestamp with time zone DEFAULT now(),
  updated_at timestamp with time zone DEFAULT now(),
  CONSTRAINT clients_pkey PRIMARY KEY (id),
  CONSTRAINT clients_branch_id_fkey FOREIGN KEY (branch_id) REFERENCES public.branches(id)
);

-- Add index for better search performance
CREATE INDEX IF NOT EXISTS idx_clients_branch_id ON public.clients(branch_id);
CREATE INDEX IF NOT EXISTS idx_clients_phone ON public.clients(phone);
CREATE INDEX IF NOT EXISTS idx_clients_business_name ON public.clients(business_name);

-- Update sales table foreign key to reference clients instead of profiles
-- First, drop the existing constraint
ALTER TABLE public.sales DROP CONSTRAINT IF EXISTS sales_client_id_fkey;

-- Add the new foreign key constraint
ALTER TABLE public.sales ADD CONSTRAINT sales_client_id_fkey
  FOREIGN KEY (client_id) REFERENCES public.clients(id);

-- Update bookings table foreign key to reference clients instead of profiles
-- First, drop the existing constraint
ALTER TABLE public.bookings DROP CONSTRAINT IF EXISTS bookings_client_id_fkey;

-- Add the new foreign key constraint
ALTER TABLE public.bookings ADD CONSTRAINT bookings_client_id_fkey
  FOREIGN KEY (client_id) REFERENCES public.clients(id);

-- Optional: If you want to migrate existing client data from profiles to clients
-- Uncomment and modify the following INSERT statement if needed
-- INSERT INTO public.clients (id, first_name, last_name, phone, email, business_name, branch_id, created_at, updated_at)
-- SELECT
--   p.id,
--   split_part(p.business_name, ' ', 1) as first_name,
--   CASE WHEN array_length(string_to_array(p.business_name, ' '), 1) > 1
--        THEN array_to_string((string_to_array(p.business_name, ' '))[2:], ' ')
--        ELSE ''
--   END as last_name,
--   NULL as phone, -- You may need to add phone data from another source
--   NULL as email, -- You may need to add email data from another source
--   p.business_name,
--   p.branch_id,
--   p.created_at,
--   p.updated_at
-- FROM public.profiles p
-- WHERE p.user_role = 'client' -- Assuming there's a way to identify client profiles
-- ON CONFLICT (id) DO NOTHING;

-- Enable Row Level Security (RLS) on clients table
ALTER TABLE public.clients ENABLE ROW LEVEL SECURITY;

-- Create RLS policies for clients table
-- Policy for authenticated users to see clients from their branch
CREATE POLICY "Users can view clients from their branch" ON public.clients
  FOR SELECT USING (
    branch_id IN (
      SELECT branch_id FROM public.profiles WHERE id = auth.uid()
    )
  );

-- Policy for authenticated users to insert clients in their branch
CREATE POLICY "Users can insert clients in their branch" ON public.clients
  FOR INSERT WITH CHECK (
    branch_id IN (
      SELECT branch_id FROM public.profiles WHERE id = auth.uid()
    )
  );

-- Policy for authenticated users to update clients in their branch
CREATE POLICY "Users can update clients in their branch" ON public.clients
  FOR UPDATE USING (
    branch_id IN (
      SELECT branch_id FROM public.profiles WHERE id = auth.uid()
    )
  );

-- Policy for authenticated users to delete clients in their branch
CREATE POLICY "Users can delete clients in their branch" ON public.clients
  FOR DELETE USING (
    branch_id IN (
      SELECT branch_id FROM public.profiles WHERE id = auth.uid()
    )
  );