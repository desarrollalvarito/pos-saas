<template>
  <div class="bg-white rounded-lg shadow-sm border border-slate-200 overflow-hidden">
    <!-- Table Container -->
    <div class="overflow-x-auto">
      <table class="w-full text-sm">
        <!-- Header -->
        <thead class="bg-gradient-to-r from-slate-50 to-slate-100 border-b border-slate-200">
          <tr>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Producto</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Marca</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Stock</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Precio</th>
            <th class="px-6 py-4 text-center font-semibold text-slate-700">Acciones</th>
          </tr>
        </thead>

        <!-- Body -->
        <tbody class="divide-y divide-slate-200">
          <tr v-if="products.length === 0" class="hover:bg-slate-50">
            <td colspan="5" class="px-6 py-12 text-center">
              <div class="flex flex-col items-center gap-2">
                <svg class="w-12 h-12 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4"></path>
                </svg>
                <p class="text-slate-500 font-medium">No hay productos</p>
                <p class="text-slate-400 text-xs">¡Agrega uno para comenzar!</p>
              </div>
            </td>
          </tr>

          <!-- Product Rows -->
          <tr v-for="item in products" :key="item.id" class="hover:bg-slate-50 transition-colors">
            <!-- Producto -->
            <td class="px-6 py-4">
              <div class="flex items-center gap-3">
                <div v-if="item.image_url" class="w-10 h-10 rounded-lg overflow-hidden flex-shrink-0">
                  <img :src="item.image_url" :alt="item.name" class="w-full h-full object-cover">
                </div>
                <div v-else class="w-10 h-10 bg-slate-200 rounded-lg flex items-center justify-center flex-shrink-0">
                  <svg class="w-5 h-5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
                  </svg>
                </div>
                <div>
                  <p class="font-semibold text-slate-900">{{ item.name }}</p>
                  <p class="text-xs text-slate-500">ID: {{ item.id ? String(item.id).slice(0, 8) : '—' }}...</p>
                </div>
              </div>
            </td>

            <!-- Marca -->
            <td class="px-6 py-4">
              <span class="text-slate-700 font-medium">{{ item.brand || '—' }}</span>
            </td>

            <!-- Stock -->
            <td class="px-6 py-4">
              <div class="flex items-center gap-2">
                <span
                  :class="[
                    'px-3 py-1 rounded-full text-sm font-medium',
                    item.stock_quantity < 5
                      ? 'bg-danger-100 text-danger-700'
                      : item.stock_quantity < 20
                        ? 'bg-accent-100 text-accent-700'
                        : 'bg-success-100 text-success-700',
                  ]"
                >
                  {{ item.stock_quantity }} unidades
                </span>
              </div>
            </td>

            <!-- Precio -->
            <td class="px-6 py-4">
              <span class="font-semibold text-slate-900">${{ item.price != null ? Number(item.price).toFixed(2) : '0.00' }}</span>
            </td>

            <!-- Acciones -->
            <td class="px-6 py-4">
              <div class="flex items-center justify-center gap-1">
                <!-- Aumentar Stock -->
                <button
                  @click="$emit('updateStock', { id: item.id, change: 1 })"
                  class="p-2 text-success-600 hover:bg-success-50 rounded-lg transition-colors"
                  title="Aumentar stock"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
                  </svg>
                </button>

                <!-- Disminuir Stock -->
                <button
                  @click="$emit('updateStock', { id: item.id, change: -1 })"
                  :disabled="item.stock_quantity <= 0"
                  class="p-2 text-danger-600 hover:bg-danger-50 disabled:opacity-30 disabled:cursor-not-allowed rounded-lg transition-colors"
                  title="Disminuir stock"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4"></path>
                  </svg>
                </button>

                <!-- Editar -->
                <button
                  @click="$emit('edit', item)"
                  class="p-2 text-primary-600 hover:bg-primary-50 rounded-lg transition-colors"
                  title="Editar"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path>
                  </svg>
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
defineProps({
  products: {
    type: Array,
    required: true,
  },
});

defineEmits(['updateStock', 'edit']);
</script>