-- Script de datos de ejemplo para probar la migración
-- Ejecutar DESPUÉS de complete_migration.sql y update_existing_tables.sql

-- Insertar empresa de ejemplo
INSERT INTO companies (name, slogan, logo_url, description, address, phone, email, website)
VALUES (
    'BarberShop Pro',
    'Estilo que Marca la Diferencia',
    'https://example.com/logo.png',
    'La barbería más moderna con tecnología de punta para gestionar tu negocio.',
    'Av. Principal 123, Ciudad',
    '+1-555-0123',
    'info@barbershoppro.com',
    'https://barbershoppro.com'
);

-- Insertar sucursales de ejemplo
INSERT INTO branches (company_id, name, address, phone, email) VALUES
(
    (SELECT id FROM companies WHERE name = 'BarberShop Pro'),
    'Sucursal Centro',
    'Centro Histórico, Calle 5 #123',
    '+1-555-0124',
    'centro@barbershoppro.com'
),
(
    (SELECT id FROM companies WHERE name = 'BarberShop Pro'),
    'Sucursal Norte',
    'Zona Norte, Av. Norte #456',
    '+1-555-0125',
    'norte@barbershoppro.com'
);

-- Insertar servicios de ejemplo para cada sucursal
INSERT INTO services (branch_id, name, description, price, duration_minutes, is_active, is_spa) VALUES
-- Servicios para Sucursal Centro
(
    (SELECT id FROM branches WHERE name = 'Sucursal Centro'),
    'Corte de Cabello Clásico',
    'Corte tradicional con tijeras y máquina',
    25.00,
    30,
    true,
    false
),
(
    (SELECT id FROM branches WHERE name = 'Sucursal Centro'),
    'Corte + Barba',
    'Corte de cabello completo con arreglo de barba',
    40.00,
    45,
    true,
    false
),
(
    (SELECT id FROM branches WHERE name = 'Sucursal Centro'),
    'Tratamiento Capilar SPA',
    'Tratamiento relajante con masaje capilar',
    60.00,
    60,
    true,
    true
),
-- Servicios para Sucursal Norte
(
    (SELECT id FROM branches WHERE name = 'Sucursal Norte'),
    'Corte de Cabello Premium',
    'Corte premium con productos de alta calidad',
    35.00,
    35,
    true,
    false
),
(
    (SELECT id FROM branches WHERE name = 'Sucursal Norte'),
    'Corte Niño',
    'Corte especial para niños con entretenimiento',
    20.00,
    25,
    true,
    false
);

-- Insertar productos de ejemplo
INSERT INTO products (branch_id, name, brand, price, stock_quantity, image_url) VALUES
-- Productos para Sucursal Centro
(
    (SELECT id FROM branches WHERE name = 'Sucursal Centro'),
    'Gel para Cabello Fijación Fuerte',
    'BarberPro',
    15.99,
    25,
    'https://example.com/gel-fuerte.jpg'
),
(
    (SELECT id FROM branches WHERE name = 'Sucursal Centro'),
    'Crema para Barba',
    'BeardMaster',
    22.50,
    15,
    'https://example.com/crema-barba.jpg'
),
-- Productos para Sucursal Norte
(
    (SELECT id FROM branches WHERE name = 'Sucursal Norte'),
    'Shampoo Profesional',
    'HairCare Pro',
    18.99,
    30,
    'https://example.com/shampoo.jpg'
),
(
    (SELECT id FROM branches WHERE name = 'Sucursal Norte'),
    'Aceite para Barba',
    'BeardMaster',
    28.00,
    20,
    'https://example.com/aceite-barba.jpg'
);

-- Nota: Los usuarios deben ser creados a través de la interfaz de la aplicación
-- o usando las funciones de Supabase Auth. No se incluyen inserts directos aquí
-- porque requieren IDs de auth.uid() que no están disponibles en este script.