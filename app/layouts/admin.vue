<template>
  <div class="min-h-screen bg-gradient-to-br from-slate-50 to-slate-100">
    <!-- Mobile menu button -->
    <div class="lg:hidden fixed top-4 left-4 z-50">
      <button
        @click="toggleSidebar"
        class="p-2 bg-primary-600 text-white rounded-lg shadow-lg hover:bg-primary-700 transition-colors"
      >
        <svg v-if="!sidebarOpen" class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
        </svg>
        <svg v-else class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path>
        </svg>
      </button>
    </div>

    <div class="flex h-screen">
      <!-- Sidebar -->
      <AdminSidebar :open="sidebarOpen" @close="closeSidebar" @logout="logout" />

      <!-- Overlay para móvil -->
      <div
        v-if="sidebarOpen"
        @click="closeSidebar"
        class="lg:hidden fixed inset-0 bg-black/50 z-30 transition-opacity"
      ></div>

      <!-- Main Content -->
      <main class="flex-1 flex flex-col h-screen overflow-hidden">
        <!-- Header (Sticky) -->
        <div class="sticky top-0 z-40 bg-white border-b border-slate-200 shadow-sm flex-shrink-0">
          <AdminHeader />
        </div>

        <!-- Page Content (Scrollable) -->
        <div class="flex-1 overflow-y-auto px-4 md:px-8 py-6">
          <slot />
        </div>

        <!-- Footer (Sticky) -->
        <div class="sticky bottom-0 z-40 bg-white border-t border-slate-200 shadow-sm flex-shrink-0">
          <AdminFooter />
        </div>
      </main>
    </div>
  </div>
</template>

<script setup lang="ts">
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
  try {
    await client.auth.signOut()
    navigateTo('/login')
  } catch (error) {
    console.error('Error logging out:', error)
  }
}
</script>
