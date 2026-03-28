<template>
  <div class="min-h-screen bg-gradient-to-br from-purple-50 via-pink-50 to-blue-50 font-sans">
    <!-- Header -->
    <header class="bg-white/80 backdrop-blur-md shadow-lg sticky top-0 z-50">
      <nav class="container mx-auto px-6 py-4 flex justify-between items-center">
        <div class="flex items-center space-x-3">
          <div class="w-12 h-12 bg-gradient-to-r from-purple-500 to-pink-500 rounded-xl flex items-center justify-center shadow-lg">
            <span class="text-white font-bold text-xl">M</span>
          </div>
          <h1 class="text-2xl font-bold text-gray-800">MatoShop</h1>
        </div>
        <div class="hidden md:flex items-center space-x-8">
          <a href="#hero" class="text-gray-600 hover:text-purple-600 font-medium transition-colors">Inicio</a>
          <a href="#features" class="text-gray-600 hover:text-purple-600 font-medium transition-colors">Características</a>
          <a href="#pricing" class="text-gray-600 hover:text-purple-600 font-medium transition-colors">Planes</a>
          <a href="#contact" class="text-gray-600 hover:text-purple-600 font-medium transition-colors">Contacto</a>
        </div>
        <div class="flex items-center space-x-4">
          <NuxtLink to="/login" class="text-gray-600 hover:text-purple-600 font-medium transition-colors">Iniciar Sesión</NuxtLink>
          <NuxtLink to="/login" class="bg-gradient-to-r from-purple-500 to-pink-500 text-white font-bold py-2 px-6 rounded-full hover:shadow-lg transition-all transform hover:scale-105">
            Prueba Gratis
          </NuxtLink>
        </div>
      </nav>
    </header>

    <!-- Hero Section -->
    <section id="hero" class="py-20 lg:py-32 px-6 relative overflow-hidden">
      <div class="absolute inset-0 bg-gradient-to-r from-purple-200/30 to-pink-200/30 rounded-full blur-3xl -z-10"></div>
      <div class="container mx-auto text-center">
        <div class="max-w-4xl mx-auto">
          <h2 class="text-5xl lg:text-6xl font-extrabold text-gray-900 leading-tight mb-6">
            Tu Negocio,
            <span class="bg-gradient-to-r from-purple-600 to-pink-600 bg-clip-text text-transparent">Simplificado</span>
          </h2>
          <p class="text-xl text-gray-600 mb-8 leading-relaxed">
            MatoShop combina punto de venta, inventario y gestión de clientes en una plataforma intuitiva que hace crecer tu negocio.
          </p>
          <div class="flex flex-col sm:flex-row justify-center gap-4 mb-12">
            <NuxtLink to="/login" class="bg-gradient-to-r from-purple-500 to-pink-500 text-white font-bold py-4 px-8 rounded-full hover:shadow-xl transition-all transform hover:scale-105">
              🚀 Comenzar Ahora
            </NuxtLink>
            <button @click="scrollToFeatures" class="border-2 border-purple-500 text-purple-600 font-bold py-4 px-8 rounded-full hover:bg-purple-50 transition-all">
              Ver Características
            </button>
          </div>
          <!-- Stats -->
          <div class="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-3xl mx-auto">
            <div class="text-center">
              <div class="text-4xl font-bold text-purple-600 mb-2">1,200+</div>
              <div class="text-gray-600">Negocios Activos</div>
            </div>
            <div class="text-center">
              <div class="text-4xl font-bold text-pink-600 mb-2">15k+</div>
              <div class="text-gray-600">Transacciones Diarias</div>
            </div>
            <div class="text-center">
              <div class="text-4xl font-bold text-blue-600 mb-2">99.8%</div>
              <div class="text-gray-600">Satisfacción</div>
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
            Tecnología avanzada al servicio de tu negocio, diseñada para maximizar tu eficiencia y rentabilidad.
          </p>
        </div>
        <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
          <!-- Feature 1 -->
          <div class="bg-gradient-to-br from-purple-50 to-purple-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-purple-200">
            <div class="w-16 h-16 bg-purple-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">POS Ultra-Rápido</h4>
            <p class="text-gray-600 leading-relaxed">
              Procesamiento instantáneo de ventas con soporte completo para tarjetas, efectivo y métodos digitales.
            </p>
          </div>

          <!-- Feature 2 -->
          <div class="bg-gradient-to-br from-pink-50 to-pink-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-pink-200">
            <div class="w-16 h-16 bg-pink-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Inventario Inteligente</h4>
            <p class="text-gray-600 leading-relaxed">
              Control automático de stock con alertas predictivas y sincronización en tiempo real entre sucursales.
            </p>
          </div>

          <!-- Feature 3 -->
          <div class="bg-gradient-to-br from-blue-50 to-blue-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-blue-200">
            <div class="w-16 h-16 bg-blue-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">CRM Integrado</h4>
            <p class="text-gray-600 leading-relaxed">
              Gestiona clientes con perfiles completos, historial de compras y programas de fidelización automáticos.
            </p>
          </div>

          <!-- Feature 4 -->
          <div class="bg-gradient-to-br from-green-50 to-green-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-green-200">
            <div class="w-16 h-16 bg-green-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Analytics Avanzados</h4>
            <p class="text-gray-600 leading-relaxed">
              Dashboards intuitivos con métricas clave, tendencias y recomendaciones para optimizar tu negocio.
            </p>
          </div>

          <!-- Feature 5 -->
          <div class="bg-gradient-to-br from-yellow-50 to-yellow-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-yellow-200">
            <div class="w-16 h-16 bg-yellow-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">App Móvil Nativa</h4>
            <p class="text-gray-600 leading-relaxed">
              Gestiona tu negocio desde cualquier lugar con apps nativas para iOS y Android con todas las funciones.
            </p>
          </div>

          <!-- Feature 6 -->
          <div class="bg-gradient-to-br from-indigo-50 to-indigo-100 p-8 rounded-2xl shadow-lg hover:shadow-xl transition-all transform hover:-translate-y-2 border border-indigo-200">
            <div class="w-16 h-16 bg-indigo-500 rounded-full flex items-center justify-center mb-6">
              <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
              </svg>
            </div>
            <h4 class="text-2xl font-bold text-gray-900 mb-4">Seguridad Empresarial</h4>
            <p class="text-gray-600 leading-relaxed">
              Protección de datos de nivel bancario con encriptación, backups automáticos y cumplimiento normativo.
            </p>
          </div>
        </div>
      </div>
    </section>

    <!-- Planes y Precios -->
    <section id="pricing" class="py-20 lg:py-32 bg-gradient-to-br from-gray-50 to-purple-50">
      <div class="container mx-auto px-6">
        <div class="text-center mb-16">
          <h3 class="text-4xl font-bold text-gray-900 mb-4">Planes Flexibles para Cada Etapa</h3>
          <p class="text-xl text-gray-600 max-w-2xl mx-auto">
            Escala tu negocio sin límites. Todos los planes incluyen soporte 24/7 y actualizaciones gratuitas.
          </p>
        </div>
        <div class="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
          <!-- Plan Básico -->
          <div class="bg-white p-8 rounded-2xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Básico</h4>
              <p class="text-gray-600">Para emprendimientos</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-purple-600">$25</span>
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
            <NuxtLink to="/login" class="block w-full text-center bg-purple-500 hover:bg-purple-600 text-white font-bold py-3 px-6 rounded-lg transition-colors">
              Comenzar Prueba
            </NuxtLink>
          </div>

          <!-- Plan Profesional (Destacado) -->
          <div class="bg-gradient-to-br from-purple-500 to-pink-500 p-1 rounded-2xl shadow-2xl transform scale-105">
            <div class="bg-white p-8 rounded-2xl h-full">
              <div class="text-center mb-6">
                <div class="bg-gradient-to-r from-purple-500 to-pink-500 text-white text-sm font-bold py-1 px-3 rounded-full inline-block mb-4">
                  MÁS POPULAR
                </div>
                <h4 class="text-2xl font-bold text-gray-900 mb-2">Profesional</h4>
                <p class="text-gray-600">Para negocios en crecimiento</p>
                <div class="mt-4">
                  <span class="text-5xl font-extrabold text-purple-600">$69</span>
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
                  Analytics y App Móvil
                </li>
              </ul>
              <NuxtLink to="/login" class="block w-full text-center bg-gradient-to-r from-purple-500 to-pink-500 text-white font-bold py-3 px-6 rounded-lg transition-all transform hover:scale-105">
                Comenzar Prueba
              </NuxtLink>
            </div>
          </div>

          <!-- Plan Empresarial -->
          <div class="bg-white p-8 rounded-2xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
            <div class="text-center mb-6">
              <h4 class="text-2xl font-bold text-gray-900 mb-2">Empresarial</h4>
              <p class="text-gray-600">Para cadenas y corporaciones</p>
              <div class="mt-4">
                <span class="text-5xl font-extrabold text-pink-600">$175</span>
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
    <section id="contact" class="py-20 lg:py-32 bg-gradient-to-r from-purple-600 to-pink-600 text-white">
      <div class="container mx-auto px-6 text-center">
        <div class="max-w-3xl mx-auto">
          <h3 class="text-4xl font-bold mb-6">¿Preparado para Revolucionar tu Negocio?</h3>
          <p class="text-xl text-purple-100 mb-8 leading-relaxed">
            Únete a miles de empresarios que han transformado sus operaciones con MatoShop. Agenda tu demo personalizada hoy.
          </p>
          <div class="grid md:grid-cols-2 gap-8 mb-12">
            <div class="bg-white/10 backdrop-blur-sm p-6 rounded-2xl">
              <div class="text-3xl mb-4">💬</div>
              <h4 class="text-2xl font-bold mb-4">Chat en Vivo</h4>
              <p class="text-purple-100 mb-4">Habla con nuestros expertos en tiempo real.</p>
              <button class="inline-block bg-white text-purple-600 font-bold py-2 px-6 rounded-lg hover:bg-purple-50 transition-colors">
                Iniciar Chat
              </button>
            </div>
            <div class="bg-white/10 backdrop-blur-sm p-6 rounded-2xl">
              <div class="text-3xl mb-4">📞</div>
              <h4 class="text-2xl font-bold mb-4">Llamada Directa</h4>
              <p class="text-purple-100 mb-4">Agenda una llamada con nuestro equipo.</p>
              <a href="tel:+1234567890" class="inline-block bg-white text-purple-600 font-bold py-2 px-6 rounded-lg hover:bg-purple-50 transition-colors">
                +1 (234) 567-890
              </a>
            </div>
          </div>
          <div class="flex flex-col sm:flex-row justify-center gap-4">
            <NuxtLink to="/login" class="bg-white text-purple-600 font-bold py-4 px-8 rounded-full hover:shadow-xl transition-all transform hover:scale-105">
              🚀 Iniciar Prueba Gratuita
            </NuxtLink>
            <button class="border-2 border-white text-white font-bold py-4 px-8 rounded-full hover:bg-white/10 transition-all">
              Agendar Demo
            </button>
          </div>
          <p class="text-purple-200 text-sm mt-6">
            14 días gratis • Sin compromiso • Soporte incluido • Configuración rápida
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
              <div class="w-10 h-10 bg-gradient-to-r from-purple-500 to-pink-500 rounded-full flex items-center justify-center">
                <span class="text-white font-bold">M</span>
              </div>
              <h4 class="text-xl font-bold text-white">MatoShop</h4>
            </div>
            <p class="text-gray-400 text-sm leading-relaxed">
              La solución POS que combina simplicidad, potencia y resultados para hacer crecer tu negocio.
            </p>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Plataforma</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-purple-400 transition-colors">Características</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Precios</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Integraciones</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Seguridad</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Soporte</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-purple-400 transition-colors">Centro de Ayuda</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Documentación</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Comunidad</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Contacto</a></li>
            </ul>
          </div>
          <div>
            <h5 class="text-white font-bold mb-4">Empresa</h5>
            <ul class="space-y-2 text-sm">
              <li><a href="#" class="hover:text-purple-400 transition-colors">Sobre Nosotros</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Blog</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Carreras</a></li>
              <li><a href="#" class="hover:text-purple-400 transition-colors">Prensa</a></li>
            </ul>
          </div>
        </div>
        <div class="border-t border-gray-800 pt-8 flex flex-col md:flex-row justify-between items-center">
          <p class="text-gray-400 text-sm">
            © 2024 MatoShop. Todos los derechos reservados.
          </p>
          <div class="flex space-x-6 mt-4 md:mt-0">
            <a href="#" class="text-gray-400 hover:text-purple-400 transition-colors text-sm">Privacidad</a>
            <a href="#" class="text-gray-400 hover:text-purple-400 transition-colors text-sm">Términos</a>
            <a href="#" class="text-gray-400 hover:text-purple-400 transition-colors text-sm">Cookies</a>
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