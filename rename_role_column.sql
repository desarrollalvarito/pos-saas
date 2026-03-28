-- Script para renombrar la columna 'role' a 'user_role' en la tabla profiles
-- Esto evita conflictos con la palabra reservada 'role' en Supabase

-- Primero, renombrar la columna
ALTER TABLE public.profiles
RENAME COLUMN role TO user_role;

-- Si hay índices o constraints que referencian 'role', actualizarlos si es necesario
-- (En este caso, probablemente no hay índices específicos para role)

-- Verificar que la columna se renombró correctamente
-- SELECT column_name FROM information_schema.columns WHERE table_name = 'profiles' AND table_schema = 'public';