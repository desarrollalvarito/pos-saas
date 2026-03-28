<template>
  <div class="bg-white rounded-lg shadow-sm border border-slate-200 overflow-hidden">
    <div class="overflow-x-auto">
      <table class="w-full text-sm">
        <thead class="bg-gradient-to-r from-slate-50 to-slate-100 border-b border-slate-200">
          <tr>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Servicio</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Duración</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Precio</th>
            <th class="px-6 py-4 text-left font-semibold text-slate-700">Estado</th>
            <th class="px-6 py-4 text-center font-semibold text-slate-700">Acciones</th>
          </tr>
        </thead>
        <tbody class="divide-y divide-slate-200">
          <tr v-if="services.length === 0" class="hover:bg-slate-50">
            <td colspan="5" class="px-6 py-12 text-center">
              <div class="flex flex-col items-center gap-2">
                <svg class="w-12 h-12 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m2 0a8 8 0 11-16 0 8 8 0 0116 0z" />
                </svg>
                <p class="text-slate-500 font-medium">No hay servicios</p>
                <p class="text-slate-400 text-xs">¡Agrega uno para comenzar!</p>
              </div>
            </td>
          </tr>

          <tr v-for="item in services" :key="item.id" class="hover:bg-slate-50 transition-colors">
            <td class="px-6 py-4 font-semibold text-slate-900">{{ item.name }}</td>
            <td class="px-6 py-4 text-slate-700">{{ item.duration_minutes }} min</td>
            <td class="px-6 py-4 text-slate-900">${{ item.price != null ? Number(item.price).toFixed(2) : '0.00' }}</td>
            <td class="px-6 py-4">
              <span
                :class="[
                  'px-3 py-1 rounded-full text-xs font-semibold',
                  item.is_active ? 'bg-success-100 text-success-700' : 'bg-slate-100 text-slate-500',
                ]"
              >
                {{ item.is_active ? 'Activo' : 'Inactivo' }}
              </span>
            </td>
            <td class="px-6 py-4 text-center">
              <div class="flex items-center justify-center gap-2">
                <button
                  @click="$emit('edit', item)"
                  class="p-2 text-primary-600 hover:bg-primary-50 rounded-lg transition-colors"
                  title="Editar"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z" />
                  </svg>
                </button>
                <button
                  @click="$emit('toggleActive', { id: item.id, is_active: !item.is_active })"
                  class="p-2 text-slate-700 hover:bg-slate-100 rounded-lg transition-colors"
                  :title="item.is_active ? 'Desactivar' : 'Activar'"
                >
                  <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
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
  services: {
    type: Array,
    required: true,
  },
});

defineEmits(['edit', 'toggleActive']);
</script>