<template>
  <div class="min-h-screen bg-gray-100 flex">
    <!-- Mobile menu button -->
    <div class="md:hidden fixed top-4 left-4 z-50">
      <button @click="toggleSidebar" class="p-2 bg-neutral-900 text-white rounded-lg">
        <svg v-if="!sidebarOpen" class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
        </svg>
        <svg v-else class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
        </svg>
      </button>
    </div>

    <!-- Sidebar -->
    <aside :class="['bg-neutral-900 text-white p-6 transition-transform duration-300', 
                    sidebarOpen ? 'translate-x-0' : '-translate-x-full', 
                    'md:translate-x-0 md:static md:block fixed inset-y-0 left-0 z-40 w-64']">
      <h2 class="text-xl font-bold mb-8 text-amber-500">Admin Panel</h2>
      <nav class="space-y-2">
        <NuxtLink to="/admin" class="block w-full text-left p-3 hover:bg-neutral-800 rounded transition-colors" active-class="bg-neutral-800" @click="closeSidebar">Resumen</NuxtLink>
        <NuxtLink to="/admin/inventory" class="block w-full text-left p-3 hover:bg-neutral-800 rounded transition-colors" active-class="bg-neutral-800" @click="closeSidebar">Inventario</NuxtLink>
      </nav>
      <button @click="logout" class="mt-12 text-sm text-red-400">Cerrar Sesión</button>
    </aside>

    <!-- Overlay for mobile -->
    <div v-if="sidebarOpen" @click="closeSidebar" class="md:hidden fixed inset-0 bg-black bg-opacity-50 z-30"></div>

    <main class="flex-1 p-8 md:ml-0">
      <slot />
    </main>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const client = useSupabaseClient()
const sidebarOpen = ref(false)

const toggleSidebar = () => {
  sidebarOpen.value = !sidebarOpen.value
}

const closeSidebar = () => {
  sidebarOpen.value = false
}

const logout = async () => {
  await client.auth.signOut()
  navigateTo('/login')
}
</script>
