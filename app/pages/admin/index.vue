<template>
  <div class="space-y-6">
    <!-- Stats Cards -->
    <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
      <AdminStatsCard
        label="Citas Totales"
        :value="String(bookings.length)"
        variant="primary"
      />
      <AdminStatsCard
        label="Citas Pendientes"
        :value="String(pendingBookings.length)"
        variant="accent"
      />
      <AdminStatsCard
        label="Citas Completadas"
        :value="String(completedBookings.length)"
        variant="success"
      />
      <AdminStatsCard
        label="% Completadas"
        :value="`${completionRate}%`"
        variant="primary"
      />
    </div>

    <!-- Inventory / Service Cards -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <AdminStatsCard
        label="Productos Totales"
        :value="String(totalProducts)"
        variant="accent"
      />
      <AdminStatsCard
        label="Servicios Totales"
        :value="String(totalServices)"
        variant="accent"
      />
      <AdminStatsCard
        label="Ingreso Estimado"
        :value="`$${totalRevenue.toFixed(2)}`"
        variant="success"
      />
    </div>

    <!-- Quick Actions -->
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <!-- Recent Bookings -->
      <div class="bg-white rounded-lg shadow-sm border border-slate-200 p-6">
        <div class="flex items-center justify-between mb-4">
          <h3 class="text-lg font-semibold text-slate-900">Citas Recientes</h3>
          <NuxtLink to="/admin/bookings" class="text-primary-600 hover:text-primary-700 text-sm font-medium">
            Ver todas →
          </NuxtLink>
        </div>
        <div class="space-y-3">
          <div v-for="booking in recentBookings" :key="booking.id" class="flex items-center justify-between p-3 bg-slate-50 rounded-lg">
            <div>
              <p class="font-medium text-slate-900">{{ booking.customer_name }}</p>
              <p class="text-sm text-slate-500">{{ formatDate(booking.start_time) }}</p>
            </div>
            <span
              :class="[
                'px-2 py-1 rounded-full text-xs font-semibold',
                booking.status === 'pending'
                  ? 'bg-accent-100 text-accent-700'
                  : 'bg-success-100 text-success-700',
              ]"
            >
              {{ booking.status === 'pending' ? 'Pendiente' : 'Completado' }}
            </span>
          </div>
          <div v-if="recentBookings.length === 0" class="text-center py-4 text-slate-500">
            No hay citas recientes
          </div>
        </div>
      </div>

      <!-- Quick Stats -->
      <div class="bg-white rounded-lg shadow-sm border border-slate-200 p-6">
        <h3 class="text-lg font-semibold text-slate-900 mb-4">Estadísticas Rápidas</h3>
        <div class="space-y-4">
          <div class="flex items-center justify-between">
            <span class="text-slate-600">Servicios Activos</span>
            <span class="font-semibold text-slate-900">{{ activeServicesCount }}</span>
          </div>
          <div class="flex items-center justify-between">
            <span class="text-slate-600">Productos con Stock</span>
            <span class="font-semibold text-slate-900">{{ productsInStock }}</span>
          </div>
          <div class="flex items-center justify-between">
            <span class="text-slate-600">Promedio por Servicio</span>
            <span class="font-semibold text-slate-900">${{ averageServicePrice.toFixed(2) }}</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
definePageMeta({
  layout: 'admin'
})
import { ref, onMounted, computed } from 'vue'
import AdminStatsCard from '~/components/admin/StatsCard.vue'

const client = useSupabaseClient()
const user = useSupabaseUser()

const bookings = ref([])
const products = ref([])
const services = ref([])

const pendingBookings = computed(() => bookings.value.filter(b => b.status === 'pending'))
const completedBookings = computed(() => bookings.value.filter(b => b.status === 'completed'))
const completionRate = computed(() => {
  if (bookings.value.length === 0) return 0
  return Math.round((completedBookings.value.length / bookings.value.length) * 100)
})

const totalProducts = computed(() => products.value.length)
const totalServices = computed(() => services.value.length)
const totalRevenue = computed(() => {
  const serviceById = new Map(services.value.map(s => [s.id, s]))
  return completedBookings.value.reduce((sum, booking) => {
    const svc = serviceById.get(booking.service_id)
    return sum + (svc?.price || 0)
  }, 0)
})

const activeServicesCount = computed(() => services.value.filter((s) => s.is_active).length)
const productsInStock = computed(() => products.value.filter((p) => p.stock_quantity > 0).length)
const averageServicePrice = computed(() => {
  if (services.value.length === 0) return 0
  const total = services.value.reduce((sum, s) => sum + (s.price || 0), 0)
  return total / services.value.length
})

const recentBookings = computed(() => {
  return bookings.value
    .sort((a, b) => new Date(b.start_time) - new Date(a.start_time))
    .slice(0, 5)
})

const fetchProductos = async () => {
  if (!user.value) return
  const { data, error } = await client.from('products').select('*').eq('profile_id', user.value.sub).order('name')
  if (error) {
    console.error('Error fetching productos:', error)
  } else {
    products.value = data || []
  }
}

const fetchServicios = async () => {
  if (!user.value) return
  const { data, error } = await client.from('services').select('*').eq('profile_id', user.value.sub).order('name')
  if (error) {
    console.error('Error fetching servicios:', error)
  } else {
    services.value = data || []
  }
}

const fetchBookings = async () => {
  if (!user.value) return
  const { data, error } = await client
    .from('bookings')
    .select('*')
    .eq('profile_id', user.value.sub)
    .order('start_time', { ascending: true })
  if (error) {
    console.error('Error fetching bookings:', error)
  } else {
    bookings.value = data || []
  }
}

onMounted(async () => {
  await Promise.all([fetchBookings(), fetchProductos(), fetchServicios()])
})

const formatDate = (dateString) => {
  return new Date(dateString).toLocaleString('es-ES', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}
</script>