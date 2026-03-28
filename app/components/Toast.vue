<template>
  <div v-if="show" class="fixed top-4 right-4 z-50">
    <div :class="['p-4 rounded-lg shadow-lg text-white', type === 'success' ? 'bg-green-500' : 'bg-red-500']">
      {{ message }}
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue'

const show = ref(false)
const message = ref('')
const type = ref('success')

const showToast = (msg, toastType = 'success') => {
  message.value = msg
  type.value = toastType
  show.value = true
  setTimeout(() => {
    show.value = false
  }, 3000)
}

defineExpose({ showToast })
</script>