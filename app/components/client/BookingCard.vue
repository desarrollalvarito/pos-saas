<template>
  <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden hover:shadow-md transition-shadow">
    <div class="p-6">
      <div class="flex items-start justify-between mb-4">
        <div class="flex-1">
          <h3 class="text-lg font-semibold text-gray-900">{{ booking.service?.name || 'Servicio' }}</h3>
          <p class="text-sm text-gray-600 mt-1">{{ booking.customer_name }}</p>
        </div>
        <UiStatusBadge
          :variant="booking.status === 'pending' ? 'warning' : 'success'"
          :label="booking.status === 'pending' ? 'Pendiente' : 'Completada'"
        />
      </div>

      <div class="grid grid-cols-2 md:grid-cols-4 gap-4 mb-4">
        <div>
          <p class="text-xs text-gray-500 uppercase font-medium">Fecha y Hora</p>
          <p class="text-sm font-medium text-gray-900 mt-1">{{ formatDate(booking.start_time) }}</p>
        </div>
        <div>
          <p class="text-xs text-gray-500 uppercase font-medium">Duración</p>
          <p class="text-sm font-medium text-gray-900 mt-1">{{ booking.service?.duration_minutes || '-' }} min</p>
        </div>
        <div>
          <p class="text-xs text-gray-500 uppercase font-medium">Sucursal</p>
          <p class="text-sm font-medium text-gray-900 mt-1">{{ booking.branch?.name || 'No especificada' }}</p>
        </div>
        <div>
          <p class="text-xs text-gray-500 uppercase font-medium">Precio</p>
          <p class="text-sm font-medium text-gray-900 mt-1">${{ booking.service?.price?.toFixed(2) || '0.00' }}</p>
        </div>
      </div>

      <div v-if="booking.notes" class="mb-4 p-3 bg-gray-50 rounded-lg">
        <p class="text-xs text-gray-500 uppercase font-medium mb-1">Notas</p>
        <p class="text-sm text-gray-700">{{ booking.notes }}</p>
      </div>

      <div class="flex gap-3 pt-4 border-t border-gray-200">
        <slot name="actions" :booking="booking"></slot>
      </div>
    </div>
  </div>
</template>

<script setup>
import UiStatusBadge from '~/components/ui/StatusBadge.vue'

defineProps({
  booking: {
    type: Object,
    required: true
  }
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