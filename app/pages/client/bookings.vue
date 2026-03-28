<template>
  <div class="space-y-6">
    <UiPageHeader
      title="Mis Citas"
      description="Administra tus citas de servicios"
    >
      <template #actions>
        <NuxtLink to="/" class="px-4 py-2 bg-primary-600 text-white rounded-lg hover:bg-primary-700 transition-colors">
          Agendar Nueva Cita
        </NuxtLink>
      </template>
    </UiPageHeader>

    <UiFilterTabs
      v-model="activeFilter"
      :tabs="filterTabs"
    />

    <div v-if="filteredBookings.length > 0" class="space-y-4">
      <ClientBookingCard
        v-for="booking in filteredBookings"
        :key="booking.id"
        :booking="booking"
      />
    </div>

    <UiEmptyState
      v-else
      title="No tienes citas"
      description="No se encontraron citas que coincidan con el filtro seleccionado."
    >
      <template #icon>
        <svg class="w-12 h-12 text-gray-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
        </svg>
      </template>
      <template #action>
        <NuxtLink to="/" class="px-4 py-2 bg-primary-600 text-white rounded-lg hover:bg-primary-700 transition-colors">
          Agendar Nueva Cita
        </NuxtLink>
      </template>
    </UiEmptyState>
  </div>
</template>
<script setup lang="ts">
definePageMeta({
  middleware: ['auth']
})
import { ref, onMounted, computed } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import UiPageHeader from '~/components/ui/PageHeader.vue'
import UiFilterTabs from '~/components/ui/FilterTabs.vue'
import UiEmptyState from '~/components/ui/EmptyState.vue'
import ClientBookingCard from '~/components/client/BookingCard.vue'
import type { Database } from '~/types/database.types'

type Booking = Database['public']['Tables']['bookings']['Row'] & {
  service?: Database['public']['Tables']['services']['Row']
  branch?: Database['public']['Tables']['branches']['Row']
}

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const bookings = ref<Booking[]>([])
const activeFilter = ref<'all' | 'pending' | 'completed'>('all')

const pendingBookings = computed(() => bookings.value.filter(b => b.status === 'pending'))
const completedBookings = computed(() => bookings.value.filter(b => b.status === 'completed'))

const filteredBookings = computed(() => {
  if (activeFilter.value === 'pending') return pendingBookings.value
  if (activeFilter.value === 'completed') return completedBookings.value
  return bookings.value
})

const filterTabs = computed(() => [
  { key: 'all', label: 'Todas', count: bookings.value.length },
  { key: 'pending', label: 'Pendientes', count: pendingBookings.value.length },
  { key: 'completed', label: 'Completadas', count: completedBookings.value.length }
])

const formatDate = (dateString: string) => {
  return new Date(dateString).toLocaleString('es-ES', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

const loadBookings = async () => {
  if (!user.value) return

  try {
    const { data, error } = await supabase
      .from('bookings')
      .select('*, service:service_id(name, price, duration_minutes), branch:branch_id(name)')
      .eq('client_id', user.value.sub)
      .order('start_time', { ascending: false })

    if (!error && data) {
      bookings.value = data as Booking[]
    }
  } catch (error) {
    console.error('Error loading bookings:', error)
  }
}

const cancelBooking = async (bookingId: string) => {
  if (!confirm('¿Estás seguro de que quieres cancelar esta cita?')) return

  try {
    const { error } = await supabase
      .from('bookings')
      .update({ status: 'cancelled' })
      .eq('id', bookingId)

    if (error) throw error

    await loadBookings()
    alert('Cita cancelada exitosamente')
  } catch (error) {
    console.error('Error cancelling booking:', error)
    alert('Error al cancelar la cita')
  }
}

const showDetails = (booking: Booking) => {
  alert(`Detalles de la cita:\n\n${booking.service?.name}\n${formatDate(booking.start_time)}\n$${booking.service?.price?.toFixed(2) || '0.00'}`)
}

onMounted(() => {
  loadBookings()
})
</script>
