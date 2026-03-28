<template>
  <aside
    :class="[
      'fixed lg:static inset-y-0 left-0 z-40 w-72 bg-gradient-to-b from-primary-700 to-primary-900 text-white',
      'transition-transform duration-300 lg:translate-x-0 pt-20 lg:pt-0',
      open ? 'translate-x-0' : '-translate-x-full',
    ]"
  >
    <!-- Logo Section -->
    <div class="px-6 py-8 border-b border-primary-600">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 bg-accent-500 rounded-lg flex items-center justify-center font-bold text-white">
          A
        </div>
        <div>
          <h1 class="text-2xl font-bold">Admin</h1>
          <p class="text-xs text-primary-200">Panel de Control</p>
        </div>
      </div>
    </div>

    <!-- Navigation -->
    <nav class="px-4 py-6 space-y-2">
      <div class="text-xs font-semibold text-primary-300 px-3 mb-4 uppercase tracking-wider">
        Menu Principal
      </div>

      <NuxtLink
        to="/admin"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-3m0 0l7-4 7 4M5 9v10a1 1 0 001 1h12a1 1 0 001-1V9m-9 16l4-4m0 0l4 4m-4-4V5"></path>
        </svg>
        <span class="font-medium">Resumen</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/bookings"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
        </svg>
        <span class="font-medium">Citas</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/sales"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 9V7a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2m2 4h10a2 2 0 002-2v-6a2 2 0 00-2-2H9a2 2 0 00-2 2v6a2 2 0 002 2z"></path>
        </svg>
        <span class="font-medium">Ventas</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/company"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"></path>
        </svg>
        <span class="font-medium">Empresa</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/users"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197m13.5-9a2.5 2.5 0 11-5 0 2.5 2.5 0 015 0z"></path>
        </svg>
        <span class="font-medium">Usuarios</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/profile"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
        </svg>
        <span class="font-medium">Mi Perfil</span>
      </NuxtLink>

      <NuxtLink
        to="/admin/inventory"
        class="flex items-center gap-3 px-4 py-3 rounded-lg transition-all duration-200 hover:bg-primary-600"
        active-class="bg-accent-500 text-white shadow-lg"
        @click="$emit('close')"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m0 0l8 4m-8-4v10l8 4m0-10l8 4m-8-4v10"></path>
        </svg>
        <span class="font-medium">Inventario</span>
      </NuxtLink>
    </nav>

    <!-- Help Section -->
    <div class="absolute bottom-0 left-0 right-0 p-4 border-t border-primary-600 bg-primary-800">
      <div class="bg-primary-700 rounded-lg p-3 mb-3 text-sm">
        <p class="text-primary-100 mb-2">¿Necesitas ayuda?</p>
        <button class="text-accent-400 hover:text-accent-300 text-sm font-medium transition-colors">
          Ver documentación
        </button>
      </div>

      <button
        @click="$emit('logout')"
        class="w-full flex items-center gap-3 px-4 py-3 rounded-lg text-red-200 hover:bg-red-500/20 transition-colors font-medium"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"></path>
        </svg>
        Cerrar Sesión
      </button>
    </div>
  </aside>
</template>

<script setup lang="ts">
defineProps({
  open: {
    type: Boolean,
    default: false,
  },
})

defineEmits(['close', 'logout'])
</script>
