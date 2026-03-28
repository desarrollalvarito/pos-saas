// middleware/admin.ts - DEPRECATED
// Este middleware ya no es necesario.
// Toda la lógica de autenticación y autorización está manejada por auth.ts
// Las páginas admin ahora usan middleware: ['auth'] en definePageMeta
export default defineNuxtRouteMiddleware(() => {
  // No-op - la validación se hace en auth.ts
})