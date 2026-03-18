<template>
  <div class="min-h-screen bg-[#0f0f0f] text-gray-100 font-sans">
    <header
      class="relative h-[40vh] flex flex-col items-center justify-center text-center bg-gradient-to-b from-neutral-800 to-[#0f0f0f] px-6">
      <div
        class="absolute inset-0 opacity-20 bg-[url('https://www.transparenttextures.com/patterns/carbon-fibre.png')]">
      </div>
      <h1 class="relative text-5xl md:text-7xl font-black tracking-tighter text-white uppercase italic">
        The <span class="text-amber-500">Barber</span> Shop
      </h1>
      <p class="relative mt-4 text-neutral-400 tracking-[0.2em] uppercase text-sm font-light">
        Estilo • Tradición • Excelencia
      </p>
    </header>

    <main class="max-w-6xl mx-auto py-16 px-6 space-y-24">
      <section>
        <div class="flex items-center gap-4 mb-10">
          <h2 class="text-3xl font-bold uppercase tracking-widest">Servicios</h2>
          <div class="h-[2px] flex-1 bg-amber-500/30"></div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
          <div v-for="service in services" :key="service.id"
            class="group p-8 bg-neutral-900/50 border border-neutral-800 rounded-2xl hover:border-amber-500/50 transition-all duration-500">
            <h3 class="text-xl font-bold group-hover:text-amber-500 transition-colors">{{ service.name }}</h3>
            <p class="text-neutral-500 mt-2 text-sm line-clamp-2">Experiencia premium con acabados detallados.</p>
            <div class="mt-6 flex justify-between items-end">
              <span class="text-2xl font-mono text-amber-500">${{ service.price }}</span>
              <span class="text-[10px] text-neutral-600 uppercase tracking-widest">{{ service.duration_minutes }}
                MIN</span>
            </div>
          </div>
        </div>
      </section>

      <section>
        <div class="flex items-center gap-4 mb-10 text-right">
          <div class="h-[2px] flex-1 bg-amber-500/30"></div>
          <h2 class="text-3xl font-bold uppercase tracking-widest">Productos</h2>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-8">
          <div v-for="product in products" :key="product.id" class="group relative">
            <div
              class="aspect-[3/4] overflow-hidden rounded-2xl bg-neutral-800 border border-neutral-800 group-hover:border-amber-500/50 transition-all">
              <img v-if="product.image_url" :src="product.image_url"
                class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700" />
              <div v-else class="w-full h-full flex items-center justify-center text-neutral-700">
                <span class="text-4xl">🧴</span>
              </div>

              <div v-if="product.stock_quantity <= 0"
                class="absolute inset-0 bg-black/60 backdrop-blur-[2px] flex items-center justify-center">
                <span
                  class="border-2 border-red-500 text-red-500 px-4 py-1 rounded-full text-xs font-bold uppercase tracking-tighter rotate-[-12deg]">Agotado</span>
              </div>
            </div>

            <div class="mt-4 space-y-1">
              <p class="text-[10px] text-amber-500 uppercase font-bold tracking-widest">{{ product.brand }}</p>
              <h3 class="text-lg font-medium text-white truncate">{{ product.name }}</h3>
              <p class="text-xl font-mono">${{ product.price }}</p>
            </div>
          </div>
        </div>
      </section>
      <section class="mt-32 max-w-4xl mx-auto">
        <div class="bg-neutral-900 border border-neutral-800 rounded-[2rem] p-8 md:p-16 relative overflow-hidden">
          <div class="absolute top-0 right-0 w-64 h-64 bg-amber-500/5 blur-[100px] -z-10"></div>

          <div class="text-center mb-12">
            <span class="text-amber-500 text-xs font-bold uppercase tracking-[0.3em]">Reserva Online</span>
            <h2 class="text-4xl font-black mt-2 uppercase italic text-white">Agenda tu Experiencia</h2>
            <p class="text-neutral-500 mt-4">Selecciona el servicio y el horario que mejor te convenga.</p>
          </div>

          <form @submit.prevent="createBooking" class="space-y-6">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
              <div class="space-y-2">
                <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-2">Nombre Completo</label>
                <input v-model="form.customer_name" type="text" placeholder="Ej. Juan Pérez"
                  class="w-full bg-black border border-neutral-800 p-4 rounded-xl text-white focus:border-amber-500 outline-none transition-all placeholder:text-neutral-700"
                  required />
              </div>

              <div class="space-y-2">
                <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-2">Servicio Deseado</label>
                <select v-model="form.service_id"
                  class="w-full bg-black border border-neutral-800 p-4 rounded-xl text-white focus:border-amber-500 outline-none transition-all appearance-none cursor-pointer"
                  required>
                  <option value="" disabled>Seleccionar Servicio...</option>
                  <option v-for="s in services" :key="s.id" :value="s.id" class="bg-neutral-900">
                    {{ s.name }} — ${{ s.price }}
                  </option>
                </select>
              </div>
            </div>

            <div class="space-y-2">
              <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-2">Fecha y Hora de la Cita</label>
              <input v-model="form.start_time" type="datetime-local"
                class="w-full bg-black border border-neutral-800 p-4 rounded-xl text-white focus:border-amber-500 outline-none transition-all [color-scheme:dark]"
                required />
            </div>

            <div class="pt-4">
              <button type="submit" :disabled="bookingLoading"
                class="w-full bg-amber-600 hover:bg-amber-500 text-black font-black uppercase tracking-widest py-5 rounded-xl transition-all transform active:scale-[0.98] disabled:opacity-50 flex items-center justify-center gap-3">
                <span v-if="!bookingLoading">Confirmar Reserva</span>
                <span v-else class="animate-pulse">Procesando...</span>
                <svg v-if="!bookingLoading" xmlns="http://www.w3.org/2000/svg" class="h-5 w-5" viewBox="0 0 20 20"
                  fill="currentColor">
                  <path fill-rule="evenodd"
                    d="M10.293 3.293a1 1 0 011.414 0l6 6a1 1 0 010 1.414l-6 6a1 1 0 01-1.414-1.414L14.586 11H3a1 1 0 110-2h11.586l-4.293-4.293a1 1 0 010-1.414z"
                    clip-rule="evenodd" />
                </svg>
              </button>
            </div>
          </form>
        </div>
      </section>
    </main>
    <Footer />
  </div>
</template>

<script setup>
const client = useSupabaseClient()

// Fetching data from our English-named tables
const { data: services } = await useAsyncData('services', async () => {
  const { data } = await client.from('services').select('*').eq('is_active', true)
  return data
})

const { data: products } = await useAsyncData('products', async () => {
  const { data } = await client.from('products').select('*')
  return data
})

const bookingLoading = ref(false)
const form = ref({
  customer_name: '',
  service_id: '',
  start_time: ''
})

const createBooking = async () => {
  bookingLoading.value = true

  // Nota: En un SaaS real, aquí deberíamos obtener el profile_id del dueño de la barbería
  // Por ahora usaremos el ID del primer servicio seleccionado para asociarlo
  const selectedService = services.value.find(s => s.id === form.service_id)

  const { error } = await client.from('bookings').insert([{
    customer_name: form.value.customer_name,
    service_id: form.value.service_id,
    start_time: form.value.start_time,
    profile_id: '5ab4244f-3588-4d55-862c-8109657590ab' // <--- Sustituye por tu ID de Supabase para que aparezca en tu dashboard
  }])

  if (error) {
    alert('Error al reservar: ' + error.message)
  } else {
    alert('¡Cita reservada con éxito!')
    form.value = { customer_name: '', service_id: '', start_time: '' }
  }
  bookingLoading.value = false
}
</script>