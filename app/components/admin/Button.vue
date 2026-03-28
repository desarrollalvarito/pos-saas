<template>
  <button
    :type="type"
    :disabled="disabled"
    :class="[
      'px-4 py-2 rounded-lg font-medium transition-all duration-200 flex items-center justify-center gap-2',
      'disabled:opacity-50 disabled:cursor-not-allowed',
      sizeClass,
      variantClass,
    ]"
  >
    <slot />
  </button>
</template>

<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps({
  type: {
    type: String,
    default: 'button',
  },
  variant: {
    type: String,
    enum: ['primary', 'secondary', 'success', 'danger', 'outline'],
    default: 'primary',
  },
  size: {
    type: String,
    enum: ['sm', 'md', 'lg'],
    default: 'md',
  },
  disabled: {
    type: Boolean,
    default: false,
  },
})

const sizeClass = computed(() => {
  const sizes = {
    sm: 'px-3 py-1.5 text-sm',
    md: 'px-4 py-2 text-base',
    lg: 'px-6 py-3 text-lg',
  }
  return sizes[props.size]
})

const variantClass = computed(() => {
  const variants = {
    primary: 'bg-primary-600 text-white hover:bg-primary-700 shadow-md hover:shadow-lg',
    secondary: 'bg-slate-200 text-slate-900 hover:bg-slate-300',
    success: 'bg-success-600 text-white hover:bg-success-700 shadow-md hover:shadow-lg',
    danger: 'bg-danger-600 text-white hover:bg-danger-700 shadow-md hover:shadow-lg',
    outline: 'border-2 border-primary-600 text-primary-600 hover:bg-primary-50',
  }
  return variants[props.variant]
})
</script>
