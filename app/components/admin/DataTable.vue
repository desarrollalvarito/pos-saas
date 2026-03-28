<template>
  <div class="space-y-6">
    <!-- Search and Filters -->
    <div v-if="showFilters" class="bg-white rounded-lg shadow-sm border border-slate-200 p-6">
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        <div v-if="searchable">
          <label class="block text-sm font-semibold text-slate-900 mb-2">{{ searchLabel }}</label>
          <div class="relative">
            <svg class="absolute left-3 top-3 w-5 h-5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
            </svg>
            <input
              v-model="searchQuery"
              type="text"
              :placeholder="searchPlaceholder"
              class="w-full pl-10 pr-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all"
            >
          </div>
        </div>

        <div v-if="statusOptions.length > 0">
          <label class="block text-sm font-semibold text-slate-900 mb-2">Filtrar por estado</label>
          <select
            v-model="statusFilter"
            class="w-full px-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all bg-white"
          >
            <option value="">Todos los estados</option>
            <option v-for="option in statusOptions" :key="option.value" :value="option.value">
              {{ option.label }}
            </option>
          </select>
        </div>

        <slot name="additional-filters"></slot>
      </div>
    </div>

    <!-- Table -->
    <div class="bg-white rounded-lg shadow-sm border border-slate-200 overflow-hidden">
      <div class="overflow-x-auto">
        <table class="w-full text-sm">
          <thead class="bg-gradient-to-r from-slate-50 to-slate-100 border-b border-slate-200">
            <tr>
              <th
                v-for="column in columns"
                :key="column.key"
                :class="['px-6 py-4 text-left font-semibold text-slate-700', column.class]"
              >
                {{ column.label }}
              </th>
            </tr>
          </thead>
          <tbody class="divide-y divide-slate-200">
            <tr
              v-for="item in filteredData"
              :key="getItemKey(item)"
              class="hover:bg-slate-50 transition-colors"
            >
              <td
                v-for="column in columns"
                :key="column.key"
                :class="['px-6 py-4', column.cellClass]"
              >
                <slot :name="`column-${column.key}`" :item="item" :column="column">
                  {{ getCellValue(item, column) }}
                </slot>
              </td>
            </tr>
            <tr v-if="filteredData.length === 0">
              <td :colspan="columns.length" class="px-6 py-12">
                <UiEmptyState
                  title="No hay datos"
                  description="No se encontraron elementos que coincidan con los filtros aplicados."
                >
                  <template #icon>
                    <svg class="w-12 h-12 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                      <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                    </svg>
                  </template>
                </UiEmptyState>
              </td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</template>

<script setup>
import UiEmptyState from '~/components/ui/EmptyState.vue'

const props = defineProps({
  data: {
    type: Array,
    default: () => []
  },
  columns: {
    type: Array,
    required: true
  },
  searchable: {
    type: Boolean,
    default: true
  },
  searchLabel: {
    type: String,
    default: 'Buscar'
  },
  searchPlaceholder: {
    type: String,
    default: 'Buscar...'
  },
  searchFields: {
    type: Array,
    default: () => []
  },
  statusOptions: {
    type: Array,
    default: () => []
  },
  showFilters: {
    type: Boolean,
    default: true
  },
  itemKey: {
    type: String,
    default: 'id'
  }
})

const searchQuery = ref('')
const statusFilter = ref('')

const filteredData = computed(() => {
  let filtered = props.data

  // Filter by status
  if (statusFilter.value) {
    filtered = filtered.filter(item => item.status === statusFilter.value)
  }

  // Filter by search query
  if (searchQuery.value && props.searchFields.length > 0) {
    const query = searchQuery.value.toLowerCase()
    filtered = filtered.filter(item =>
      props.searchFields.some(field => {
        const value = getNestedValue(item, field)
        return value && value.toString().toLowerCase().includes(query)
      })
    )
  }

  return filtered
})

const getItemKey = (item) => {
  return item[props.itemKey] || item.id
}

const getCellValue = (item, column) => {
  if (column.field) {
    return getNestedValue(item, column.field)
  }
  return ''
}

const getNestedValue = (obj, path) => {
  return path.split('.').reduce((current, key) => current?.[key], obj)
}
</script>