<template>
  <div class="flex gap-1 border-b border-gray-200 overflow-x-auto">
    <button
      v-for="tab in tabs"
      :key="tab.key"
      @click="$emit('update:modelValue', tab.key)"
      :class="[
        'px-4 py-3 font-medium border-b-2 transition-colors whitespace-nowrap',
        modelValue === tab.key
          ? 'border-primary-600 text-primary-600'
          : 'border-transparent text-gray-600 hover:text-gray-900'
      ]"
    >
      {{ tab.label }}
      <span v-if="tab.count !== undefined" class="ml-2 text-xs bg-gray-100 px-2 py-0.5 rounded-full">
        {{ tab.count }}
      </span>
    </button>
  </div>
</template>

<script setup>
defineProps({
  modelValue: {
    type: [String, Number],
    required: true
  },
  tabs: {
    type: Array,
    required: true,
    validator: (tabs) => tabs.every(tab => tab.key !== undefined && tab.label)
  }
})

defineEmits(['update:modelValue'])
</script>