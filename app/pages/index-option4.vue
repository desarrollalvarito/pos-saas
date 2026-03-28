<template>
  <div class="min-h-screen bg-white font-sans">
    <!-- Header -->
    <header class="bg-white border-b border-gray-100 sticky top-0 z-50">
      <nav class="container mx-auto px-6 py-4 flex justify-between items-center">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-gradient-to-r from-emerald-500 to-green-500 rounded-xl flex items-center justify-center shadow-lg">
            <span class="text-white font-bold text-xl">M</span>
          </div>
          <h1 class="text-2xl font-bold text-gray-900">MatoShop</h1>
        </div>
        <div class="hidden md:flex items-center space-x-8">
          <a href="#hero" class="text-gray-600 hover:text-emerald-600 font-medium transition-colors">Inicio</a>
          <a href="#features" class="text-gray-600 hover:text-emerald-600 font-medium transition-colors">Características</a>
          <a href="#pricing" class="text-gray-600 hover:text-emerald-600 font-medium transition-colors">Planes</a>
          <a href="#contact" class="text-gray-600 hover:text-emerald-600 font-medium transition-colors">Contacto</a>
        </div>
        <div class="flex items-center space-x-4">
          <NuxtLink to="/login" class="text-gray-600 hover:text-emerald-600 font-medium transition-colors">Iniciar Sesión</NuxtLink>
          <NuxtLink to="/login" class="bg-emerald-600 text-white font-bold py-2 px-6 rounded-lg hover:bg-emerald-700 transition-colors">
            Prueba Gratis
          </NuxtLink>
        </div>
      </nav>
    </header>

    <!-- Hero Section -->
    <section id="hero" class="py-20 lg:py-32 px-6 bg-gradient-to-br from-emerald-50 to-green-50">
      <div class="container mx-auto">
        <div class="max-w-6xl mx-auto">
          <div class="text-center mb-16">
            <h2 class="text-5xl lg:text-7xl font-extrabold text-gray-900 leading-tight mb-6">
              Punto de Venta
              <span class="block bg-gradient-to-r from-emerald-600 to-green-600 bg-clip-text text-transparent">
                Inteligente
              </span>
            </h2>
            <p class="text-xl text-gray-600 mb-8 leading-relaxed max-w-3xl mx-auto">
              Simplifica tus operaciones diarias con una plataforma que combina velocidad, precisión y análisis avanzado para hacer crecer tu negocio.
            </p>
            <div class="flex flex-col sm:flex-row justify-center gap-4 mb-12">
              <NuxtLink to="/login" class="bg-emerald-600 text-white font-bold py-4 px-8 rounded-lg hover:bg-emerald-700 transition-all transform hover:scale-105 shadow-lg">
                🚀 Comenzar Ahora
              </NuxtLink>
              <button @click="scrollToFeatures" class="border-2 border-emerald-600 text-emerald-600 font-bold py-4 px-8 rounded-lg hover:bg-emerald-50 transition-all">
                Conocer Más
              </button>
            </div>
          </div>

          <!-- Dashboard Preview -->
          <div class="bg-white rounded-2xl shadow-2xl p-8 mb-16">
            <div class="flex items-center justify-between mb-8">
              <div class="flex items-center space-x-4">
                <div class="w-12 h-12 bg-emerald-500 rounded-full flex items-center justify-center">
                  <span class="text-white font-bold text-lg">M</span>
                </div>
                <div>
                  <h3 class="text-xl font-bold text-gray-900">Dashboard MatoShop</h3>
                  <p class="text-gray-500">Vista general de tu negocio</p>
                </div>
              </div>
              <div class="text-right">
                <div class="text-2xl font-bold text-emerald-600">$12,450</div>
                <div class="text-sm text-gray-500">Ventas del día</div>
              </div>
            </div>

            <div class="grid md:grid-cols-3 gap-6 mb-8">
              <div class="bg-emerald-50 p-6 rounded-xl">
                <div class="flex items-center justify-between mb-4">
                  <div class="text-sm font-medium text-gray-600">Ventas Hoy</div>
                  <svg class="w-5 h-5 text-emerald-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6"></path>
                  </svg>
                </div>
                <div class="text-3xl font-bold text-emerald-600 mb-1">156</div>
                <div class="text-sm text-green-600">+12% vs ayer</div>
              </div>

              <div class="bg-green-50 p-6 rounded-xl">
                <div class="flex items-center justify-between mb-4">
                  <div class="text-sm font-medium text-gray-600">Clientes</div>
                  <svg class="w-5 h-5 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
                  </svg>
                </div>
                <div class="text-3xl font-bold text-green-600 mb-1">2,847</div>
                <div class="text-sm text-green-600">+8% este mes</div>
              </div>

              <div class="bg-teal-50 p-6 rounded-xl">
                <div class="flex items-center justify-between mb-4">
                  <div class="text-sm font-medium text-gray-600">Productos</div>
                  <svg class="w-5 h-5 text-teal-500" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
                  </svg>
                </div>
                <div class="text-3xl font-bold text-teal-600 mb-1">98%</div>
                <div class="text-sm text-green-600">Stock actualizado</div>
              </div>
            </div>

            <!-- Recent Transactions -->
            <div class="border-t pt-6">
              <h4 class="text-lg font-bold text-gray-900 mb-4">Transacciones Recientes</h4>
              <div class="space-y-3">
                <div class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                  <div class="flex items-center space-x-3">
                    <div class="w-8 h-8 bg-emerald-500 rounded-full flex items-center justify-center text-white text-sm font-bold">C</div>
                    <div>
                      <div class="font-medium text-gray-900">Cliente #001</div>
                      <div class="text-sm text-gray-500">Hace 5 min</div>
                    </div>
                  </div>
                  <div class="text-right">
                    <div class="font-bold text-gray-900">$45.00</div>
                    <div class="text-sm text-green-600">Completada</div>
                  </div>
                </div>
                <div class="flex items-center justify-between p-3 bg-gray-50 rounded-lg">
                  <div class="flex items-center space-x-3">
                    <div class="w-8 h-8 bg-green-500 rounded-full flex items-center justify-center text-white text-sm font-bold">T</div>
                    <div>
                      <div class="font-medium text-gray-900">Cliente #002</div>
                      <div class="text-sm text-gray-500">Hace 12 min</div>
                    </div>
                  </div>
                  <div class="text-right">
                    <div class="font-bold text-gray-900">$28.50</div>
                    <div class="text-sm text-green-600">Completada</div>
                  </div>
                </div>
              </div>
            </div>
          </div>

          <!-- Stats -->
          <div class="grid md:grid-cols-4 gap-8 text-center">
            <div>
              <div class="text-4xl font-bold text-emerald-600 mb-2">1,200+</div>
              <div class="text-gray-600">Negocios Activos</div>
            </div>
            <div>
              <div class="text-4xl font-bold text-green-600 mb-2">15k+</div>
              <div class="text-gray-600">Transacciones Diarias</div>
            </div>
            <div>
              <div class="text-4xl font-bold text-teal-600 mb-2">99.8%</div>
              <div class="text-gray-600">Satisfacción</div>
            </div>
            <div>
              <div class="text-4xl font-bold text-emerald-600 mb-2">24/7</div>
              <div class="text-gray-600">Soporte</div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Características -->
    <section id="features" class="py-20 lg:py-32 bg-white">
      <div class="container mx-auto px-6">
        <div class="text-center mb-16">
          <h3 class="text-4xl font-bold text-gray-900 mb-4">Características que Marcan la Diferencia</h3>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Tecnología de vanguardia diseñada para optimizar cada aspecto de tu negocio.
          </p>
        </div>
        <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
          <!-- Feature 1 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-emerald-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Procesamiento Instantáneo</h4>
            <p class="text-gray-600 leading-relaxed">
              Transacciones ultrarrápidas con soporte completo para todos los métodos de pago modernos.
            </p>
          </div>

          <!-- Feature 2 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-green-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Analytics Avanzados</h4>
            <p class="text-gray-600 leading-relaxed">
              Insights inteligentes que te ayudan a tomar decisiones basadas en datos reales de tu negocio.
            </p>
          </div>

          <!-- Feature 3 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-teal-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Apps Multiplataforma</h4>
            <p class="text-gray-600 leading-relaxed">
              Gestiona tu negocio desde cualquier dispositivo con aplicaciones nativas optimizadas.
            </p>
          </div>

          <!-- Feature 4 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-emerald-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Inventario Inteligente</h4>
            <p class="text-gray-600 leading-relaxed">
              Control automático de stock con alertas predictivas y sincronización perfecta.
            </p>
          </div>

          <!-- Feature 5 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-green-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">CRM Integrado</h4>
            <p class="text-gray-600 leading-relaxed">
              Gestiona relaciones con clientes con perfiles completos y programas de fidelización.
            </p>
          </div>

          <!-- Feature 6 -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-100 hover:shadow-xl transition-all transform hover:-translate-y-1">
            <div class="w-16 h-16 bg-teal-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Seguridad Empresarial</h4>
            <p class="text-gray-600 leading-relaxed">
              Protección completa de datos con encriptación de nivel bancario y backups automáticos.
            </p>
          </div>
        </div>
      </div>
    </section>

    <!-- Planes y Precios -->
    <section id="pricing" class="py-20 lg:py-32 bg-gray-50">
      <div class="container mx-auto px-6">
        <div class="text-center mb-16">
          <h3 class="text-4xl font-bold text-gray-900 mb-4">Planes para Cada Etapa de tu Negocio</h3>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Escala sin límites. Todos los planes incluyen soporte técnico completo y actualizaciones gratuitas.
          </p>
        </div>
        <div class="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
          <!-- Plan Básico -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Básico</h4>
              <p class="text-gray-600">Para comenzar</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-emerald-600">$29</span>
                <span class="text-gray-600">/mes</span>
              </div>
            </div>
            <ul class="space-y-3 mb-8">
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                1 Punto de Venta
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Gestión Básica de Inventario
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Reportes Estándar
              </li>
            </ul>
            <NuxtLink to="/login" class="block w-full text-center bg-emerald-600 text-white font-bold py-3 px-6 rounded-lg hover:bg-emerald-700 transition-colors">
              Comenzar Prueba
            </NuxtLink>
          </div>

          <!-- Plan Profesional (Destacado) -->
          <div class="bg-emerald-600 text-white p-1 rounded-xl shadow-2xl transform scale-105">
            <div class="bg-white text-gray-900 p-8 rounded-xl h-full">
              <div class="text-center mb-6">
                <div class="bg-emerald-600 text-white text-sm font-bold py-1 px-3 rounded-full inline-block mb-4">
                  MÁS POPULAR
                </div>
                <h4 class="text-2xl font-bold text-gray-900 mb-2">Profesional</h4>
                <p class="text-gray-600">Para hacer crecer tu negocio</p>
                <div class="mt-4">
                  <span class="text-5xl font-extrabold text-emerald-600">$75</span>
                  <span class="text-gray-600">/mes</span>
                </div>
              </div>
              <ul class="space-y-3 mb-8">
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  Hasta 5 Puntos de Venta
                </li>
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  Inventario Avanzado
                </li>
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  CRM Completo
                </li>
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  Analytics y Apps Móviles
                </li>
              </ul>
              <NuxtLink to="/login" class="block w-full text-center bg-emerald-600 text-white font-bold py-3 px-6 rounded-lg hover:bg-emerald-700 transition-colors">
                Comenzar Prueba
              </NuxtLink>
            </div>
          </div>

          <!-- Plan Empresarial -->
          <div class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Empresarial</h4>
              <p class="text-gray-600">Para operaciones a gran escala</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-green-600">$189</span>
                <span class="text-gray-600">/mes</span>
              </div>
            </div>
            <ul class="space-y-3 mb-8">
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Puntos de Venta Ilimitados
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Multi-sucursal Completo
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Soporte Prioritario 24/7
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Integraciones Personalizadas
              </li>
            </ul>
            <button class="block w-full text-center bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold py-3 px-6 rounded-lg transition-colors">
              Contactar Ventas
            </button>
          </div>
        </div>
      </div>
    </section>

    <!-- Contacto para Demo -->
    <section id="contact" class="py-20 lg:py-32 bg-emerald-600 text-white">
      <div class="container mx-auto px-6 text-center">
        <div class="max-w-4xl mx-auto">
          <h3 class="text-4xl font-bold mb-6">¿Listo para Revolucionar tu Negocio?</h3>
          <p class="text-xl text-emerald-100 mb-8 leading-relaxed">
            Únete a más de 1,200 empresarios que han transformado sus operaciones con MatoShop. Nuestra tecnología está diseñada para escalar con tu crecimiento.
          </p>
          <div class="grid md:grid-cols-3 gap-6 mb-12">
            <div class="bg-white/10 backdrop-blur-sm p-6 rounded-xl">
              <div class="text-3xl mb-4">🎯</div>
              <h4 class="text-xl font-bold mb-2">Demo Personalizada</h4>
              <p class="text-emerald-100 text-sm mb-4">Sesión 1-a-1 adaptada a tu industria y necesidades específicas.</p>
              <button class="inline-block bg-white text-emerald-600 font-bold py-2 px-4 rounded-lg hover:bg-emerald-50 transition-colors text-sm">
                Agendar Demo
              </button>
            </div>
            <div class="bg-white/10 backdrop-blur-sm p-6 rounded-xl">
              <div class="text-3xl mb-4">⚡</div>
              <h4 class="text-xl font-bold mb-2">Implementación Rápida</h4>
              <p class="text-emerald-100 text-sm mb-4">Configuración completa en menos de 24 horas con soporte dedicado.</p>
              <a href="tel:+1234567890" class="inline-block bg-white text-emerald-600 font-bold py-2 px-4 rounded-lg hover:bg-emerald-50 transition-colors text-sm">
                +1 (234) 567-890
              </a>
            </div>
            <div class="bg-white/10 backdrop-blur-sm p-6 rounded-xl">
              <div class="text-3xl mb-4">💬</div>
              <h4 class="text-xl font-bold mb-2">Soporte 24/7</h4>
              <p class="text-emerald-100 text-sm mb-4">Equipo técnico disponible las 24 horas para resolver cualquier duda.</p>
              <button class="inline-block bg-white text-emerald-600 font-bold py-2 px-4 rounded-lg hover:bg-emerald-50 transition-colors text-sm">
                Iniciar Chat
              </button>
            </div>
          </div>
          <div class="bg-white/10 backdrop-blur-sm p-8 rounded-2xl mb-8">
            <h4 class="text-2xl font-bold mb-6">¿Por qué MatoShop?</h4>
            <div class="grid md:grid-cols-4 gap-6 text-center">
              <div>
                <div class="text-3xl font-bold text-emerald-300 mb-2">99.9%</div>
                <div class="text-emerald-100">Disponibilidad</div>
              </div>
              <div>
                <div class="text-3xl font-bold text-green-300 mb-2">15min</div>
                <div class="text-emerald-100">Tiempo de Respuesta</div>
              </div>
              <div>
                <div class="text-3xl font-bold text-teal-300 mb-2">24/7</div>
                <div class="text-emerald-100">Soporte Técnico</div>
              </div>
              <div>
                <div class="text-3xl font-bold text-emerald-300 mb-2">100%</div>
                <div class="text-emerald-100">Encriptación</div>
              </div>
            </div>
          </div>
          <div class="flex flex-col sm:flex-row justify-center gap-4">
            <NuxtLink to="/login" class="bg-white text-emerald-600 font-bold py-4 px-8 rounded-lg hover:bg-emerald-50 transition-all transform hover:scale-105">
              🚀 Iniciar Prueba Gratuita de 14 Días
            </NuxtLink>
            <button class="border-2 border-white text-white font-bold py-4 px-8 rounded-lg hover:bg-white/10 transition-all">
              Ver Demo en Vivo
            </button>
          </div>
          <p class="text-emerald-200 text-sm mt-6">
            Sin compromisos • Sin tarjeta de crédito • Soporte incluido • Configuración rápida
          </p>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="bg-gray-900 text-gray-300 py-12">
      <div class="container mx-auto px-6">
        <div class="grid md:grid-cols-4 gap-8 mb-8">
          <div>
            <div class="flex items-center space-x-3 mb-4">
              <div class="w-10 h-10 bg-gradient-to-r from-emerald-500 to-green-500 rounded-full flex items-center justify-center">
                <span class="text-white font-bold">M</span>
              </div>
              <h4 class="text-xl font-bold text-white">MatoShop</h4>
            </div>
            <p class="text-gray-400 text-sm leading-relaxed">
              La plataforma POS que combina elegancia, velocidad y resultados excepcionales para tu negocio.
            </p>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Plataforma</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Características</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Precios</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Integraciones</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Seguridad</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Soporte</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Centro de Ayuda</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Documentación</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Comunidad</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Contacto</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Empresa</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Sobre Nosotros</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Blog</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Carreras</a></li>
              <li><a href="#" class="hover:text-emerald-400 transition-colors">Prensa</a></li>
            </ul>
          </div>
        </div>
        <div class="border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center">
          <p class="text-gray-400 text-sm">
            © 2024 MatoShop. Todos los derechos reservados.
          </p>
          <div class="flex space-x-6 mt-4 md:mt-0">
            <a href="#" class="text-gray-400 hover:text-emerald-400 transition-colors text-sm">Privacidad</a>
            <a href="#" class="text-gray-400 hover:text-emerald-400 transition-colors text-sm">Términos</a>
            <a href="#" class="text-gray-400 hover:text-emerald-400 transition-colors text-sm">Cookies</a>
          </div>
        </div>
      </div>
    </footer>
  </div>
</template>

<script setup lang="ts">
const scrollToFeatures = () => {
  const featuresSection = document.getElementById('features')
  if (featuresSection) {
    featuresSection.scrollIntoView({ behavior: 'smooth' })
  }
}
</script>

<style scoped>
html {
  scroll-behavior: smooth;
}
</style>