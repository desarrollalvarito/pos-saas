# Mato Shop - POS SaaS Sistema de Punto de Venta de productos y servicios

Sistema completo de gestión de ventas con arquitectura multi-empresa y sucursales. Incluye gestión de inventario de productos y servicios, agendamiento de citas, pedidos, ventas, y panel de administración.

## ✨ Características

### 🏢 Arquitectura Multi-Empresa
- **Empresas**: Gestión centralizada de múltiples empresas
- **Sucursales**: Cada empresa puede tener múltiples sucursales
- **Roles Granulares**: Company Admin, Branch Manager, Employee, Client

### 👥 Gestión de Usuarios
- **Company Admin**: Gestiona empresa, sucursales y usuarios
- **Branch Manager**: Gestiona sucursal específica
- **Employee**: Acceso limitado a sucursal asignada para ventas y reportes
- **Client**: Solo pedidos, compras y agendamiento de citas

### 💼 Funcionalidades del Sistema
- **Inventario**: Productos y servicios por sucursal
- **Citas**: Sistema de agendamiento con calendario de los servicios
- **Ventas**: Punto de venta con carrito de compras para servicios, productos, pedidos y citas
- **Dashboard**: Métricas y reportes en tiempo real
- **Landing Page**: Dinámica según la empresa

## 🚀 Inicio Rápido

### 1. Instalación
```bash
npm install
```

### 2. Configuración de Base de Datos
Ejecuta los scripts SQL en Supabase en este orden:

```bash
# 1. Migración completa (incluye actualización del enum)
complete_migration.sql

# 2. Actualizar tablas existentes
update_existing_tables.sql

# 3. Datos de ejemplo (opcional)
sample_data.sql
```

### 3. Configurar Primera Empresa
```sql
-- Crear empresa
INSERT INTO companies (name, slogan, description, address, phone, email, website)
VALUES ('Mi Barbería', 'Estilo que Marca la Diferencia', '...', '...', '...', '...', '...');

-- Crear sucursal
INSERT INTO branches (company_id, name, address, phone, email)
VALUES ((SELECT id FROM companies LIMIT 1), 'Sucursal Principal', '...', '...', '...');

-- Asignar usuario como company admin
UPDATE profiles SET role = 'company_admin', company_id = (SELECT id FROM companies LIMIT 1)
WHERE id = 'tu-user-id';
```

### 4. Servidor de Desarrollo
```bash
npm run dev
```

## 📁 Estructura del Proyecto

```
├── app/
│   ├── components/
│   │   ├── admin/          # Componentes de administración
│   │   └── inventory/      # Componentes de inventario
│   ├── layouts/
│   │   └── dashboard.vue   # Layout del admin
│   ├── pages/
│   │   ├── index.vue       # Landing page dinámica
│   │   ├── login.vue       # Página de login
│   │   └── admin/          # Páginas de administración
│   │       ├── index.vue   # Dashboard
│   │       ├── company.vue # Gestión de empresa
│   │       ├── users.vue   # Gestión de usuarios
│   │       ├── inventory.vue # Inventario
│   │       ├── bookings.vue # Citas
│   │       ├── sales.vue   # Ventas
│   │       └── profile.vue # Perfil de usuario
│   └── types/
│       └── database.types.ts # Tipos de TypeScript
├── middleware/
│   ├── auth.ts            # Autenticación general
│   └── admin.ts           # Control de acceso admin
└── server/                # API routes
```

## 🗄️ Base de Datos

### Tablas Principales
- `companies` - Información de empresas
- `branches` - Sucursales por empresa
- `profiles` - Usuarios con roles y asignaciones
- `services` - Servicios por sucursal
- `products` - Productos por sucursal
- `bookings` - Citas agendadas
- `sales` - Transacciones de venta

### Roles de Usuario
- `company_admin` - Administrador de empresa
- `branch_manager` - Gerente de sucursal
- `employee` - Empleado de sucursal
- `client` - Cliente

## 🔧 Scripts Disponibles

```bash
# Desarrollo
npm run dev          # Servidor de desarrollo
npm run build        # Build de producción
npm run preview      # Vista previa de producción

# Base de datos
npm run db:generate  # Generar tipos de TypeScript
npm run db:push      # Push cambios a base de datos
```

## 🌐 Tecnologías

- **Framework**: Nuxt 4.4.2
- **Frontend**: Vue 3.5.30 + TypeScript
- **Styling**: Tailwind CSS
- **Database**: Supabase (PostgreSQL)
- **Auth**: Supabase Auth
- **Storage**: Supabase Storage
- **Deployment**: Node.js server

## 📚 Documentación Adicional

- [Nuxt Documentation](https://nuxt.com/docs)
- [Supabase Documentation](https://supabase.com/docs)
- [Vue 3 Guide](https://vuejs.org/guide)
- [Tailwind CSS](https://tailwindcss.com/docs)

## 🤝 Contribuir

1. Fork el proyecto
2. Crea tu rama de feature (`git checkout -b feature/AmazingFeature`)
3. Commit tus cambios (`git commit -m 'Add some AmazingFeature'`)
4. Push a la rama (`git push origin feature/AmazingFeature`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para más detalles.

# yarn
yarn build

# bun
bun run build
```

Locally preview production build:

```bash
# npm
npm run preview

# pnpm
pnpm preview

# yarn
yarn preview

# bun
bun run preview
```

Check out the [deployment documentation](https://nuxt.com/docs/getting-started/deployment) for more information.
