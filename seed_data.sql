-- Seed de datos de prueba para pos-saas

-- 1) Company + branches
INSERT INTO public.companies (id, name, slogan, logo_url, description, address, phone, email, website, tax_id, created_by, updated_by)
VALUES
  ('11111111-1111-1111-1111-111111111111', 'Spa Example S.A.', 'Relax y Belleza', '/assets/logo-spa.png', 'Cadena de salones y spa', 'Av Spa 100', '+5802121234567', 'contacto@spaexample.com', 'https://spaexample.com', 'J-12345678-0', NULL, NULL)
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.branches (id, company_id, name, address, phone, email, logo_url, manager_id, created_by, updated_by)
VALUES
  ('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'Spa Central', 'Calle Central 123', '+5802129876543', 'central@spaexample.com', '/assets/branch-central.png', NULL, NULL, NULL),
  ('33333333-3333-3333-3333-333333333333', '11111111-1111-1111-1111-111111111111', 'Spa Norte', 'Av Norte 200', '+5802129876544', 'norte@spaexample.com', '/assets/branch-norte.png', NULL, NULL, NULL)
ON CONFLICT (id) DO NOTHING;

-- 2) Perfiles (admin y employee)
INSERT INTO public.profiles (id, first_name, last_name, phone, email, company_id, user_role, subscription_tier, tax_id, created_by, updated_by)
VALUES
  ('44444444-4444-4444-4444-444444444444', 'Admin', 'Principal', '+5804120000001', 'admin@spaexample.com', '11111111-1111-1111-1111-111111111111', 'admin', 'enterprise', 'J-11111111-1', NULL, NULL),
  ('55555555-5555-5555-5555-555555555555', 'Empleado', 'Uno', '+5804120000002', 'empleado1@spaexample.com', '11111111-1111-1111-1111-111111111111', 'employee', 'free', 'V-22222222-2', NULL, NULL),
  ('66666666-6666-6666-6666-666666666666', 'Empleado', 'Dos', '+5804120000003', 'empleado2@spaexample.com', '11111111-1111-1111-1111-111111111111', 'employee', 'free', 'V-33333333-3', NULL, NULL)
ON CONFLICT (id) DO NOTHING;

-- 3) Cliente (sin/ con auth)
INSERT INTO public.clients (id, first_name, last_name, phone, email, business_name, tax_id, company_id, auth_user_id, created_by, updated_by)
VALUES
  ('77777777-7777-7777-7777-777777777777', 'Cliente', 'SinCuenta', '+5804121234567', 'client1@example.com', 'Cliente NoLogin', 'J-44444444-4', '11111111-1111-1111-1111-111111111111', NULL, '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444444'),
  ('88888888-8888-8888-8888-888888888888', 'Cliente', 'ConCuenta', '+5804127654321', 'client2@example.com', 'Cliente Login', 'V-55555555-5', '11111111-1111-1111-1111-111111111111', '99999999-9999-9999-9999-999999999999', '44444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444444')
ON CONFLICT (id) DO NOTHING;

-- 4) Asignación de empleados a sucursales (admin solo para modificar)
INSERT INTO public.employee_branches (id, profile_id, branch_id, is_active, assigned_at, assigned_by)
VALUES
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', '55555555-5555-5555-5555-555555555555', '22222222-2222-2222-2222-222222222222', true, now(), '44444444-4444-4444-4444-444444444444'),
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbbb', '66666666-6666-6666-6666-666666666666', '33333333-3333-3333-3333-333333333333', true, now(), '44444444-4444-4444-4444-444444444444')
ON CONFLICT (id) DO NOTHING;

-- 5) Tax rates
INSERT INTO public.tax_rates (id, name, rate, description, created_by)
VALUES
  ('dddddddd-dddd-dddd-dddd-dddddddddddd', 'IVA', 0.16, 'Impuesto al valor agregado 16%', '44444444-4444-4444-4444-444444444444'),
  ('eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', 'Impuesto local', 0.08, 'Impuesto municipal', '44444444-4444-4444-4444-444444444444')
ON CONFLICT (id) DO NOTHING;

-- 6) Productos en sucursal
INSERT INTO public.products (id, company_id, branch_id, profile_id, name, brand, description, stock_quantity, price, tax_rate_id, image_url, created_by)
VALUES
  ('cccccccc-cccc-cccc-cccc-cccccccccccc', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', '55555555-5555-5555-5555-555555555555', 'Cera Mate', 'MarcaA', 'Cera profesional mate', 20, 15.00, 'dddddddd-dddd-dddd-dddd-dddddddddddd', '/assets/products/cera-mate.png', '55555555-5555-5555-5555-555555555555'),
  ('dddddddd-dddd-dddd-dddd-dddddddddddd', '11111111-1111-1111-1111-111111111111', '33333333-3333-3333-3333-333333333333', '66666666-6666-6666-6666-666666666666', 'Mascarilla Facial', 'MarcaB', 'Mascarilla hidratante', 30, 20.00, 'dddddddd-dddd-dddd-dddd-dddddddddddd', '/assets/products/mascarilla-facial.png', '66666666-6666-6666-6666-666666666666')
ON CONFLICT (id) DO NOTHING;

-- 7) Servicios
INSERT INTO public.services (id, company_id, profile_id, name, description, price, duration_minutes, is_global, tax_rate_id, image_url, created_by)
VALUES
  ('ffffffff-ffff-ffff-ffff-ffffffffffff', '11111111-1111-1111-1111-111111111111', '55555555-5555-5555-5555-555555555555', 'Corte de Cabello', 'Corte de cabello profesional', 25.00, 45, false, 'dddddddd-dddd-dddd-dddd-dddddddddddd', '/assets/services/corte-cabello.png', '55555555-5555-5555-5555-555555555555'),
  ('11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111111', '66666666-6666-6666-6666-666666666666', 'Masaje Relajante', 'Masaje de 60 minutos', 40.00, 60, true, 'eeeeeeee-eeee-eeee-eeee-eeeeeeeeeeee', '/assets/services/masaje-relajante.png', '66666666-6666-6666-6666-666666666666')
ON CONFLICT (id) DO NOTHING;

-- 8) Service branch
INSERT INTO public.service_branches (id, service_id, branch_id)
VALUES
  ('99999999-9999-9999-9999-999999999999', 'ffffffff-ffff-ffff-ffff-ffffffffffff', '22222222-2222-2222-2222-222222222222')
ON CONFLICT (id) DO NOTHING;

-- 9) Booking
INSERT INTO public.bookings (id, company_id, branch_id, service_id, client_id, created_by, start_time, status, notes)
VALUES
  ('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaab', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', 'ffffffff-ffff-ffff-ffff-ffffffffffff', '77777777-7777-7777-7777-777777777777', '55555555-5555-5555-5555-555555555555', now() + interval '1 day', 'pending', 'Reserva inicial cliente sin cuenta');

-- 10) Product order
INSERT INTO public.product_orders (id, company_id, branch_id, product_id, client_id, created_by, quantity, unit_price, tax_rate_id, status)
VALUES
  ('bbbbbbbb-bbbb-bbbb-bbbb-bbbbbbbbbbb1', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', 'cccccccc-cccc-cccc-cccc-cccccccccccc', '77777777-7777-7777-7777-777777777777', '55555555-5555-5555-5555-555555555555', 2, 15.00, 'dddddddd-dddd-dddd-dddd-dddddddddddd', 'pending');

-- 11) Venta + detalle
INSERT INTO public.sales (id, company_id, branch_id, client_id, created_by, payment_method, subtotal, tax_amount, total_amount, description, receipt_year, receipt_number, receipt_code)
VALUES
  ('cccccccc-cccc-cccc-cccc-cccccccc0001', '11111111-1111-1111-1111-111111111111', '22222222-2222-2222-2222-222222222222', '77777777-7777-7777-7777-777777777777', '55555555-5555-5555-5555-555555555555', 'cash', 50.00, 8.00, 58.00, 'Venta inicial', EXTRACT(YEAR FROM now())::int, 1, '2026-000001');

INSERT INTO public.sales_products (sale_id, product_id, quantity, unit_price, tax_rate_id)
VALUES
  ('cccccccc-cccc-cccc-cccc-cccccccc0001', 'cccccccc-cccc-cccc-cccc-cccccccccccc', 2, 15.00, 'dddddddd-dddd-dddd-dddd-dddddddddddd');

INSERT INTO public.sales_services (sale_id, service_id, quantity, unit_price, tax_rate_id)
VALUES
  ('cccccccc-cccc-cccc-cccc-cccccccc0001', 'ffffffff-ffff-ffff-ffff-ffffffffffff', 1, 25.00, 'dddddddd-dddd-dddd-dddd-dddddddddddd');