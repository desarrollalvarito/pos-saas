<template>
  <footer class="w-full bg-white/95 backdrop-blur border-t border-slate-200 shadow-inner py-3">
    <div class="max-w-7xl mx-auto px-4 md:px-6 lg:px-8 flex flex-col md:flex-row items-center justify-between gap-3">
      <div class="text-sm text-slate-600">© 2026 Mato Shop. Todos los derechos reservados.</div>

      <div class="flex items-center gap-4 text-sm text-slate-600">
        <a href="#" class="hover:text-primary-600 transition-colors">Documentación</a>
        <span class="hidden sm:inline">·</span>
        <a href="#" class="hover:text-primary-600 transition-colors">Soporte</a>
        <span class="hidden sm:inline">·</span>
        <a href="#" class="hover:text-primary-600 transition-colors">Términos</a>
      </div>

      <div class="text-xs text-slate-500">Versión 1.0.0</div>
    </div>
  </footer>
</template>

<script setup lang="ts">
defineProps({
  class: String,
})
</script>
