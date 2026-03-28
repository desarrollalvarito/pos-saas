<template>
  <div class="min-h-screen bg-gradient-to-br from-cyan-50 via-teal-50 to-blue-50 font-sans">
    <!-- Header -->
    <header class="bg-white/90 backdrop-blur-md shadow-lg sticky top-0 z-50">
      <nav class="container mx-auto px-6 py-4 flex justify-between items-center">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-gradient-to-r from-cyan-500 to-teal-500 rounded-xl flex items-center justify-center shadow-lg">
            <span class="text-white font-bold text-xl">M</span>
          </div>
          <h1 class="text-2xl font-bold text-gray-800">MatoShop</h1>
        </div>
        <div class="hidden md:flex items-center space-x-8">
          <a href="#hero" class="text-gray-600 hover:text-cyan-600 font-medium transition-colors">Inicio</a>
          <a href="#features" class="text-gray-600 hover:text-cyan-600 font-medium transition-colors">Características</a>
          <a href="#pricing" class="text-gray-600 hover:text-cyan-600 font-medium transition-colors">Planes</a>
          <a href="#contact" class="text-gray-600 hover:text-cyan-600 font-medium transition-colors">Contacto</a>
        </div>
        <div class="flex items-center space-x-4">
          <NuxtLink to="/login" class="text-gray-600 hover:text-cyan-600 font-medium transition-colors">Iniciar Sesión</NuxtLink>
          <NuxtLink to="/login" class="bg-gradient-to-r from-cyan-500 to-teal-500 text-white font-bold py-2 px-6 rounded-full hover:shadow-lg transition-all transform hover:scale-105">
            Prueba Gratis
          </NuxtLink>
        </div>
      </nav>
    </header>

    <!-- Hero Section -->
    <section id="hero" class="py-20 lg:py-32 px-6 relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-r from-cyan-200/20 to-teal-200/20 rounded-full blur-3xl -z-10"></div>
      <div class="container mx-auto">
        <div class="grid lg:grid-cols-2 gap-12 items-center">
          <div>
            <div class="inline-block bg-cyan-100 text-cyan-800 text-sm font-bold py-2 px-4 rounded-full mb-6">
              ✨ Nueva Versión Disponible
            </div>
            <h2 class="text-5xl lg:text-6xl font-extrabold text-gray-900 leading-tight mb-6">
              Tecnología
              <span class="bg-gradient-to-r from-cyan-600 to-teal-600 bg-clip-text text-transparent">Avanzada</span>
              para tu Negocio
            </h2>
            <p class="text-xl text-gray-600 mb-8 leading-relaxed">
              Automatiza tus ventas, controla tu inventario y fideliza clientes con la plataforma POS más inteligente del mercado.
            </p>
            <div class="flex flex-col sm:flex-row gap-4 mb-8">
              <NuxtLink to="/login" class="bg-gradient-to-r from-cyan-500 to-teal-500 text-white font-bold py-4 px-8 rounded-full hover:shadow-xl transition-all transform hover:scale-105">
                🚀 Comenzar Ahora
              </NuxtLink>
              <button @click="scrollToFeatures" class="border-2 border-cyan-500 text-cyan-600 font-bold py-4 px-8 rounded-full hover:bg-cyan-50 transition-all">
                Ver Demo
              </button>
            </div>
            <!-- Social proof -->
            <div class="flex items-center space-x-8">
              <div class="flex -space-x-2">
                <div class="w-8 h-8 bg-cyan-500 rounded-full border-2 border-white"></div>
                <div class="w-8 h-8 bg-teal-500 rounded-full border-2 border-white"></div>
                <div class="w-8 h-8 bg-blue-500 rounded-full border-2 border-white"></div>
                <div class="w-8 h-8 bg-gray-300 rounded-full border-2 border-white flex items-center justify-center text-xs font-bold text-gray-600">+1.2k</div>
              </div>
              <div class="text-sm text-gray-600">
                <div class="font-bold">Más de 1,200 negocios</div>
                <div>confían en MatoShop</div>
              </div>
            </div>
          </div>
          <div class="relative">
            <!-- Floating cards -->
            <div class="absolute -top-4 -left-4 bg-white rounded-2xl shadow-xl p-4 transform rotate-6 hover:rotate-0 transition-transform">
              <div class="flex items-center space-x-3">
                <div class="w-10 h-10 bg-green-500 rounded-full flex items-center justify-center">
                  <span class="text-white text-sm">💰</span>
                </div>
                <div>
                  <div class="font-bold text-gray-900">$2,450</div>
                  <div class="text-xs text-gray-500">Ventas del día</div>
                </div>
              </div>
            </div>
            <div class="absolute -bottom-4 -right-4 bg-white rounded-2xl shadow-xl p-4 transform -rotate-6 hover:rotate-0 transition-transform">
              <div class="flex items-center space-x-3">
                <div class="w-10 h-10 bg-cyan-500 rounded-full flex items-center justify-center">
                  <span class="text-white text-sm">📦</span>
                </div>
                <div>
                  <div class="font-bold text-gray-900">98%</div>
                  <div class="text-xs text-gray-500">Stock actualizado</div>
                </div>
              </div>
            </div>
            <!-- Main dashboard mockup -->
            <div class="bg-white rounded-3xl shadow-2xl p-8">
              <div class="flex items-center justify-between mb-6">
                <h3 class="text-lg font-bold text-gray-900">Dashboard MatoShop</h3>
                <div class="flex space-x-2">
                  <div class="w-3 h-3 bg-green-500 rounded-full"></div>
                  <div class="w-3 h-3 bg-cyan-500 rounded-full"></div>
                  <div class="w-3 h-3 bg-teal-500 rounded-full"></div>
                </div>
              </div>
              <div class="grid grid-cols-2 gap-4 mb-6">
                <div class="bg-gradient-to-br from-cyan-50 to-cyan-100 p-4 rounded-xl">
                  <div class="text-2xl font-bold text-cyan-600 mb-1">156</div>
                  <div class="text-sm text-gray-600">Ventas Hoy</div>
                </div>
                <div class="bg-gradient-to-br from-teal-50 to-teal-100 p-4 rounded-xl">
                  <div class="text-2xl font-bold text-teal-600 mb-1">$12,450</div>
                  <div class="text-sm text-gray-600">Ingresos</div>
                </div>
              </div>
              <div class="bg-gray-50 rounded-xl p-4">
                <div class="flex justify-between items-center mb-3">
                  <span class="text-sm font-medium text-gray-700">Producto Estrella</span>
                  <span class="text-sm text-cyan-600 font-bold">+23%</span>
                </div>
                <div class="w-full bg-gray-200 rounded-full h-2">
                  <div class="bg-gradient-to-r from-cyan-500 to-teal-500 h-2 rounded-full w-3/4"></div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Características -->
    <section id="features" class="py-20 lg:py-32 bg-white">
      <div class="container mx-auto px-6">
        <div class="text-center mb-16">
          <h3 class="text-4xl font-bold text-gray-900 mb-4">Características que Impulsan tu Éxito</h3>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Herramientas avanzadas diseñadas para maximizar la eficiencia y rentabilidad de tu negocio.
          </p>
        </div>
        <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
          <!-- Feature 1 -->
          <div class="group bg-gradient-to-br from-cyan-50 to-cyan-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-cyan-200">
            <div class="w-16 h-16 bg-gradient-to-r from-cyan-500 to-teal-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Procesamiento Ultra-Rápido</h4>
            <p class="text-gray-600 leading-relaxed">
              Transacciones instantáneas con soporte completo para tarjetas, efectivo, transferencias y billeteras digitales.
            </p>
          </div>

          <!-- Feature 2 -->
          <div class="group bg-gradient-to-br from-teal-50 to-teal-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-teal-200">
            <div class="w-16 h-16 bg-gradient-to-r from-teal-500 to-cyan-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Analytics Inteligente</h4>
            <p class="text-gray-600 leading-relaxed">
              Dashboards predictivos con IA que identifican tendencias, optimizan precios y sugieren estrategias de venta.
            </p>
          </div>

          <!-- Feature 3 -->
          <div class="group bg-gradient-to-br from-blue-50 to-blue-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-blue-200">
            <div class="w-16 h-16 bg-gradient-to-r from-blue-500 to-cyan-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Apps Multi-Plataforma</h4>
            <p class="text-gray-600 leading-relaxed">
              Gestiona desde cualquier dispositivo con apps nativas optimizadas para iOS, Android y tablets.
            </p>
          </div>

          <!-- Feature 4 -->
          <div class="group bg-gradient-to-br from-cyan-50 to-teal-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-cyan-200">
            <div class="w-16 h-16 bg-gradient-to-r from-cyan-500 to-blue-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Inventario Automatizado</h4>
            <p class="text-gray-600 leading-relaxed">
              Control inteligente de stock con escaneo QR, alertas automáticas y sincronización en tiempo real.
            </p>
          </div>

          <!-- Feature 5 -->
          <div class="group bg-gradient-to-br from-teal-50 to-blue-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-teal-200">
            <div class="w-16 h-16 bg-gradient-to-r from-teal-500 to-blue-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">CRM Avanzado</h4>
            <p class="text-gray-600 leading-relaxed">
              Fidelización inteligente con perfiles detallados, historial completo y campañas automatizadas.
            </p>
          </div>

          <!-- Feature 6 -->
          <div class="group bg-gradient-to-br from-blue-50 to-cyan-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-blue-200">
            <div class="w-16 h-16 bg-gradient-to-r from-blue-500 to-teal-500 rounded-full flex items-center justify-center mb-6 group-hover:scale-110 transition-transform">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Seguridad Empresarial</h4>
            <p class="text-gray-600 leading-relaxed">
              Protección de nivel bancario con encriptación end-to-end, backups automáticos y cumplimiento total.
            </p>
          </div>
        </div>
      </div>
    </section>

    <!-- Planes y Precios -->
    <section id="pricing" class="py-20 lg:py-32 bg-gradient-to-br from-gray-50 to-cyan-50">
      <div class="container mx-auto px-6">
        <div class="text-center mb-16">
          <h3 class="text-4xl font-bold text-gray-900 mb-4">Planes Diseñados para Escalar</h3>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Desde el emprendimiento hasta la empresa multinacional. Todos los planes incluyen soporte 24/7 y actualizaciones ilimitadas.
          </p>
        </div>
        <div class="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
          <!-- Plan Básico -->
          <div class="bg-white p-8 rounded-2xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Básico</h4>
              <p class="text-gray-600">Para comenzar</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-cyan-600">$19</span>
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
            <NuxtLink to="/login" class="block w-full text-center bg-cyan-500 hover:bg-cyan-600 text-white font-bold py-3 px-6 rounded-lg transition-colors">
              Comenzar Prueba
            </NuxtLink>
          </div>

          <!-- Plan Profesional (Destacado) -->
          <div class="bg-gradient-to-br from-cyan-500 to-teal-500 p-1 rounded-2xl shadow-2xl transform scale-105">
            <div class="bg-white p-8 rounded-2xl h-full">
              <div class="text-center mb-6">
                <div class="bg-gradient-to-r from-cyan-500 to-teal-500 text-white text-sm font-bold py-1 px-3 rounded-full inline-block mb-4">
                  MÁS POPULAR
                </div>
                <h4 class="text-2xl font-bold text-gray-900 mb-2">Profesional</h4>
                <p class="text-gray-600">Para hacer crecer tu negocio</p>
                <div class="mt-4">
                  <span class="text-5xl font-extrabold text-cyan-600">$59</span>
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
                  Inventario Inteligente
                </li>
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  CRM con IA
                </li>
                <li class="flex items-center text-gray-600">
                  <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                  </svg>
                  Analytics Predictivos
                </li>
              </ul>
              <NuxtLink to="/login" class="block w-full text-center bg-gradient-to-r from-cyan-500 to-teal-500 text-white font-bold py-3 px-6 rounded-lg transition-all transform hover:scale-105">
                Comenzar Prueba
              </NuxtLink>
            </div>
          </div>

          <!-- Plan Empresarial -->
          <div class="bg-white p-8 rounded-2xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Empresarial</h4>
              <p class="text-gray-600">Para operaciones a gran escala</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-teal-600">$149</span>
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
                Multi-sucursal Avanzado
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                Soporte Dedicado 24/7
              </li>
              <li class="flex items-center text-gray-600">
                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
                </svg>
                API y Integraciones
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
    <section id="contact" class="py-20 lg:py-32 bg-gradient-to-r from-cyan-600 to-teal-600 text-white">
      <div class="container mx-auto px-6 text-center">
        <div class="max-w-4xl mx-auto">
          <h3 class="text-4xl font-bold mb-6">¿Preparado para la Próxima Evolución de tu Negocio?</h3>
          <p class="text-xl text-cyan-100 mb-8 leading-relaxed">
            Descubre cómo MatoShop puede transformar completamente la manera en que operas. Agenda tu demo personalizada y ve la diferencia.
          </p>
          <div class="grid md:grid-cols-2 gap-8 mb-12">
            <div class="bg-white/10 backdrop-blur-sm p-8 rounded-2xl border border-white/20">
              <div class="text-4xl mb-4">🎯</div>
              <h4 class="text-2xl font-bold mb-4">Demo Personalizada</h4>
              <p class="text-cyan-100 mb-6 leading-relaxed">
                Sesión 1-a-1 con nuestros expertos para entender tus necesidades específicas y mostrarte exactamente cómo MatoShop se adapta a tu negocio.
              </p>
              <button class="inline-block bg-white text-cyan-600 font-bold py-3 px-6 rounded-lg hover:bg-cyan-50 transition-all transform hover:scale-105">
                Agendar Demo Gratuita
              </button>
            </div>
            <div class="bg-white/10 backdrop-blur-sm p-8 rounded-2xl border border-white/20">
              <div class="text-4xl mb-4">⚡</div>
              <h4 class="text-2xl font-bold mb-4">Implementación Express</h4>
              <p class="text-cyan-100 mb-6 leading-relaxed">
                Configuración completa en menos de 24 horas. Migra tus datos, entrena a tu equipo y comienza a operar con total confianza.
              </p>
              <a href="tel:+1234567890" class="inline-block bg-white text-cyan-600 font-bold py-3 px-6 rounded-lg hover:bg-cyan-50 transition-all transform hover:scale-105">
                Hablar con Experto
              </a>
            </div>
          </div>
          <div class="bg-white/10 backdrop-blur-sm p-8 rounded-2xl border border-white/20 mb-8">
            <h4 class="text-2xl font-bold mb-4">¿Por qué elegir MatoShop?</h4>
            <div class="grid md:grid-cols-3 gap-6 text-center">
              <div>
                <div class="text-3xl font-bold text-cyan-300 mb-2">99.9%</div>
                <div class="text-cyan-100">Disponibilidad</div>
              </div>
              <div>
                <div class="text-3xl font-bold text-teal-300 mb-2">24/7</div>
                <div class="text-cyan-100">Soporte Técnico</div>
              </div>
              <div>
                <div class="text-3xl font-bold text-blue-300 mb-2">15min</div>
                <div class="text-cyan-100">Tiempo de Respuesta</div>
              </div>
            </div>
          </div>
          <div class="flex flex-col sm:flex-row justify-center gap-4">
            <NuxtLink to="/login" class="bg-white text-cyan-600 font-bold py-4 px-8 rounded-full hover:shadow-xl transition-all transform hover:scale-105">
              🚀 Iniciar Prueba Gratuita de 14 Días
            </NuxtLink>
            <button class="border-2 border-white text-white font-bold py-4 px-8 rounded-full hover:bg-white/10 transition-all">
              Ver Demo en Vivo
            </button>
          </div>
          <p class="text-cyan-200 text-sm mt-6">
            Sin tarjetas de crédito • Sin compromisos • Soporte incluido • Actualizaciones gratuitas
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
              <div class="w-10 h-10 bg-gradient-to-r from-cyan-500 to-teal-500 rounded-full flex items-center justify-center">
                <span class="text-white font-bold">M</span>
              </div>
              <h4 class="text-xl font-bold text-white">MatoShop</h4>
            </div>
            <p class="text-gray-400 text-sm leading-relaxed">
              La plataforma POS que combina la última tecnología con simplicidad para hacer crecer tu negocio.
            </p>
            <div class="flex space-x-4 mt-4">
              <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M24 4.557c-.883.392-1.832.656-2.828.775 1.017-.609 1.798-1.574 2.165-2.724-.951.564-2.005.974-3.127 1.195-.897-.957-2.178-1.555-3.594-1.555-3.179 0-5.515 2.966-4.797 6.045-4.091-.205-7.719-2.165-10.148-5.144-1.29 2.213-.669 5.108 1.523 6.574-.806-.026-1.566-.247-2.229-.616-.054 2.281 1.581 4.415 3.949 4.89-.693.188-1.452.232-2.224.084.626 1.956 2.444 3.379 4.6 3.419-2.07 1.623-4.678 2.348-7.29 2.04 2.179 1.397 4.768 2.212 7.548 2.212 9.142 0 14.307-7.721 13.995-14.646.962-.695 1.797-1.562 2.457-2.549z"/>
                </svg>
              </a>
              <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M22.46 6c-.77.35-1.6.58-2.46.69.88-.53 1.56-1.37 1.88-2.38-.83.5-1.75.85-2.72 1.05C18.37 4.5 17.26 4 16 4c-2.35 0-4.27 1.92-4.27 4.29 0 .34.04.67.11.98C8.28 9.09 5.11 7.38 3 4.79c-.37.63-.58 1.37-.58 2.15 0 1.49.75 2.81 1.91 3.56-.71 0-1.37-.2-1.95-.5v.03c0 2.08 1.48 3.82 3.44 4.21a4.22 4.22 0 0 1-1.93.07 4.28 4.28 0 0 0 4 2.98 8.521 8.521 0 0 1-5.33 1.84c-.34 0-.68-.02-1.02-.06C3.44 20.29 5.7 21 8.12 21 16 21 20.33 14.46 20.33 8.79c0-.19 0-.37-.01-.56.84-.6 1.56-1.36 2.14-2.23z"/>
                </svg>
              </a>
              <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors">
                <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24">
                  <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433c-1.144 0-2.063-.926-2.063-2.065 0-1.138.92-2.063 2.063-2.063 1.14 0 2.064.925 2.064 2.063 0 1.139-.925 2.065-2.064 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"/>
                </svg>
              </a>
            </div>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Plataforma</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Características</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Precios</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Integraciones</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Seguridad</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Soporte</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Centro de Ayuda</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Documentación</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Comunidad</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Contacto</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Empresa</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Sobre Nosotros</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Blog</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Carreras</a></li>
              <li><a href="#" class="hover:text-cyan-400 transition-colors">Prensa</a></li>
            </ul>
          </div>
        </div>
        <div class="border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center">
          <p class="text-gray-400 text-sm">
            © 2024 MatoShop. Todos los derechos reservados.
          </p>
          <div class="flex space-x-6 mt-4 md:mt-0">
            <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors text-sm">Privacidad</a>
            <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors text-sm">Términos</a>
            <a href="#" class="text-gray-400 hover:text-cyan-400 transition-colors text-sm">Cookies</a>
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