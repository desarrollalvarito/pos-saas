<template>
  <aside class="w-64 bg-white border-r border-gray-200 shadow-sm">
    <div class="p-6">
      <h2 class="text-2xl font-bold text-gray-900">{{ title }}</h2>
      <p class="text-xs text-gray-500 mt-1">{{ user?.email }}</p>
    </div>
    <nav class="mt-6 space-y-1 px-3">
      <NuxtLink
        v-for="item in navigation"
        :key="item.path"
        :to="item.path"
        :class="[
          'flex items-center px-4 py-3 rounded-lg transition-colors',
          $route.path === item.path
            ? 'bg-primary-100 text-primary-700 font-medium'
            : 'hover:bg-gray-100 text-gray-700'
        ]"
      >
        <component :is="item.icon" class="w-5 h-5 mr-3" />
        {{ item.label }}
      </NuxtLink>
    </nav>
    <div class="absolute bottom-6 left-6 right-6">
      <button
        @click="$emit('logout')"
        class="w-full flex items-center justify-center px-4 py-2 bg-red-50 text-red-600 rounded-lg hover:bg-red-100 font-medium transition-colors"
      >
        <svg class="w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 16l4-4m0 0l-4-4m4 4H7m6 4v1a3 3 0 01-3 3H6a3 3 0 01-3-3V7a3 3 0 013-3h4a3 3 0 013 3v1"></path>
        </svg>
        Cerrar Sesión
      </button>
    </div>
  </aside>
</template>

<script>
const HomeIcon = () => h('svg', {
  class: 'w-5 h-5',
  fill: 'none',
  stroke: 'currentColor',
  viewBox: '0 0 24 24'
}, [
  h('path', {
    'stroke-linecap': 'round',
    'stroke-linejoin': 'round',
    'stroke-width': '2',
    d: 'M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6'
  })
])

const CalendarIcon = () => h('svg', {
  class: 'w-5 h-5',
  fill: 'none',
  stroke: 'currentColor',
  viewBox: '0 0 24 24'
}, [
  h('path', {
    'stroke-linecap': 'round',
    'stroke-linejoin': 'round',
    'stroke-width': '2',
    d: 'M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z'
  })
])

const ShoppingBagIcon = () => h('svg', {
  class: 'w-5 h-5',
  fill: 'none',
  stroke: 'currentColor',
  viewBox: '0 0 24 24'
}, [
  h('path', {
    'stroke-linecap': 'round',
    'stroke-linejoin': 'round',
    'stroke-width': '2',
    d: 'M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z'
  })
])

export default {
  props: {
    title: {
      type: String,
      default: 'Mi Portal'
    },
    user: {
      type: Object,
      default: null
    },
    navigation: {
      type: Array,
      default: () => [
        {
          path: '/client',
          label: 'Dashboard',
          icon: HomeIcon
        },
        {
          path: '/client/bookings',
          label: 'Mis Citas',
          icon: CalendarIcon
        },
        {
          path: '/client/purchases',
          label: 'Mis Compras',
          icon: ShoppingBagIcon
        }
      ]
    }
  }
}
</script>

<script setup>
defineEmits(['logout'])
</script>