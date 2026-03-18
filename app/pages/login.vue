<template>
  <div class="min-h-screen bg-neutral-900 flex items-center justify-center p-6">
    <div class="bg-neutral-800 p-8 rounded-2xl shadow-xl w-full max-w-md border border-neutral-700">
      <h1 class="text-2xl font-bold text-white mb-6 text-center">Acceso Administrador</h1>
      
      <form @submit.prevent="handleLogin" class="space-y-4">
        <div>
          <label class="block text-sm font-medium text-neutral-400 mb-1">Email</label>
          <input v-model="email" type="email" class="w-full p-3 rounded-lg bg-neutral-900 text-white border border-neutral-700 focus:border-amber-500 outline-none" required />
        </div>
        <div>
          <label class="block text-sm font-medium text-neutral-400 mb-1">Contraseña</label>
          <input v-model="password" type="password" class="w-full p-3 rounded-lg bg-neutral-900 text-white border border-neutral-700 focus:border-amber-500 outline-none" required />
        </div>
        
        <button type="submit" :disabled="loading" class="w-full py-3 bg-amber-600 hover:bg-amber-700 text-white font-bold rounded-lg transition-colors disabled:opacity-50">
          {{ loading ? 'Cargando...' : 'Entrar' }}
        </button>
      </form>
    </div>
  </div>
</template>

<script setup>
const supabase = useSupabaseClient()
const email = ref('')
const password = ref('')
const loading = ref(false)

const handleLogin = async () => {
  loading.value = true
  const { error } = await supabase.auth.signInWithPassword({
    email: email.value,
    password: password.value
  })

  if (error) {
    alert('Error: ' + error.message)
  } else {
    navigateTo('/dashboard')
  }
  loading.value = false
}
</script>