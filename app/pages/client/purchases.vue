<template>
  <div class="space-y-6">
    <!-- Header -->
    <div>
      <h1 class="text-3xl font-bold text-gray-900">Mis Compras</h1>
      <p class="text-gray-600 mt-1">Historial de tus compras y transacciones</p>
    </div>

    <!-- Summary Cards -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
        <p class="text-gray-500 text-sm font-medium">Total Compras</p>
        <p class="text-3xl font-bold text-gray-900 mt-2">{{ sales.length }}</p>
      </div>
      <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
        <p class="text-gray-500 text-sm font-medium">Monto Total</p>
        <p class="text-3xl font-bold text-gray-900 mt-2">${{ totalAmount.toFixed(2) }}</p>
      </div>
      <div class="bg-white rounded-xl p-6 shadow-sm border border-gray-200">
        <p class="text-gray-500 text-sm font-medium">Promedio por Compra</p>
        <p class="text-3xl font-bold text-gray-900 mt-2">${{ averageAmount.toFixed(2) }}</p>
      </div>
    </div>

    <!-- Filter -->
    <div class="flex gap-4 items-center">
      <input
        v-model="searchTerm"
        type="text"
        placeholder="Buscar por método de pago o ID..."
        class="flex-1 px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500"
      />
      <select
        v-model="sortBy"
        class="px-4 py-2 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-primary-500"
      >
        <option value="newest">Más Recientes</option>
        <option value="oldest">Más Antiguas</option>
        <option value="highest">Mayor Monto</option>
        <option value="lowest">Menor Monto</option>
      </select>
    </div>

    <!-- Purchases List -->
    <div v-if="filteredSales.length > 0" class="space-y-4">
      <div
        v-for="sale in filteredSales"
        :key="sale.id"
        class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden hover:shadow-md transition-shadow"
      >
        <div class="p-6">
          <div class="flex items-start justify-between mb-4">
            <div class="flex-1">
              <div class="flex items-center gap-2">
                <p class="text-sm font-mono text-gray-500">ID: {{ sale.id.slice(0, 8) }}...</p>
                <span v-if="sale.booking_id" class="px-2 py-1 bg-blue-50 text-blue-700 text-xs rounded font-medium">
                  Con Cita
                </span>
              </div>
              <p class="text-lg font-semibold text-gray-900 mt-2">{{ sale.payment_method || 'Sin especificar' }}</p>
            </div>
            <div class="text-right">
              <p class="text-2xl font-bold text-gray-900">${{ parseFloat(sale.total_amount as any).toFixed(2) }}</p>
              <p class="text-sm text-gray-500 mt-1">{{ formatDate(sale.created_at as any) }}</p>
            </div>
          </div>

          <!-- Items if available -->
          <div v-if="sale.items" class="mb-4 p-3 bg-gray-50 rounded-lg border border-gray-200">
            <p class="text-xs text-gray-500 uppercase font-medium mb-2">Productos/Servicios</p>
            <div class="text-sm text-gray-700 space-y-1">
              <div v-if="typeof sale.items === 'string'">
                {{ sale.items }}
              </div>
              <div v-else>
                <div v-for="(item, index) in parsedItems(sale.items)" :key="index" class="text-sm">
                  {{ item.name || 'Producto' }} - ${{ parsePrice(item.price) }}
                </div>
              </div>
            </div>
          </div>

          <div class="flex gap-3 pt-4 border-t border-gray-200">
            <button
              @click="downloadReceipt(sale)"
              class="flex-1 px-4 py-2 bg-gray-50 text-gray-700 rounded-lg hover:bg-gray-100 font-medium transition-colors text-sm flex items-center justify-center gap-2"
            >
              <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 19l9 2-9-18-9 18 9-2m0 0v-8m0 8l-6-4m6 4l6-4"></path>
              </svg>
              Descargar Comprobante
            </button>
            <button
              @click="showDetails(sale)"
              class="flex-1 px-4 py-2 bg-primary-50 text-primary-600 rounded-lg hover:bg-primary-100 font-medium transition-colors text-sm"
            >
              Ver Detalles
            </button>
          </div>
        </div>
      </div>
    </div>

    <!-- Empty State -->
    <div v-else class="text-center py-16 bg-white rounded-xl border border-gray-200">
      <svg class="mx-auto h-12 w-12 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z"></path>
      </svg>
      <h3 class="mt-2 text-sm font-medium text-gray-900">No tienes compras</h3>
      <p class="mt-1 text-sm text-gray-500">Tus compras aparecerán aquí</p>
    </div>
  </div>
</template>
<script setup lang="ts">
definePageMeta({
  middleware: ['auth']
})
import { ref, onMounted, computed } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import type { Database } from '~/types/database.types'

type Sale = Database['public']['Tables']['sales']['Row']

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const sales = ref<Sale[]>([])
const searchTerm = ref('')
const sortBy = ref<'newest' | 'oldest' | 'highest' | 'lowest'>('newest')

const totalAmount = computed(() => {
  return sales.value.reduce((sum, sale) => sum + (parseFloat(sale.total_amount as any) || 0), 0)
})

const averageAmount = computed(() => {
  if (sales.value.length === 0) return 0
  return totalAmount.value / sales.value.length
})

const filteredSales = computed(() => {
  let result = [...sales.value]

  // Filter by search term
  if (searchTerm.value) {
    result = result.filter(sale =>
      (sale.payment_method?.toLowerCase().includes(searchTerm.value.toLowerCase())) ||
      (sale.id.toLowerCase().includes(searchTerm.value.toLowerCase()))
    )
  }

  // Sort
  if (sortBy.value === 'newest') {
    result.sort((a, b) => new Date(b.created_at as any).getTime() - new Date(a.created_at as any).getTime())
  } else if (sortBy.value === 'oldest') {
    result.sort((a, b) => new Date(a.created_at as any).getTime() - new Date(b.created_at as any).getTime())
  } else if (sortBy.value === 'highest') {
    result.sort((a, b) => (parseFloat(b.total_amount as any) || 0) - (parseFloat(a.total_amount as any) || 0))
  } else if (sortBy.value === 'lowest') {
    result.sort((a, b) => (parseFloat(a.total_amount as any) || 0) - (parseFloat(b.total_amount as any) || 0))
  }

  return result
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

const parsedItems = (items: any) => {
  if (typeof items === 'string') {
    try {
      return JSON.parse(items)
    } catch {
      return [{ name: items, price: 0 }]
    }
  }
  return Array.isArray(items) ? items : [items]
}

const parsePrice = (price: any) => {
  return (parseFloat(price) || 0).toFixed(2)
}

const downloadReceipt = (sale: Sale) => {
  const receiptText = `
COMPROBANTE DE COMPRA
=====================
Fecha: ${formatDate(sale.created_at as any)}
ID Compra: ${sale.id}
Método de Pago: ${sale.payment_method || 'Sin especificar'}
Monto Total: $${parseFloat(sale.total_amount as any).toFixed(2)}

${sale.booking_id ? `Cita ID: ${sale.booking_id}` : 'Sin cita asociada'}

=====================
  `.trim()

  const element = document.createElement('a')
  element.setAttribute('href', 'data:text/plain;charset=utf-8,' + encodeURIComponent(receiptText))
  element.setAttribute('download', `recibo-${sale.id.slice(0, 8)}.txt`)
  element.style.display = 'none'
  document.body.appendChild(element)
  element.click()
  document.body.removeChild(element)

  alert('Comprobante descargado')
}

const showDetails = (sale: Sale) => {
  alert(`Detalles de la Compra:\n\nFecha: ${formatDate(sale.created_at as any)}\nMétodo: ${sale.payment_method || 'Sin especificar'}\nMonto: $${parseFloat(sale.total_amount as any).toFixed(2)}`)
}

const loadSales = async () => {
  if (!user.value) return

  try {
    const { data, error } = await supabase
      .from('sales')
      .select('*')
      .eq('client_id', user.value.sub)
      .order('created_at', { ascending: false })

    if (!error && data) {
      sales.value = data as Sale[]
    }
  } catch (error) {
    console.error('Error loading sales:', error)
  }
}

onMounted(() => {
  loadSales()
})
</script>
