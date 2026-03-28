<template>
  <div class="bg-white rounded-lg shadow-sm border border-slate-200 p-6">
    <h3 class="text-lg font-semibold text-slate-900 mb-4">Carrito de Ventas</h3>

    <div class="space-y-2 max-h-64 overflow-y-auto mb-4" v-if="cart.length > 0">
      <div v-for="item in cart" :key="item.id + item.type" class="flex items-center justify-between bg-slate-50 p-2 rounded-lg">
        <div class="flex-1">
          <p class="font-medium text-slate-900">{{ item.name }}</p>
          <p class="text-xs text-slate-500">{{ item.type }}</p>
          <div class="flex items-center gap-2 mt-1">
            <button
              @click="$emit('update-quantity', item.id, item.quantity - 1)"
              class="px-2 py-1 bg-slate-200 rounded"
              :disabled="item.quantity <= 1"
            >-</button>
            <span class="w-6 text-center">{{ item.quantity }}</span>
            <button
              @click="$emit('update-quantity', item.id, item.quantity + 1)"
              class="px-2 py-1 bg-slate-200 rounded"
            >+</button>
          </div>
          <div class="flex items-center gap-2 mt-2">
            <label class="text-xs text-slate-600">Descuento:</label>
            <input
              v-model.number="item.discount"
              type="number"
              min="0"
              :max="item.price * item.quantity"
              step="0.01"
              class="w-16 px-2 py-1 text-xs border border-slate-300 rounded"
              placeholder="0.00"
            />
          </div>
        </div>
        <div class="flex flex-col items-end gap-1">
          <span class="text-sm text-slate-600">${{ (item.price * item.quantity).toFixed(2) }}</span>
          <span v-if="item.discount" class="text-xs text-green-600">- ${{ item.discount.toFixed(2) }}</span>
          <span class="text-sm font-medium text-slate-900">${{ ((item.price * item.quantity) - (item.discount || 0)).toFixed(2) }}</span>
          <button @click="$emit('remove-item', item.id)" class="px-2 py-1 text-danger-600 hover:text-danger-700">
            ✕
          </button>
        </div>
      </div>
    </div>

    <div v-else class="text-center text-slate-500 py-8">
      No hay artículos en el carrito.
    </div>

    <div class="border-t border-slate-200 pt-4 mb-4">
      <div class="flex justify-between font-semibold text-lg">
        <span>Total</span>
        <span>${{ total.toFixed(2) }}</span>
      </div>
    </div>

    <button
      @click="$emit('complete-sale')"
      :disabled="cart.length === 0 || loading"
      class="w-full bg-primary-600 hover:bg-primary-700 text-white font-semibold py-3 rounded-lg transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
    >
      {{ loading ? 'Procesando...' : 'Completar Venta' }}
    </button>
  </div>
</template>

<script setup>
defineProps({
  cart: { type: Array, required: true },
  total: { type: Number, required: true },
  loading: { type: Boolean, default: false }
})

defineEmits(['update-quantity', 'remove-item', 'complete-sale'])
</script>
