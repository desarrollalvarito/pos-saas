<template>
    <div class="min-h-screen bg-white font-sans">
        <!-- Header -->
        <header class="bg-white border-b border-gray-100 sticky top-0 z-50">
            <nav class="container mx-auto px-6 py-4 flex justify-between items-center">
                <div class="flex items-center space-x-3">
                    <div
                        class="w-12 h-12 bg-gradient-to-r from-gray-800 to-gray-600 rounded-xl flex items-center justify-center shadow-lg">
                        <span class="text-white font-bold text-xl">M</span>
                    </div>
                    <h1 class="text-2xl font-bold text-gray-900">MatoShop</h1>
                </div>
                <div class="hidden md:flex items-center space-x-8">
                    <a href="#hero" class="text-gray-600 hover:text-gray-900 font-medium transition-colors">Inicio</a>
                    <a href="#features"
                        class="text-gray-600 hover:text-gray-900 font-medium transition-colors">Características</a>
                    <a href="#pricing"
                        class="text-gray-600 hover:text-gray-900 font-medium transition-colors">Planes</a>
                    <a href="#contact"
                        class="text-gray-600 hover:text-gray-900 font-medium transition-colors">Contacto</a>
                </div>
                <div class="flex items-center space-x-4">
                    <NuxtLink to="/login" class="text-gray-600 hover:text-gray-900 font-medium transition-colors">
                        Iniciar Sesión</NuxtLink>
                    <NuxtLink to="/login"
                        class="bg-gray-900 text-white font-bold py-2 px-6 rounded-lg hover:bg-gray-800 transition-colors">
                        Prueba Gratis
                    </NuxtLink>
                </div>
            </nav>
        </header>

        <!-- Hero Section -->
        <section id="hero" class="py-20 lg:py-32 px-6 bg-gray-50">
            <div class="container mx-auto">
                <div class="grid lg:grid-cols-2 gap-12 items-center">
                    <div>
                        <h2 class="text-5xl lg:text-6xl font-extrabold text-gray-900 leading-tight mb-6">
                            Punto de Venta
                            <span class="text-gray-600">Simplificado</span>
                        </h2>
                        <p class="text-xl text-gray-600 mb-8 leading-relaxed">
                            Tecnología avanzada que se adapta a tu negocio. Gestiona ventas, inventario y clientes desde
                            una sola plataforma.
                        </p>
                        <div class="flex flex-col sm:flex-row gap-4 mb-8">
                            <NuxtLink to="/login"
                                class="bg-gray-900 text-white font-bold py-4 px-8 rounded-lg hover:bg-gray-800 transition-all transform hover:scale-105">
                                🚀 Comenzar Ahora
                            </NuxtLink>
                            <button @click="scrollToFeatures"
                                class="border-2 border-gray-900 text-gray-900 font-bold py-4 px-8 rounded-lg hover:bg-gray-50 transition-all">
                                Ver Características
                            </button>
                        </div>
                        <!-- Trust indicators -->
                        <div class="flex items-center space-x-6 text-sm text-gray-500">
                            <div class="flex items-center">
                                <svg class="w-5 h-5 text-green-500 mr-2" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                14 días gratis
                            </div>
                            <div class="flex items-center">
                                <svg class="w-5 h-5 text-green-500 mr-2" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Sin tarjeta de crédito
                            </div>
                        </div>
                    </div>
                    <div class="relative">
                        <div
                            class="bg-white rounded-2xl shadow-2xl p-8 transform rotate-2 hover:rotate-0 transition-transform duration-300">
                            <div class="bg-gray-100 rounded-lg p-4 mb-4">
                                <div class="flex justify-between items-center mb-4">
                                    <span class="font-bold text-gray-900">Venta #001</span>
                                    <span class="text-gray-500">Hoy 14:30</span>
                                </div>
                                <div class="space-y-2">
                                    <div class="flex justify-between">
                                        <span>Producto A</span>
                                        <span>$25.00</span>
                                    </div>
                                    <div class="flex justify-between">
                                        <span>Producto B</span>
                                        <span>$15.00</span>
                                    </div>
                                    <div class="border-t pt-2 flex justify-between font-bold">
                                        <span>Total</span>
                                        <span>$40.00</span>
                                    </div>
                                </div>
                            </div>
                            <div class="grid grid-cols-3 gap-2">
                                <div class="bg-gray-900 text-white rounded-lg p-3 text-center">
                                    <div class="text-2xl mb-1">💳</div>
                                    <div class="text-xs">Tarjeta</div>
                                </div>
                                <div class="bg-gray-200 rounded-lg p-3 text-center">
                                    <div class="text-2xl mb-1">💵</div>
                                    <div class="text-xs">Efectivo</div>
                                </div>
                                <div class="bg-gray-200 rounded-lg p-3 text-center">
                                    <div class="text-2xl mb-1">📱</div>
                                    <div class="text-xs">Digital</div>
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
                    <h3 class="text-4xl font-bold text-gray-900 mb-4">Características Principales</h3>
                    <p class="text-xl text-gray-600 max-w-2xl mx-auto">
                        Todo lo que necesitas para gestionar tu negocio de manera eficiente y profesional.
                    </p>
                </div>
                <div class="grid md:grid-cols-2 lg:grid-cols-3 gap-8">
                    <!-- Feature 1 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z">
                                </path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">POS Rápido</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Procesamiento instantáneo de transacciones con múltiples métodos de pago y tickets
                            personalizados.
                        </p>
                    </div>

                    <!-- Feature 2 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"></path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">Control de Inventario</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Seguimiento automático de stock, alertas de reposición y gestión de proveedores integrada.
                        </p>
                    </div>

                    <!-- Feature 3 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0zm6 3a2 2 0 11-4 0 2 2 0 014 0zM7 10a2 2 0 11-4 0 2 2 0 014 0z">
                                </path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">Gestión de Clientes</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Base de datos completa con historial de compras, preferencias y programas de fidelización.
                        </p>
                    </div>

                    <!-- Feature 4 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z">
                                </path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">Reportes y Analytics</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Dashboards en tiempo real con métricas clave, tendencias y análisis para tomar mejores
                            decisiones.
                        </p>
                    </div>

                    <!-- Feature 5 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z">
                                </path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">Apps Móviles</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Gestiona tu negocio desde cualquier lugar con aplicaciones nativas para iOS y Android.
                        </p>
                    </div>

                    <!-- Feature 6 -->
                    <div
                        class="bg-gray-50 p-8 rounded-xl hover:shadow-lg transition-all transform hover:-translate-y-1">
                        <div class="w-16 h-16 bg-gray-900 rounded-full flex items-center justify-center mb-6">
                            <svg class="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                    d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z">
                                </path>
                            </svg>
                        </div>
                        <h4 class="text-2xl font-bold text-gray-900 mb-4">Seguridad Avanzada</h4>
                        <p class="text-gray-600 leading-relaxed">
                            Protección de datos con encriptación de nivel bancario, backups automáticos y cumplimiento
                            PCI.
                        </p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Planes y Precios -->
        <section id="pricing" class="py-20 lg:py-32 bg-gray-50">
            <div class="container mx-auto px-6">
                <div class="text-center mb-16">
                    <h3 class="text-4xl font-bold text-gray-900 mb-4">Planes para Cada Negocio</h3>
                    <p class="text-xl text-gray-600 max-w-2xl mx-auto">
                        Elige el plan perfecto para tu negocio. Todos incluyen soporte técnico y actualizaciones
                        gratuitas.
                    </p>
                </div>
                <div class="grid md:grid-cols-3 gap-8 max-w-5xl mx-auto">
                    <!-- Plan Básico -->
                    <div
                        class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
                        <div class="text-center mb-6">
                            <h4 class="text-2xl font-bold text-gray-900 mb-2">Básico</h4>
                            <p class="text-gray-600">Para pequeños negocios</p>
                            <div class="mt-4">
                                <span class="text-5xl font-extrabold text-gray-900">$29</span>
                                <span class="text-gray-600">/mes</span>
                            </div>
                        </div>
                        <ul class="space-y-3 mb-8">
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                1 Punto de Venta
                            </li>
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Gestión de Inventario
                            </li>
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Reportes Básicos
                            </li>
                        </ul>
                        <NuxtLink to="/login"
                            class="block w-full text-center bg-gray-900 text-white font-bold py-3 px-6 rounded-lg hover:bg-gray-800 transition-colors">
                            Comenzar Prueba
                        </NuxtLink>
                    </div>

                    <!-- Plan Profesional (Destacado) -->
                    <div class="bg-gray-900 text-white p-1 rounded-xl shadow-2xl transform scale-105">
                        <div class="bg-white text-gray-900 p-8 rounded-xl h-full">
                            <div class="text-center mb-6">
                                <div
                                    class="bg-gray-900 text-white text-sm font-bold py-1 px-3 rounded-full inline-block mb-4">
                                    MÁS POPULAR
                                </div>
                                <h4 class="text-2xl font-bold text-gray-900 mb-2">Profesional</h4>
                                <p class="text-gray-600">Para negocios en crecimiento</p>
                                <div class="mt-4">
                                    <span class="text-5xl font-extrabold text-gray-900">$79</span>
                                    <span class="text-gray-600">/mes</span>
                                </div>
                            </div>
                            <ul class="space-y-3 mb-8">
                                <li class="flex items-center text-gray-600">
                                    <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M5 13l4 4L19 7"></path>
                                    </svg>
                                    Hasta 5 Puntos de Venta
                                </li>
                                <li class="flex items-center text-gray-600">
                                    <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M5 13l4 4L19 7"></path>
                                    </svg>
                                    Inventario Avanzado
                                </li>
                                <li class="flex items-center text-gray-600">
                                    <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M5 13l4 4L19 7"></path>
                                    </svg>
                                    CRM Completo
                                </li>
                                <li class="flex items-center text-gray-600">
                                    <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                        viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                            d="M5 13l4 4L19 7"></path>
                                    </svg>
                                    Analytics y Apps Móviles
                                </li>
                            </ul>
                            <NuxtLink to="/login"
                                class="block w-full text-center bg-gray-900 text-white font-bold py-3 px-6 rounded-lg hover:bg-gray-800 transition-colors">
                                Comenzar Prueba
                            </NuxtLink>
                        </div>
                    </div>

                    <!-- Plan Empresarial -->
                    <div
                        class="bg-white p-8 rounded-xl shadow-lg border border-gray-200 hover:shadow-xl transition-all">
                        <div class="text-center mb-6">
                            <h4 class="text-2xl font-bold text-gray-900 mb-2">Empresarial</h4>
                            <p class="text-gray-600">Para grandes operaciones</p>
                            <div class="mt-4">
                                <span class="text-5xl font-extrabold text-gray-900">$199</span>
                                <span class="text-gray-600">/mes</span>
                            </div>
                        </div>
                        <ul class="space-y-3 mb-8">
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Puntos de Venta Ilimitados
                            </li>
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Multi-sucursal Completo
                            </li>
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Soporte Prioritario
                            </li>
                            <li class="flex items-center text-gray-600">
                                <svg class="w-5 h-5 text-green-500 mr-3" fill="none" stroke="currentColor"
                                    viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                        d="M5 13l4 4L19 7"></path>
                                </svg>
                                Integraciones Personalizadas
                            </li>
                        </ul>
                        <button
                            class="block w-full text-center bg-gray-100 hover:bg-gray-200 text-gray-700 font-bold py-3 px-6 rounded-lg transition-colors">
                            Contactar Ventas
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Contacto para Demo -->
        <section id="contact" class="py-20 lg:py-32 bg-gray-900 text-white">
            <div class="container mx-auto px-6 text-center">
                <div class="max-w-3xl mx-auto">
                    <h3 class="text-4xl font-bold mb-6">¿Listo para Transformar tu Negocio?</h3>
                    <p class="text-xl text-gray-300 mb-8 leading-relaxed">
                        Únete a más de 1,200 negocios que confían en MatoShop para gestionar sus operaciones diarias.
                    </p>
                    <div class="grid md:grid-cols-3 gap-6 mb-12">
                        <div class="bg-gray-800 p-6 rounded-xl">
                            <div class="text-3xl mb-4">📞</div>
                            <h4 class="text-xl font-bold mb-2">Llamada Gratuita</h4>
                            <p class="text-gray-300 text-sm mb-4">Agenda una demo personalizada con nuestros expertos.
                            </p>
                            <a href="tel:+1234567890"
                                class="inline-block bg-gray-700 hover:bg-gray-600 text-white font-bold py-2 px-4 rounded-lg transition-colors text-sm">
                                +1 (234) 567-890
                            </a>
                        </div>
                        <div class="bg-gray-800 p-6 rounded-xl">
                            <div class="text-3xl mb-4">💬</div>
                            <h4 class="text-xl font-bold mb-2">Chat en Vivo</h4>
                            <p class="text-gray-300 text-sm mb-4">Resuelve tus dudas al instante con nuestro equipo.</p>
                            <button
                                class="inline-block bg-gray-700 hover:bg-gray-600 text-white font-bold py-2 px-4 rounded-lg transition-colors text-sm">
                                Iniciar Chat
                            </button>
                        </div>
                        <div class="bg-gray-800 p-6 rounded-xl">
                            <div class="text-3xl mb-4">📧</div>
                            <h4 class="text-xl font-bold mb-2">Email Directo</h4>
                            <p class="text-gray-300 text-sm mb-4">Envíanos tus preguntas y te respondemos en 24h.</p>
                            <a href="mailto:demo@matoshop.com"
                                class="inline-block bg-gray-700 hover:bg-gray-600 text-white font-bold py-2 px-4 rounded-lg transition-colors text-sm">
                                demo@matoshop.com
                            </a>
                        </div>
                    </div>
                    <div class="flex flex-col sm:flex-row justify-center gap-4">
                        <NuxtLink to="/login"
                            class="bg-white text-gray-900 font-bold py-4 px-8 rounded-lg hover:bg-gray-100 transition-all transform hover:scale-105">
                            🚀 Iniciar Prueba Gratuita
                        </NuxtLink>
                        <button
                            class="border-2 border-white text-white font-bold py-4 px-8 rounded-lg hover:bg-white/10 transition-all">
                            Agendar Demo
                        </button>
                    </div>
                    <p class="text-gray-400 text-sm mt-6">
                        Sin compromiso • 14 días gratis • Configuración en minutos • Soporte incluido
                    </p>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="bg-gray-100 text-gray-600 py-12">
            <div class="container mx-auto px-6">
                <div class="grid md:grid-cols-4 gap-8 mb-8">
                    <div>
                        <div class="flex items-center space-x-3 mb-4">
                            <div class="w-10 h-10 bg-gray-900 rounded-full flex items-center justify-center">
                                <span class="text-white font-bold">M</span>
                            </div>
                            <h4 class="text-xl font-bold text-gray-900">MatoShop</h4>
                        </div>
                        <p class="text-gray-600 text-sm leading-relaxed">
                            La plataforma POS que combina simplicidad y potencia para hacer crecer tu negocio.
                        </p>
                    </div>
                    <div>
                        <h5 class="text-gray-900 font-bold mb-4">Producto</h5>
                        <ul class="space-y-2 text-sm">
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Características</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Precios</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Integraciones</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">API</a></li>
                        </ul>
                    </div>
                    <div>
                        <h5 class="text-gray-900 font-bold mb-4">Soporte</h5>
                        <ul class="space-y-2 text-sm">
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Centro de Ayuda</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Documentación</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Comunidad</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Status</a></li>
                        </ul>
                    </div>
                    <div>
                        <h5 class="text-gray-900 font-bold mb-4">Empresa</h5>
                        <ul class="space-y-2 text-sm">
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Sobre Nosotros</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Blog</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Carreras</a></li>
                            <li><a href="#" class="hover:text-gray-900 transition-colors">Contacto</a></li>
                        </ul>
                    </div>
                </div>
                <div class="border-t border-gray-300 pt-8 flex flex-col md:flex-row justify-between items-center">
                    <p class="text-gray-500 text-sm">
                        © 2024 MatoShop. Todos los derechos reservados.
                    </p>
                    <div class="flex space-x-6 mt-4 md:mt-0">
                        <a href="#" class="text-gray-500 hover:text-gray-900 transition-colors text-sm">Privacidad</a>
                        <a href="#" class="text-gray-500 hover:text-gray-900 transition-colors text-sm">Términos</a>
                        <a href="#" class="text-gray-500 hover:text-gray-900 transition-colors text-sm">Cookies</a>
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