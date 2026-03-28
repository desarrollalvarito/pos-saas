<template>
  <div class="space-y-6">
    <AdminDataTable
      :data="bookings"
      :columns="columns"
      :status-options="statusOptions"
      search-label="Buscar por cliente"
      search-placeholder="Nombre del cliente..."
      :search-fields="['customer_name']"
    >
      <template #column-status="{ item }">
        <UiStatusBadge
          :variant="item.status === 'pending' ? 'warning' : 'success'"
          :label="item.status === 'pending' ? 'Pendiente' : 'Completado'"
        />
      </template>

      <template #column-actions="{ item }">
        <div class="flex items-center justify-center gap-2">
          <button
            v-if="item.status === 'pending'"
            @click="completeBooking(item.id)"
            class="px-3 py-1.5 text-sm font-medium text-white bg-success-600 hover:bg-success-700 rounded-lg transition-colors"
          >
            Completar
          </button>
          <span v-else class="text-sm text-slate-500">Completado</span>
        </div>
      </template>
    </AdminDataTable>
  </div>
</template>

<script setup>
definePageMeta({
  layout: 'admin'
})
import { ref, onMounted } from 'vue'
import UiPageHeader from '~/components/ui/PageHeader.vue'
import AdminDataTable from '~/components/admin/DataTable.vue'
import UiStatusBadge from '~/components/ui/StatusBadge.vue'

const client = useSupabaseClient()
const user = useSupabaseUser()

const bookings = ref([])

const columns = [
  { key: 'customer_name', label: 'Cliente', field: 'customer_name' },
  { key: 'start_time', label: 'Fecha y Hora', field: 'start_time' },
  { key: 'status', label: 'Estado' },
  { key: 'actions', label: 'Acciones', cellClass: 'text-center' }
]

const statusOptions = [
  { value: 'pending', label: 'Pendiente' },
  { value: 'completed', label: 'Completado' }
]

const fetchBookings = async () => {
  if (!user.value) return
  const { data, error } = await client
    .from('bookings')
    .select('*')
    .eq('branch_id', user.value.user_metadata?.branch_id)
    .order('start_time', { ascending: true })
  if (error) {
    console.error('Error fetching bookings:', error)
  } else {
    bookings.value = data || []
  }
}

onMounted(() => {
  fetchBookings()
})

const completeBooking = async (id) => {
  const { error } = await client
    .from('bookings')
    .update({ status: 'completed' })
    .eq('id', id)

  if (!error) {
    fetchBookings() // Recarga los datos automáticamente
  } else {
    console.error('Error completing booking:', error)
  }
}
</script>