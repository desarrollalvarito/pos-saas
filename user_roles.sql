CREATE TYPE public.user_role AS ENUM ('administrator', 'seller', 'client');

ALTER TABLE public.profiles
ADD COLUMN role user_role NOT NULL DEFAULT 'client';