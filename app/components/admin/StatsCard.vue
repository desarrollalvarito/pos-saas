<template>
  <div class="bg-white rounded-lg shadow-sm border border-slate-200 p-6 hover:shadow-md transition-shadow">
    <!-- Header -->
    <div class="flex items-start justify-between mb-4">
      <div>
        <p class="text-sm font-medium text-slate-600 mb-1">{{ label }}</p>
        <h3 class="text-2xl md:text-3xl font-bold text-slate-900">{{ value }}</h3>
      </div>
      
      <!-- Icon Badge -->
      <div :class="['w-12 h-12 rounded-lg flex items-center justify-center', iconBgClass]">
        <component :is="icon" class="w-6 h-6 text-white" />
      </div>
    </div>

    <!-- Footer with change indicator -->
    <div v-if="change !== undefined" class="flex items-center gap-2 pt-4 border-t border-slate-100">
      <div :class="['flex items-center gap-1 text-sm font-medium', changeClass]">
        <svg v-if="change >= 0" class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M12 7a1 1 0 110-2h5a1 1 0 011 1v5a1 1 0 11-2 0V8.414l-4.293 4.293a1 1 0 01-1.414-1.414L13.586 7H12z" clip-rule="evenodd"></path>
        </svg>
        <svg v-else class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20">
          <path fill-rule="evenodd" d="M12 13a1 1 0 110 2H7a1 1 0 01-1-1V9a1 1 0 112 0v3.586l4.293-4.293a1 1 0 011.414 1.414L9.414 13H12z" clip-rule="evenodd"></path>
        </svg>
        {{ Math.abs(change) }}%
      </div>
      <span class="text-xs text-slate-500">vs mes anterior</span>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps({
  label: {
    type: String,
    required: true,
  },
  value: {
    type: String,
    required: true,
  },
  icon: {
    type: String,
    default: 'div',
  },
  variant: {
    type: String,
    enum: ['primary', 'success', 'accent', 'danger'],
    default: 'primary',
  },
  change: {
    type: Number,
    default: undefined,
  },
})

const iconBgClass = computed(() => {
  const variants = {
    primary: 'bg-gradient-to-br from-primary-400 to-primary-600',
    success: 'bg-gradient-to-br from-success-400 to-success-600',
    accent: 'bg-gradient-to-br from-accent-400 to-accent-600',
    danger: 'bg-gradient-to-br from-danger-400 to-danger-600',
  }
  return variants[props.variant]
})

const changeClass = computed(() => {
  if (props.change === undefined) return ''
  return props.change >= 0 ? 'text-success-600' : 'text-danger-600'
})
</script>
