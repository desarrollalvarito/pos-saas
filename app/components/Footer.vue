<template>
  <footer class="relative bg-[#050505] border-t border-neutral-900 pt-20 pb-10 px-6 overflow-hidden">
    <div class="absolute top-0 left-1/2 -translate-x-1/2 w-full h-px bg-gradient-to-r from-transparent via-amber-500/50 to-transparent"></div>
    
    <div class="max-w-7xl mx-auto">
      <div class="grid grid-cols-1 md:grid-cols-4 gap-12 mb-20">
        
        <div class="md:col-span-1 space-y-6">
          <h3 class="text-2xl font-black uppercase italic tracking-tighter text-white">
            The <span class="text-amber-500">Barber</span> Shop
          </h3>
          <p class="text-neutral-500 text-sm leading-relaxed max-w-xs">
            Redefiniendo el arte de la barbería con tecnología SaaS. Calidad, precisión y estilo en cada detalle.
          </p>
          <div class="flex gap-4">
            <a href="#" class="w-10 h-10 rounded-full border border-neutral-800 flex items-center justify-center hover:border-amber-500 hover:text-amber-500 transition-all duration-300">
              <span class="text-xs uppercase font-bold">IG</span>
            </a>
            <a href="#" class="w-10 h-10 rounded-full border border-neutral-800 flex items-center justify-center hover:border-amber-500 hover:text-amber-500 transition-all duration-300">
              <span class="text-xs uppercase font-bold">FB</span>
            </a>
          </div>
        </div>

        <div class="space-y-6">
          <h4 class="text-white text-[10px] font-black uppercase tracking-[0.3em]">Explorar</h4>
          <ul class="space-y-3 text-sm text-neutral-400">
            <li><a href="#" class="hover:text-amber-500 transition-colors">Servicios Premium</a></li>
            <li><a href="#" class="hover:text-amber-500 transition-colors">Productos Exclusivos</a></li>
            <li><a href="#" class="hover:text-amber-500 transition-colors">Cuidado de Barba</a></li>
            <li><a href="#" class="hover:text-amber-500 transition-colors">Membresías</a></li>
          </ul>
        </div>

        <div class="space-y-6">
          <h4 class="text-white text-[10px] font-black uppercase tracking-[0.3em]">Disponibilidad</h4>
          <div class="space-y-3 text-sm">
            <div class="flex justify-between border-b border-neutral-900 pb-2">
              <span class="text-neutral-500">Lunes - Viernes</span>
              <span class="text-white font-mono">09:00 - 20:00</span>
            </div>
            <div class="flex justify-between border-b border-neutral-900 pb-2">
              <span class="text-neutral-500">Sábados</span>
              <span class="text-white font-mono">10:00 - 18:00</span>
            </div>
            <div class="flex justify-between text-amber-500/50 italic">
              <span>Domingos</span>
              <span>Solo Citas VIP</span>
            </div>
          </div>
        </div>

        <div class="space-y-6">
          <h4 class="text-white text-[10px] font-black uppercase tracking-[0.3em]">Newsletter</h4>
          <p class="text-xs text-neutral-500 leading-relaxed">Suscríbete para recibir consejos de estilo y ofertas exclusivas.</p>
          <div class="relative">
            <input 
              type="email" 
              placeholder="tu@email.com" 
              class="w-full bg-neutral-900/50 border border-neutral-800 p-3 rounded-lg text-sm outline-none focus:border-amber-500 transition-all"
            />
            <button class="absolute right-2 top-1/2 -translate-y-1/2 text-amber-500 hover:text-white transition-colors uppercase text-[10px] font-bold">Unirse</button>
          </div>
        </div>
      </div>

      <div class="pt-10 border-t border-neutral-900 flex flex-col md:flex-row justify-between items-center gap-6">
        <p class="text-[10px] text-neutral-600 uppercase tracking-widest">
          &copy; 2026 Crafted by <span class="text-neutral-400">BarberSaaS Expert</span>
        </p>
        <div class="flex gap-8 text-[10px] text-neutral-600 uppercase tracking-widest">
          <a href="#" class="hover:text-white transition-colors">Privacidad</a>
          <a href="#" class="hover:text-white transition-colors">Términos</a>
          <a href="#" class="hover:text-white transition-colors">Cookies</a>
        </div>
      </div>
    </div>
  </footer>
</template>