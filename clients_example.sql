-- Example data for clients table
-- Run this after applying the migration to populate test data

-- Insert some sample clients
INSERT INTO public.clients (first_name, last_name, phone, email, business_name, branch_id) VALUES
('Juan', 'Pérez', '+1234567890', 'juan.perez@email.com', 'Juan Pérez', '2ef9faab-c23e-4112-8c3f-1e34fb921239'),
('María', 'González', '+1234567891', 'maria.gonzalez@email.com', 'María González', '2ef9faab-c23e-4112-8c3f-1e34fb921239'),
('Carlos', 'Rodríguez', '+1234567892', 'carlos.rodriguez@email.com', 'Carlos Rodríguez', '2ef9faab-c23e-4112-8c3f-1e34fb921239'),
('Ana', 'Martínez', '+1234567893', 'ana.martinez@email.com', 'Ana Martínez', '2ef9faab-c23e-4112-8c3f-1e34fb921239'),
('Luis', 'Sánchez', '+1234567894', 'luis.sanchez@email.com', 'Luis Sánchez', '2ef9faab-c23e-4112-8c3f-1e34fb921239');

-- Example queries for the new clients table

-- Search clients by phone
SELECT * FROM public.clients WHERE phone LIKE '%1234567890%';

-- Search clients by name
SELECT * FROM public.clients WHERE business_name ILIKE '%juan%';

-- Get all clients for a specific branch
SELECT * FROM public.clients WHERE branch_id = '2ef9faab-c23e-4112-8c3f-1e34fb921239';

-- Get client with full name for receipts
SELECT
  id,
  first_name || ' ' || last_name as full_name,
  business_name,
  phone,
  email
FROM public.clients
WHERE id = 'your-client-id-here';