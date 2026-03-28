<template>
  <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 mb-6">
    <div>
      <h1 class="text-2xl sm:text-3xl font-bold text-gray-900">{{ title }}</h1>
      <p v-if="description" class="text-gray-600 mt-1">{{ description }}</p>
    </div>
    <div v-if="$slots.actions" class="flex flex-col sm:flex-row gap-3">
      <slot name="actions"></slot>
    </div>
  </div>
</template>

<script setup>
defineProps({
  title: {
    type: String,
    required: true
  },
  description: {
    type: String,
    default: ''
  }
})
</script>