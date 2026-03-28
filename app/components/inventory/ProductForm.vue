<template>
  <form @submit.prevent="submitForm" class="space-y-6">
    <!-- Nombre del Producto -->
    <div>
      <label class="block text-sm font-semibold text-slate-900 mb-2">Nombre del Producto <span class="text-danger-600">*</span></label>
      <input
        v-model="form.name"
        type="text"
        placeholder="Ej: Cera Mate"
        class="w-full px-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all placeholder-slate-400"
        required
      >
    </div>

    <!-- Marca -->
    <div>
      <label class="block text-sm font-semibold text-slate-900 mb-2">Marca</label>
      <input
        v-model="form.brand"
        type="text"
        placeholder="Marca del producto"
        class="w-full px-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all placeholder-slate-400"
      >
    </div>

    <!-- Precio y Stock -->
    <div class="grid grid-cols-2 gap-4">
      <div>
        <label class="block text-sm font-semibold text-slate-900 mb-2">Precio <span class="text-danger-600">*</span></label>
        <div class="relative">
          <span class="absolute left-3 top-2.5 text-slate-500">$</span>
          <input
            v-model.number="form.price"
            type="number"
            step="0.01"
            min="0"
            placeholder="0.00"
            class="w-full pl-7 pr-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all"
            required
          >
        </div>
      </div>
      <div>
        <label class="block text-sm font-semibold text-slate-900 mb-2">Stock Inicial <span class="text-danger-600">*</span></label>
        <input
          v-model.number="form.stock_quantity"
          type="number"
          min="0"
          placeholder="0"
          class="w-full px-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all"
          required
        >
      </div>
    </div>

    <!-- Imagen del Producto -->
    <div>
      <label class="block text-sm font-semibold text-slate-900 mb-2">Imagen del Producto</label>
      <div class="relative border-2 border-dashed border-slate-300 rounded-lg p-6 text-center hover:border-primary-400 transition-colors cursor-pointer">
        <input
          type="file"
          @change="handleImageUpload"
          accept="image/*"
          class="absolute inset-0 w-full h-full opacity-0 cursor-pointer"
        >
        <div class="flex flex-col items-center gap-2">
          <svg class="w-8 h-8 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z"></path>
          </svg>
          <div>
            <p class="text-sm font-medium text-slate-700">Haz clic para subir o arrastra una imagen</p>
            <p class="text-xs text-slate-500 mt-1">JPG, PNG, GIF. Máximo 5MB</p>
          </div>
        </div>
      </div>
    </div>

    <!-- Botones de Acción -->
    <div class="flex justify-end gap-3 pt-6 border-t border-slate-200">
      <button
        type="button"
        @click="$emit('close')"
        class="px-6 py-2.5 rounded-lg font-medium text-slate-700 bg-slate-100 hover:bg-slate-200 transition-colors"
      >
        Cancelar
      </button>
      <button
        type="submit"
        :disabled="loading || !isFormValid"
        class="px-6 py-2.5 rounded-lg font-medium text-white bg-primary-600 hover:bg-primary-700 disabled:opacity-50 disabled:cursor-not-allowed transition-colors shadow-md"
      >
        {{ loading ? 'Guardando...' : 'Guardar Producto' }}
      </button>
    </div>
  </form>
</template>

<script setup>
import { ref, watch, computed } from 'vue';

const props = defineProps({
  initialData: {
    type: Object,
    default: () => ({ name: '', brand: '', price: null, stock_quantity: null, image_url: '' }),
  },
  loading: {
    type: Boolean,
    default: false,
  }
});

const emit = defineEmits(['submit', 'close', 'image-selected']);

const form = ref({ ...props.initialData });

watch(() => props.initialData, (newData) => {
  form.value = { ...newData };
}, { deep: true, immediate: true });

const isFormValid = computed(() => {
  return form.value.name.trim() && form.value.price > 0 && form.value.stock_quantity >= 0;
});

const handleImageUpload = (event) => {
  const file = event.target.files[0];
  if (file) {
    // Validar tamaño (5MB)
    if (file.size > 5 * 1024 * 1024) {
      alert('La imagen es demasiado grande. Tamaño máximo: 5MB');
      return;
    }
    emit('image-selected', file);
  }
};

const submitForm = () => {
  if (!isFormValid.value) return;
  emit('submit', form.value);
};
</script>