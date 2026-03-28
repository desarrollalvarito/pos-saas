-- Crear tabla de ventas
CREATE TABLE IF NOT EXISTS public.sales (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    profile_id UUID NOT NULL REFERENCES public.profiles(id) ON DELETE CASCADE,
    booking_id UUID REFERENCES public.bookings(id) ON DELETE SET NULL,
    payment_method TEXT NOT NULL CHECK (payment_method IN ('cash', 'card', 'transfer')),
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    items JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc'::text, NOW()) NOT NULL
);

-- Crear índices para mejor rendimiento
CREATE INDEX IF NOT EXISTS idx_sales_profile_id ON public.sales(profile_id);
CREATE INDEX IF NOT EXISTS idx_sales_booking_id ON public.sales(booking_id);
CREATE INDEX IF NOT EXISTS idx_sales_created_at ON public.sales(created_at);

-- Políticas RLS para la tabla sales
ALTER TABLE public.sales ENABLE ROW LEVEL SECURITY;

-- Política para que los usuarios solo vean sus propias ventas
CREATE POLICY "Users can view own sales" ON public.sales
    FOR SELECT USING (auth.uid() = profile_id);

-- Política para que los usuarios puedan insertar sus propias ventas
CREATE POLICY "Users can insert own sales" ON public.sales
    FOR INSERT WITH CHECK (auth.uid() = profile_id);

-- Política para que los usuarios puedan actualizar sus propias ventas
CREATE POLICY "Users can update own sales" ON public.sales
    FOR UPDATE USING (auth.uid() = profile_id);

-- Función para actualizar updated_at automáticamente
CREATE OR REPLACE FUNCTION public.handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = TIMEZONE('utc'::text, NOW());
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger para actualizar updated_at en sales
CREATE TRIGGER handle_sales_updated_at
    BEFORE UPDATE ON public.sales
    FOR EACH ROW EXECUTE FUNCTION public.handle_updated_at();