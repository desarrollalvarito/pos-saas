<template>
  <div class="min-h-screen bg-gray-50">
    <!-- Mobile Header -->
    <div class="sm:hidden sticky top-0 z-40 bg-white border-b border-gray-200 shadow-sm">
      <div class="flex items-center justify-between px-4 py-4">
        <h1 class="text-lg font-bold text-gray-900">Mi Portal</h1>
        <button @click="showMenu = !showMenu" class="p-2 hover:bg-gray-100 rounded-lg">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"></path>
          </svg>
        </button>
      </div>
      <div v-if="showMenu" class="px-4 py-3 space-y-2 border-t border-gray-200">
        <NuxtLink to="/client" class="block px-3 py-2 rounded-lg bg-primary-100 text-primary-700 font-medium">
          Dashboard
        </NuxtLink>
        <NuxtLink to="/client/bookings" class="block px-3 py-2 rounded-lg hover:bg-gray-100 text-gray-700">
          Mis Citas
        </NuxtLink>
        <NuxtLink to="/client/purchases" class="block px-3 py-2 rounded-lg hover:bg-gray-100 text-gray-700">
          Mis Compras
        </NuxtLink>
        <button @click="handleLogout" class="w-full text-left px-3 py-2 rounded-lg hover:bg-gray-100 text-red-600">
          Cerrar Sesión
        </button>
      </div>
    </div>

    <!-- Desktop Layout -->
    <div class="hidden sm:flex h-screen">
      <ClientSidebar :user="user" @logout="handleLogout" />

      <!-- Main Content -->
      <main class="flex-1 overflow-y-auto">
        <div class="p-8">
          <!-- Dashboard Content -->
          <div class="space-y-8">
            <!-- Welcome Section -->
            <div class="bg-gradient-to-br from-primary-600 to-primary-700 rounded-2xl p-8 text-white shadow-lg">
              <h1 class="text-3xl font-bold mb-2">¡Bienvenido, {{ userName }}!</h1>
              <p class="text-primary-100">Gestiona tus citas y compras desde aquí</p>
            </div>

            <!-- Quick Stats -->
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
              <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-gray-500 text-sm font-medium">Citas Pendientes</p>
                    <p class="text-3xl font-bold text-gray-900 mt-2">{{ pendingBookingsCount }}</p>
                  </div>
                  <div class="w-12 h-12 bg-primary-100 rounded-lg flex items-center justify-center">
                    <svg class="w-6 h-6 text-primary-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                        d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z">
                      </path>
                    </svg>
                  </div>
                </div>
              </div>

              <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-gray-500 text-sm font-medium">Compras Realizadas</p>
                    <p class="text-3xl font-bold text-gray-900 mt-2">{{ purchasesCount }}</p>
                  </div>
                  <div class="w-12 h-12 bg-accent-100 rounded-lg flex items-center justify-center">
                    <svg class="w-6 h-6 text-accent-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                        d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"></path>
                    </svg>
                  </div>
                </div>
              </div>

              <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
                <div class="flex items-center justify-between">
                  <div>
                    <p class="text-gray-500 text-sm font-medium">Gasto Total</p>
                    <p class="text-3xl font-bold text-gray-900 mt-2">${{ totalSpent.toFixed(2) }}</p>
                  </div>
                  <div class="w-12 h-12 bg-success-100 rounded-lg flex items-center justify-center">
                    <svg class="w-6 h-6 text-success-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                        d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z">
                      </path>
                    </svg>
                  </div>
                </div>
              </div>
            </div>

            <!-- Recent Bookings -->
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
              <div class="px-6 py-4 border-b border-gray-200 flex items-center justify-between">
                <h2 class="text-lg font-semibold text-gray-900">Próximas Citas</h2>
                <NuxtLink to="/client/bookings" class="text-primary-600 hover:text-primary-700 font-medium text-sm">
                  Ver todas →
                </NuxtLink>
              </div>
              <div class="divide-y divide-gray-200">
                <div v-for="booking in upcomingBookings" :key="booking.id" class="px-6 py-4 hover:bg-gray-50">
                  <div class="flex items-start justify-between">
                    <div>
                      <p class="font-medium text-gray-900">{{ booking.service?.name || 'Servicio' }}</p>
                      <p class="text-sm text-gray-500 mt-1">{{ formatDate(booking.start_time) }}</p>
                    </div>
                    <span :class="[
                      'px-3 py-1 rounded-full text-xs font-semibold',
                      booking.status === 'pending'
                        ? 'bg-accent-100 text-accent-700'
                        : 'bg-success-100 text-success-700'
                    ]">
                      {{ booking.status === 'pending' ? 'Pendiente' : 'Confirmado' }}
                    </span>
                  </div>
                </div>
                <div v-if="upcomingBookings.length === 0" class="px-6 py-8 text-center">
                  <p class="text-gray-500">No tienes citas próximas</p>
                  <NuxtLink to="/"
                    class="text-primary-600 hover:text-primary-700 font-medium text-sm mt-2 inline-block">
                    Agendar nueva cita →
                  </NuxtLink>
                </div>
              </div>
            </div>

            <!-- Recent Purchases -->
            <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
              <div class="px-6 py-4 border-b border-gray-200 flex items-center justify-between">
                <h2 class="text-lg font-semibold text-gray-900">Últimas Compras</h2>
                <NuxtLink to="/client/purchases" class="text-primary-600 hover:text-primary-700 font-medium text-sm">
                  Ver todas →
                </NuxtLink>
              </div>
              <div class="divide-y divide-gray-200">
                <div v-for="purchase in recentPurchases" :key="purchase.id" class="px-6 py-4 hover:bg-gray-50">
                  <div class="flex items-start justify-between">
                    <div>
                      <p class="font-medium text-gray-900">{{ purchase.payment_method }}</p>
                      <p class="text-sm text-gray-500 mt-1">{{ formatDate(purchase.created_at) }}</p>
                    </div>
                    <span class="font-semibold text-gray-900">${{ purchase.total_amount?.toFixed(2) || '0.00' }}</span>
                  </div>
                </div>
                <div v-if="recentPurchases.length === 0" class="px-6 py-8 text-center">
                  <p class="text-gray-500">No tienes compras recientes</p>
                </div>
              </div>
            </div>
          </div>
        </div>
      </main>
    </div>
  </div>
</template>
<script setup lang="ts">
definePageMeta({
  middleware: ['auth']
})
import { ref, onMounted, computed } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import ClientSidebar from '~/components/client/ClientSidebar.vue'
import type { Database } from '~/types/database.types'

type Booking = Database['public']['Tables']['bookings']['Row'] & {
  service?: Database['public']['Tables']['services']['Row']
}
type Sale = Database['public']['Tables']['sales']['Row']

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const showMenu = ref(false)
const bookings = ref<Booking[]>([])
const sales = ref<Sale[]>([])

const userName = computed(() => {
  return user.value?.user_metadata?.full_name || user.value?.email?.split('@')[0] || 'Usuario'
})

const pendingBookingsCount = computed(() => {
  return bookings.value.filter(b => b.status === 'pending').length
})

const purchasesCount = computed(() => sales.value.length)

const totalSpent = computed(() => {
  return sales.value.reduce((sum, sale) => sum + (parseFloat(sale.total_amount as any) || 0), 0)
})

const upcomingBookings = computed(() => {
  return bookings.value
    .filter(b => {
      const bookingDate = new Date(b.start_time)
      return bookingDate > new Date() && b.status === 'pending'
    })
    .sort((a, b) => new Date(a.start_time).getTime() - new Date(b.start_time).getTime())
    .slice(0, 5)
})

const recentPurchases = computed(() => {
  return sales.value
    .sort((a, b) => new Date(b.created_at as any).getTime() - new Date(a.created_at as any).getTime())
    .slice(0, 5)
})

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleString('es-ES', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const loadData = async () => {
  if (!user.value) return

  try {
    // Load bookings for this client
    const { data: bookingsData, error: bookingsError } = await supabase
      .from('bookings')
      .select('*, service:service_id(name, price, duration_minutes)')
      .eq('client_id', user.value.sub)
      .order('start_time', { ascending: false })

    if (!bookingsError && bookingsData) {
      bookings.value = bookingsData as Booking[]
    }

    // Load sales for this client
    const { data: salesData, error: salesError } = await supabase
      .from('sales')
      .select('*')
      .eq('client_id', user.value.sub)
      .order('created_at', { ascending: false })

    if (!salesError && salesData) {
      sales.value = salesData as Sale[]
    }
  } catch (error) {
    console.error('Error loading data:', error)
  }
}

const handleLogout = async () => {
  await supabase.auth.signOut()
  navigateTo('/login')
}

onMounted(() => {
  loadData()
})
</script>
