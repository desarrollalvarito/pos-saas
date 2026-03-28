<template>
  <div class="flex items-center justify-between px-4 md:px-6 lg:px-8 py-4 bg-white/90 backdrop-blur border-b border-slate-200 shadow-sm">
    <!-- Title and Breadcrumb -->
    <div class="space-y-1">
      <h1 class="text-2xl md:text-3xl font-extrabold text-slate-900">{{ title }}</h1>
      <p v-if="subtitle" class="text-sm text-slate-500">{{ subtitle }}</p>
    </div>

    <!-- Actions + User Info -->
    <div class="flex items-center gap-4">
      <div class="relative">
        <button @click="toggleNotifications" class="relative inline-flex items-center justify-center w-10 h-10 rounded-full bg-slate-100 hover:bg-slate-200 text-slate-700 transition-colors">
          <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 17h5l-1.405-1.405A2.032 2.032 0 0118 14.158V11a6.002 6.002 0 00-4-5.659V5a2 2 0 10-4 0v.341C7.67 6.165 6 8.388 6 11v3.159c0 .538-.214 1.055-.595 1.436L4 17h5m6 0v1a3 3 0 11-6 0v-1m6 0H9" />
          </svg>
          <span v-if="unreadCount > 0" class="absolute -top-1 -right-1 inline-flex items-center justify-center px-1.5 py-0.5 text-[10px] font-bold leading-none text-white bg-danger-600 rounded-full">
            {{ unreadCount }}
          </span>
        </button>

        <div v-if="notificationsOpen" class="absolute right-0 mt-2 w-80 max-h-72 overflow-y-auto rounded-xl border border-slate-200 bg-white shadow-xl z-50">
          <div class="px-4 py-3 border-b border-slate-100 font-semibold text-slate-700">Notificaciones</div>
          <ul class="divide-y divide-slate-100">
            <li v-for="notification in notifications" :key="notification.id" class="p-3 hover:bg-slate-50">
              <button @click="markAsRead(notification.id)" class="w-full text-left">
                <div class="flex items-start justify-between">
                  <p :class="notification.read ? 'text-slate-500' : 'text-slate-900 font-medium'">{{ notification.message }}</p>
                  <span class="text-[11px] px-2 py-0.5 rounded-full" :class="notification.read ? 'bg-slate-100 text-slate-500' : 'bg-primary-600 text-white'">{{ notification.read ? 'Leída' : 'Nueva' }}</span>
                </div>
                <p class="text-xs text-slate-400 mt-1">{{ formatTime(notification.date) }}</p>
              </button>
            </li>
            <li v-if="notifications.length === 0" class="p-4 text-center text-slate-500">Sin notificaciones</li>
          </ul>
          <div class="p-3 border-t border-slate-100 text-right">
            <button @click="clearNotifications" class="text-xs text-primary-600 hover:text-primary-700">Marcar todas como leídas</button>
          </div>
        </div>
      </div>

      <div class="hidden md:flex items-center gap-3 bg-slate-50 border border-slate-200 rounded-full px-3 py-2">
        <div class="text-right">
          <p class="text-sm font-medium text-slate-900">{{ userName }}</p>
          <p class="text-xs text-slate-500 capitalize">{{ userRole }}</p>
        </div>
        <div class="w-10 h-10 rounded-full bg-gradient-to-br from-primary-500 to-accent-500 flex items-center justify-center text-white font-semibold">
          {{ userInitials }}
        </div>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

const user = useSupabaseUser()

const title = computed(() => {
  const route = useRoute()
  if (route.path === '/admin') return 'Panel de Control'
  if (route.path === '/admin/inventory') return 'Inventario'
  if (route.path === '/admin/bookings') return 'Gestión de Citas'
  if (route.path === '/admin/company') return 'Configuración de Empresa'
  if (route.path === '/admin/profile') return 'Mi Perfil'
  if (route.path === '/admin/sales') return 'Punto de Venta'
  if (route.path === '/admin/users') return 'Gestión de Usuarios'
  return 'Admin'
})

const subtitle = computed(() => {
  const route = useRoute()
  if (route.path === '/admin') return 'Bienvenido a tu panel de administración'
  if (route.path === '/admin/inventory') return 'Gestiona todos tus productos'
  if (route.path === '/admin/bookings') return 'Administra todas las citas de tu sucursal'
  if (route.path === '/admin/company') return 'Gestiona la información de tu empresa y sucursales'
  if (route.path === '/admin/profile') return 'Gestiona tu información personal y configuración de cuenta'
  if (route.path === '/admin/sales') return 'Venta de productos y servicios'
  if (route.path === '/admin/users') return 'Administra empleados y usuarios de tus sucursales'
  return ''
})

const userName = computed(() => {
  return user.value?.user_metadata?.name || user.value?.email?.split('@')[0] || 'Usuario'
})

const userRole = computed(() => {
  return user.value?.user_metadata?.role || 'administrador'
})

const userInitials = computed(() => {
  const name = userName.value
  return name
    .split(' ')
    .map((n) => n[0])
    .join('')
    .toUpperCase()
    .slice(0, 2)
})

const notificationsOpen = ref(false)
const notifications = ref([
  { id: 1, message: 'Tienes una nueva reserva pendiente', date: new Date(Date.now() - 1000 * 60 * 20), read: false },
  { id: 2, message: 'Stock bajo en «Cera para barba»', date: new Date(Date.now() - 1000 * 60 * 60 * 2), read: true },
  { id: 3, message: 'Cliente «Carlos» canceló su cita', date: new Date(Date.now() - 1000 * 60 * 60 * 6), read: false }
])

const unreadCount = computed(() => notifications.value.filter((n) => !n.read).length)

const toggleNotifications = () => {
  notificationsOpen.value = !notificationsOpen.value
}

const markAsRead = (id) => {
  const item = notifications.value.find((n) => n.id === id)
  if (item) item.read = true
}

const clearNotifications = () => {
  notifications.value = notifications.value.map((n) => ({ ...n, read: true }))
}

const formatTime = (date) => {
  return new Date(date).toLocaleTimeString('es-ES', { hour: '2-digit', minute: '2-digit' })
}
</script>
