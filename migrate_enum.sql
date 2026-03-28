-- Script para actualizar el enum user_role y migrar datos existentes
-- Este script debe ejecutarse ANTES del company_branches_schema.sql

-- Primero, actualizar el enum user_role para incluir los nuevos roles
-- Nota: En PostgreSQL, los enums son difíciles de modificar, así que vamos a recrear la columna

-- Paso 1: Crear una nueva columna con el enum actualizado
ALTER TABLE public.profiles ADD COLUMN role_new user_role;

-- Paso 2: Migrar los datos existentes
-- Mapear 'administrator' -> 'company_admin'
UPDATE public.profiles SET role_new = 'company_admin' WHERE role = 'administrator';
-- Mapear 'seller' -> 'employee'
UPDATE public.profiles SET role_new = 'employee' WHERE role = 'seller';
-- Mantener 'client' como está
UPDATE public.profiles SET role_new = 'client' WHERE role = 'client';

-- Paso 3: Eliminar la columna antigua y renombrar la nueva
ALTER TABLE public.profiles DROP COLUMN role;
ALTER TABLE public.profiles RENAME COLUMN role_new TO role;

-- Paso 4: Actualizar el enum para incluir todos los roles
-- Nota: Esto requiere recrear el enum completamente
-- Primero, eliminar el enum existente
DROP TYPE IF EXISTS public.user_role;

-- Crear el nuevo enum con todos los roles
CREATE TYPE public.user_role AS ENUM ('company_admin', 'branch_manager', 'employee', 'client');

-- Paso 5: Establecer la columna role para usar el nuevo enum
ALTER TABLE public.profiles ALTER COLUMN role TYPE public.user_role USING role::text::public.user_role;

-- Paso 6: Añadir la constraint de check
ALTER TABLE public.profiles DROP CONSTRAINT IF EXISTS profiles_role_check;
ALTER TABLE public.profiles ADD CONSTRAINT profiles_role_check CHECK (role IN ('company_admin', 'branch_manager', 'employee', 'client'));