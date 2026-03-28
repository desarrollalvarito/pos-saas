<template>
  <div class="min-h-screen bg-[#080808] text-gray-100 font-sans">

    <header
      class="relative min-h-[70vh] flex flex-col items-center justify-center text-center px-6 py-12 overflow-hidden">

      <div
        class="absolute inset-0 bg-[radial-gradient(circle_at_center,_var(--tw-gradient-stops))] from-[#FF1493]/10 via-transparent to-transparent">
      </div>

      <div class="relative mb-10">
        <div class="absolute inset-0 bg-[#FF1493]/20 blur-[60px] rounded-full scale-110"></div>

        <div class="relative w-64 h-64 md:w-80 md:h-80 flex items-center justify-center">
          <img src="/logo-shapa-bg.png" alt="Barbers Shapa Logo"
            class="max-w-full max-h-full w-auto h-auto object-contain drop-shadow-[0_10px_30px_rgba(0,0,0,0.5)]" />
        </div>
      </div>

      <div class="relative z-10 space-y-4">
        <h1 class="text-5xl md:text-8xl font-black uppercase italic tracking-tight leading-none">
          Barbers <span class="text-[#FF1493]">Shapa</span>
        </h1>

        <div class="flex items-center justify-center gap-4">
          <div class="h-[1px] w-12 bg-neutral-800"></div>
          <p class="text-neutral-400 tracking-[0.3em] uppercase text-xs font-bold">
            Spa Unisex • Estilo Urbano
          </p>
          <div class="h-[1px] w-12 bg-neutral-800"></div>
        </div>
      </div>

      <div class="mt-12">
        <a href="#booking"
          class="bg-[#FF1493] text-white px-10 py-4 rounded-full font-black uppercase tracking-widest text-sm hover:scale-105 transition-transform inline-block shadow-lg shadow-[#FF1493]/20">
          Reservar Cita
        </a>
      </div>
    </header>

    <main class="max-w-7xl mx-auto py-24 px-6 space-y-32">

      <section>
        <div class="flex items-center gap-6 mb-16">
          <h2 class="text-4xl md:text-5xl font-black uppercase italic tracking-tighter">Nuestra <span
              class="text-[#ff1493]">Carta</span></h2>
          <div class="h-px flex-1 bg-neutral-800"></div>
          <div class="flex gap-2">
            <span
              class="text-[10px] border border-neutral-800 px-3 py-1 rounded-full uppercase text-neutral-500">Barbería</span>
            <span
              class="text-[10px] border border-[#ff1493]/30 px-3 py-1 rounded-full uppercase text-[#ff1493]/80">Spa</span>
          </div>
        </div>

        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          <div v-for="service in services" :key="service.id"
            class="group p-8 bg-neutral-900/40 border border-neutral-800 rounded-3xl hover:border-[#ff1493]/40 transition-all duration-500 transform hover:-translate-y-1 relative overflow-hidden">

            <div
              class="absolute inset-0 bg-gradient-to-br from-[#ff1493]/5 to-transparent opacity-0 group-hover:opacity-100 transition-opacity">
            </div>

            <div class="relative space-y-3">
              <span class="text-[10px] text-[#ff1493] uppercase font-bold tracking-widest">
                {{ service.is_spa ? 'Spa Treatment' : 'Barber Style' }}</span>
              <h3 class="text-2xl font-bold text-white group-hover:text-white transition-colors">{{ service.name }}</h3>
              <p class="text-neutral-500 text-sm leading-relaxed">Experiencia premium adaptada a tu estilo, con técnicas
                modernas y tradicionales.</p>

              <div
                class="mt-8 flex justify-between items-end pt-4 border-t border-neutral-800 group-hover:border-[#ff1493]/20">
                <span class="text-4xl font-black text-white">${{ service.price }}</span>
                <span class="text-xs text-neutral-600 uppercase font-mono">{{ service.duration_minutes }} MIN</span>
              </div>
            </div>
          </div>
        </div>

        <div v-if="!services?.length" class="text-center py-20 bg-neutral-900 rounded-3xl border border-neutral-800">
          <p class="text-neutral-600 italic">No hay servicios disponibles en este momento.</p>
        </div>
      </section>

      <section>
        <div class="flex items-center gap-6 mb-16">
          <div class="h-px flex-1 bg-neutral-800"></div>
          <h2 class="text-4xl md:text-5xl font-black uppercase italic tracking-tighter text-right">Lleva el <span
              class="text-[#ff1493]">Estilo</span></h2>
        </div>

        <div class="grid grid-cols-2 md:grid-cols-4 gap-x-6 gap-y-12">
          <div v-for="product in products" :key="product.id" class="group relative flex flex-col">

            <div
              class="aspect-[3/4] overflow-hidden rounded-3xl bg-neutral-900 border border-neutral-800 group-hover:border-[#ff1493]/30 transition-all duration-500 relative mb-5">
              <img v-if="product.image_url" :src="product.image_url" alt="Producto Shapa"
                class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-700" />
              <div v-else class="w-full h-full flex items-center justify-center text-neutral-700 bg-neutral-900">
                <span class="text-6xl">🧴</span>
              </div>

              <div v-if="product.stock_quantity <= 0"
                class="absolute inset-0 bg-black/70 backdrop-blur-[1px] flex items-center justify-center p-4">
                <span
                  class="border-2 border-red-600 text-red-600 px-5 py-2 rounded-full text-sm font-black uppercase tracking-tighter rotate-[-10deg]">Agotado</span>
              </div>
            </div>

            <div class="flex-1 space-y-2 px-1">
              <p class="text-[10px] text-[#ff1493] uppercase font-bold tracking-widest">
                {{ product.brand || 'Shapa Exclusive' }}</p>
              <h3 class="text-xl font-bold text-white truncate group-hover:text-[#ff1493] transition-colors">{{
                product.name }}</h3>

              <div class="flex justify-between items-center pt-2">
                <p class="text-2xl font-black text-white">${{ product.price }}</p>
                <span v-if="product.stock_quantity > 0 && product.stock_quantity < 5"
                  class="text-xs text-orange-500 font-medium">¡Últimas {{ product.stock_quantity }}!</span>
              </div>
            </div>
          </div>
        </div>
      </section>

      <section class="relative max-w-5xl mx-auto mt-40">
        <div class="absolute -top-10 -left-10 text-[16rem] font-black text-[#ff1493]/5 select-none opacity-50 z-0">SHAPA
        </div>

        <div class="relative bg-neutral-900 border border-neutral-800 rounded-[3rem] p-10 md:p-20 z-10 overflow-hidden">
          <div class="absolute bottom-0 right-0 w-80 h-80 bg-[#ff1493]/5 blur-[120px] -z-10"></div>

          <div class="text-center mb-16">
            <span
              class="text-[#ff1493] text-xs font-bold uppercase tracking-[0.4em] bg-neutral-800 px-4 py-1.5 rounded-full border border-neutral-700">Reserva
              Online</span>
            <h2 class="text-5xl font-black mt-4 uppercase italic tracking-tighter text-white">Tu Próximo <span
                class="text-[#ff1493]">Look</span></h2>
            <p class="text-neutral-500 mt-5 max-w-lg mx-auto leading-relaxed">Selecciona tu servicio y horario. Barbers
              Shapa - Spa Unisex te espera para elevar tu estilo.</p>
          </div>

          <form @submit.prevent="createBooking" class="space-y-8">
            <div class="grid grid-cols-1 md:grid-cols-2 gap-8">
              <div class="space-y-3">
                <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-3 font-bold">Tu Nombre
                  Completo</label>
                <input v-model="form.customer_name" type="text" placeholder="Ej. Mateo González"
                  class="w-full bg-black border border-neutral-800 p-5 rounded-2xl text-white text-lg focus:border-[#ff1493] focus:ring-1 focus:ring-[#ff1493] outline-none transition-all placeholder:text-neutral-700"
                  required />
              </div>

              <div class="space-y-3">
                <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-3 font-bold">Elige tu Servicio
                  Spa/Barber</label>
                <div class="relative">
                  <select v-model="form.service_id"
                    class="w-full bg-black border border-neutral-800 p-5 rounded-2xl text-white text-lg focus:border-[#ff1493] focus:ring-1 focus:ring-[#ff1493] outline-none transition-all appearance-none cursor-pointer placeholder:text-neutral-700"
                    required>
                    <option value="" disabled>Seleccionar Servicio...</option>
                    <option v-for="s in services" :key="s.id" :value="s.id" class="bg-neutral-900 py-3">
                      {{ s.name }} ({{ s.duration_minutes }} min) — ${{ s.price }}
                    </option>
                  </select>
                  <svg class="absolute right-5 top-1/2 -translate-y-1/2 w-5 h-5 text-neutral-600 pointer-events-none"
                    xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20" fill="currentColor">
                    <path fill-rule="evenodd"
                      d="M5.293 7.293a1 1 0 011.414 0L10 10.586l3.293-3.293a1 1 0 111.414 1.414l-4 4a1 1 0 01-1.414 0l-4-4a1 1 0 010-1.414z"
                      clip-rule="evenodd" />
                  </svg>
                </div>
              </div>
            </div>

            <div class="space-y-3">
              <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-3 font-bold">Día y Hora de la
                Cita</label>
              <input v-model="form.start_time" type="datetime-local"
                class="w-full bg-black border border-neutral-800 p-5 rounded-2xl text-white text-lg focus:border-[#ff1493] focus:ring-1 focus:ring-[#ff1493] outline-none transition-all [color-scheme:dark]"
                required />
            </div>

            <div class="pt-6">
              <button type="submit" :disabled="bookingLoading"
                class="w-full bg-[#ff1493] hover:bg-[#ff1493]/90 text-white font-black uppercase tracking-widest py-6 rounded-2xl text-lg transition-all transform active:scale-[0.98] disabled:opacity-60 flex items-center justify-center gap-4 group">
                <span v-if="!bookingLoading">Confirmar mi Cita Shapa</span>
                <span v-else class="animate-pulse">Procesando tu reserva...</span>
                <svg v-if="!bookingLoading" xmlns="http://www.w3.org/2000/svg"
                  class="h-6 w-5 group-hover:translate-x-1 transition-transform" viewBox="0 0 20 20"
                  fill="currentColor">
                  <path fill-rule="evenodd"
                    d="M10.293 3.293a1 1 0 011.414 0l6 6a1 1 0 010 1.414l-6 6a1 1 0 11-1.414-1.414L14.586 11H3a1 1 0 110-2h11.586l-4.293-4.293a1 1 0 010-1.414z"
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

// Gestión del formulario de reserva
const bookingLoading = ref(false)
const form = ref({
  customer_name: '',
  service_id: '',
  start_time: ''
})

// Carga de datos de servicios desde Supabase
const { data: services, error: servicesError } = await useAsyncData('services', async () => {
  const { data, error } = await client
    .from('services')
    .select('*')
    .eq('is_active', true) // Solo servicios activos
    .order('price', { ascending: true }) // Ordenados por precio

  if (error) {
    console.error('Error cargando servicios:', error.message)
    return []
  }
  return data ?? []
})

// Carga de datos de productos desde Supabase
const { data: products, error: productsError } = await useAsyncData('products', async () => {
  const { data, error } = await client
    .from('products')
    .select('*')
    .order('created_at', { ascending: false }) // Más recientes primero

  if (error) {
    console.error('Error cargando productos:', error.message)
    return []
  }
  return data ?? []
})

if (servicesError.value) {
  console.warn('servicesError:', servicesError.value)
}
if (productsError.value) {
  console.warn('productsError:', productsError.value)
}

// Lógica para enviar la reserva a Supabase
const createBooking = async () => {
  bookingLoading.value = true

  // OBTENER PROFILE_ID DEL DUEÑO: Buscamos el profile_id asociado al primer servicio 
  // seleccionado para vincular la cita a la barbería correcta (Lógica SaaS).
  const selectedService = services.value?.find(s => s.id === form.value.service_id)
  const profileId = selectedService?.profile_id

  if (!profileId) {
    alert('Error interno: No se pudo determinar el dueño de la barbería.')
    bookingLoading.value = false
    return
  }

  // Insertar la cita en Supabase con estado inicial 'pending'
  const { error } = await client.from('bookings').insert([{
    customer_name: form.value.customer_name,
    service_id: form.value.service_id,
    start_time: form.value.start_time,
    profile_id: profileId, // Crítico para el SaaS
    status: 'pending' // Estado por defecto
  }])

  if (error) {
    alert('Error al reservar: ' + error.message)
  } else {
    // Éxito: Feedback visual y reseteo del formulario
    alert('¡Cita reservada con éxito! Te esperamos en Barbers Shapa - Spa Unisex.')
    form.value = { customer_name: '', service_id: '', start_time: '' }
  }
  bookingLoading.value = false
}

// SEO & Meta tags para la Landing Page
useSeoMeta({
  title: 'Barbers Shapa - Spa Unisex | Estilo Urbano y Cuidado Personal',
  description: 'Reserva online tu cita en Barbers Shapa. Cortes premium, tratamientos spa y productos exclusivos para todos los estilos en Ciudad Tech.',
  ogTitle: 'Barbers Shapa - Spa Unisex | Tu Experiencia de Estilo',
  ogImage: '/logo-shapa-bg.png' // Imagen para compartir en redes
})
</script>

<style>
/* Estilos para el input de fecha nativo en modo oscuro */
@media (prefers-color-scheme: dark) {
  input[type="date"]::-webkit-calendar-picker-indicator {
    filter: invert(1);
    /* Invierte el icono del calendario a blanco */
    cursor: pointer;
  }
}
</style>