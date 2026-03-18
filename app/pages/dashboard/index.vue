<template>
  <div class="min-h-screen bg-gray-100 flex">
    <aside class="w-64 bg-neutral-900 text-white p-6 hidden md:block">
      <h2 class="text-xl font-bold mb-8 text-amber-500">Admin Panel</h2>
      <nav class="space-y-4">
        <button @click="view = 'overview'" class="block w-full text-left p-2 hover:bg-neutral-800 rounded">Resumen</button>
        <button @click="view = 'bookings'" class="block w-full text-left p-2 bg-neutral-800 rounded">Citas</button>
      </nav>
      <button @click="logout" class="mt-12 text-sm text-red-400">Cerrar Sesión</button>
    </aside>

    <main class="flex-1 p-8">
      <h1 class="text-2xl font-bold mb-8 text-neutral-800">Gestión de Citas</h1>

      <div class="bg-white rounded-xl shadow-sm border border-gray-200 overflow-hidden">
        <table class="w-full text-left border-collapse">
          <thead class="bg-gray-50 border-b border-gray-200">
            <tr>
              <th class="p-4 font-semibold text-gray-600 text-sm">Cliente</th>
              <th class="p-4 font-semibold text-gray-600 text-sm">Fecha y Hora</th>
              <th class="p-4 font-semibold text-gray-600 text-sm">Estado</th>
              <th class="p-4 font-semibold text-gray-600 text-sm">Acciones</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="booking in bookings" :key="booking.id" class="border-b border-gray-100 hover:bg-gray-50 transition">
              <td class="p-4 text-neutral-800">{{ booking.customer_name }}</td>
              <td class="p-4 text-neutral-600 text-sm">
                {{ new Date(booking.start_time).toLocaleString() }}
              </td>
              <td class="p-4">
                <span :class="booking.status === 'pending' ? 'bg-amber-100 text-amber-700' : 'bg-green-100 text-green-700'" class="px-2 py-1 rounded-full text-xs font-bold uppercase">
                  {{ booking.status }}
                </span>
              </td>
              <td class="p-4">
                <button @click="completeBooking(booking.id)" class="text-sm text-blue-600 hover:underline">Completar</button>
              </td>
            </tr>
            <tr v-if="bookings?.length === 0">
              <td colspan="4" class="p-8 text-center text-gray-400 italic">No hay citas registradas.</td>
            </tr>
          </tbody>
        </table>
      </div>
    </main>
  </div>
</template>

<script setup>
const client = useSupabaseClient()
const user = useSupabaseUser()

// Traer las citas vinculadas a tu perfil
const { data: bookings, refresh } = await useAsyncData('dashboard-bookings', async () => {
  const { data } = await client
    .from('bookings')
    .select('*')
    .eq('profile_id', user.value.sub) // Solo tus citas
    .order('start_time', { ascending: true })
  return data
})

console.log('Citas del dashboard:', bookings) // Verifica que traes tus citas
console.log('Usuario actual:', user.value, user.value.sub) // Verifica tu usuario

const completeBooking = async (id) => {
  const { error } = await client
    .from('bookings')
    .update({ status: 'completed' })
    .eq('id', id)
  
  if (!error) refresh() // Recarga los datos automáticamente
}

const logout = async () => {
  await client.auth.signOut()
  navigateTo('/login')
}

definePageMeta({
  middleware: 'auth'
})
</script>