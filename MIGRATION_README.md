# Migración a Estructura de Empresa y Sucursales

## 🚨 Importante: Error del Enum

Si encuentras el error `ERROR: 22P02: invalid input value for enum user_role: "company_admin"`, significa que el enum no se ha actualizado correctamente. Usa el script `complete_migration.sql` que incluye la migración del enum.

## 📋 Scripts a Ejecutar (en orden)

### 1. Migración Completa (incluye enum)
Ejecuta `complete_migration.sql` en Supabase SQL Editor

### 2. Actualizar Tablas Existentes
Ejecuta `update_existing_tables.sql` en Supabase SQL Editor

## 🏢 Crear Primera Empresa

Después de ejecutar los scripts, crea tu primera empresa:

```sql
-- Crear empresa
INSERT INTO companies (name, slogan, description, address, phone, email, website)
VALUES (
    'Mi Barbería POS',
    'Estilo y Tradición',
    'Sistema completo de gestión para barberías',
    'Dirección de la empresa',
    '+1234567890',
    'contacto@empresa.com',
    'https://empresa.com'
);

-- Crear sucursal principal
INSERT INTO branches (company_id, name, address, phone, email)
VALUES (
    (SELECT id FROM companies WHERE name = 'Mi Barbería POS' LIMIT 1),
    'Sucursal Principal',
    'Dirección de la sucursal',
    '+1234567891',
    'sucursal@empresa.com'
);
```

## 👤 Configurar Usuario Company Admin

Actualiza un usuario existente para que sea company admin:

```sql
-- Reemplaza 'user-id-aqui' con el ID real del usuario
UPDATE profiles
SET
  role = 'company_admin',
  company_id = (SELECT id FROM companies WHERE name = 'Mi Barbería POS' LIMIT 1)
WHERE id = 'user-id-aqui';
```

## 🔄 Migrar Datos Existentes

Si tienes datos existentes, necesitarás asignarlos a una sucursal:

```sql
-- Asignar todos los servicios existentes a la sucursal principal
UPDATE services
SET branch_id = (SELECT id FROM branches WHERE name = 'Sucursal Principal' LIMIT 1)
WHERE branch_id IS NULL;

-- Asignar todos los productos existentes a la sucursal principal
UPDATE products
SET branch_id = (SELECT id FROM branches WHERE name = 'Sucursal Principal' LIMIT 1)
WHERE branch_id IS NULL;

-- Asignar usuarios existentes a la empresa y sucursal
UPDATE profiles
SET
  company_id = (SELECT id FROM companies WHERE name = 'Mi Barbería POS' LIMIT 1),
  branch_id = (SELECT id FROM branches WHERE name = 'Sucursal Principal' LIMIT 1)
WHERE company_id IS NULL;
```

## ✅ Verificación

Después de la migración, verifica que:

1. ✅ El enum `user_role` incluye: `company_admin`, `branch_manager`, `employee`, `client`
2. ✅ Las tablas `companies` y `branches` existen
3. ✅ Los campos `company_id` y `branch_id` existen en `profiles`
4. ✅ Todas las tablas tienen `branch_id`
5. ✅ Las políticas RLS están activas

## 🎯 Nuevas Funcionalidades

### Para Company Admin:
- ✅ Gestionar información de empresa
- ✅ Crear y gestionar sucursales
- ✅ Crear usuarios empleados
- ✅ Acceso completo a todas las sucursales

### Para Todos los Usuarios:
- ✅ Página "Mi Perfil" para gestionar información personal
- ✅ Cambiar contraseña
- ✅ Ver información de empresa y sucursal asignada

### Landing Page Dinámica:
- ✅ Muestra nombre y slogan de empresa
- ✅ Carga servicios y productos de sucursales activas
- ✅ Formulario de reserva incluye selección de sucursal