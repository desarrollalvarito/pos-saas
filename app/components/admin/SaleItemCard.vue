<template>
  <div class="bg-white rounded-lg shadow-sm border border-slate-200 p-4 hover:shadow-md transition-shadow cursor-pointer">
    <div class="aspect-square mb-3 overflow-hidden rounded-lg bg-slate-100">
      <img
        v-if="item.image_url"
        :src="item.image_url"
        :alt="item.name"
        class="w-full h-full object-cover"
      />
      <div v-else class="w-full h-full flex items-center justify-center text-slate-400">
        <svg class="w-12 h-12" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
        </svg>
      </div>
    </div>

    <div class="space-y-2">
      <h3 class="text-lg font-semibold text-slate-900 line-clamp-2">{{ item.name || item.service_name || item.product_name || 'Sin nombre' }}</h3>

      <div class="flex items-center justify-between">
        <span class="text-xl font-bold text-primary-600">{{ displayPrice }}</span>
        <span v-if="type === 'product'" class="text-sm text-slate-500">Stock: {{ item.stock_quantity ?? 'N/A' }}</span>
      </div>

      <p class="text-sm text-slate-600 line-clamp-2">{{ descriptionText }}</p>

      <div v-if="type === 'service'" class="text-xs text-slate-500">
        Duración: {{ item.duration_minutes ?? 'N/A' }} min
      </div>

      <div v-if="type === 'booking'" class="text-xs text-slate-500">
        Cita: {{ bookingDate }} · Estado: {{ item.status || 'desconocido' }}
      </div>

      <div v-if="type === 'order'" class="text-xs text-slate-500">
        Pedido: {{ item.quantity ?? item.order_quantity ?? '—' }} unidad(es)
      </div>
    </div>

    <div class="mt-4">
      <button
        @click="$emit('add-to-cart', mappedCartItem)"
        class="w-full bg-primary-600 hover:bg-primary-700 text-white font-semibold py-2 px-4 rounded-lg transition-colors"
      >
        Añadir al carrito
      </button>
    </div>
  </div>
</template>

<script setup>
import { computed } from 'vue'

const { item, type } = defineProps({
  item: { type: Object, required: true },
  type: { type: String, required: true }
})

const typeLabel = computed(() => {
  if (type === 'product') return 'Producto'
  if (type === 'service') return 'Servicio'
  if (type === 'booking') return 'Cita'
  if (type === 'order') return 'Pedido'
  return 'Item'
})

const displayPrice = computed(() => {
  const value = type === 'service' ? item.price : item.price || item.unit_price || 0
  return `$${Number(value || 0).toFixed(2)}`
})

const descriptionText = computed(() => {
  if (type === 'product') return item.description || item.brand || 'Producto disponible para la venta.'
  if (type === 'service') return item.description || 'Servicio disponible para agendar y vender.'
  if (type === 'booking') return `Cliente: ${item.client_name || item.client_id || 'desconocido'}`
  if (type === 'order') return `Pedido registrado${item.status ? ` (${item.status})` : ''}`
  return ''
})

const bookingDate = computed(() => {
  if (!item.booking_date && !item.created_at) return 'no disponible'
  const dt = new Date(item.booking_date || item.created_at)
  return dt.toLocaleString('es-ES', { day: '2-digit', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit' })
})

const mappedCartItem = computed(() => {
  const base = {
    id: item.id,
    name: item.name || item.service_name || item.product_name || `Item ${item.id}`,
    price: Number(item.price || item.unit_price || 0),
    quantity: 1,
    type
  }

  if (type === 'booking') {
    base.booking_id = item.id
    base.name = `Cita - ${item.service_name || item.name || item.id}`
    base.duration_minutes = item.duration_minutes
  }

  if (type === 'order') {
    base.quantity = item.quantity || item.order_quantity || 1
    base.product_id = item.product_id || null
  }

  if (type === 'product') {
    base.product_id = item.id
  }

  if (type === 'service') {
    base.service_id = item.id
  }

  return base
})
</script>
