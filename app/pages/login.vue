<template>
  <div class="min-h-screen bg-[#050505] flex items-center justify-center p-6">
    <div class="w-full max-w-md space-y-8">
      
      <div class="text-center">
        <h1 class="text-4xl font-black text-white uppercase italic italic">
          Join the <span class="text-amber-500">Club</span>
        </h1>
        <p class="mt-3 text-neutral-500 text-sm tracking-widest uppercase">Acceso exclusivo para clientes y staff</p>
      </div>

      <div class="bg-neutral-900/50 border border-neutral-800 p-8 rounded-[2rem] backdrop-blur-xl">
        
        <button 
          @click="loginWithGoogle"
          class="w-full flex items-center justify-center gap-3 bg-white hover:bg-neutral-200 text-black font-bold py-4 rounded-xl transition-all mb-8"
        >
          <img src="https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg" class="w-5 h-5" alt="Google">
          Continuar con Google
        </button>

        <div class="relative mb-8">
          <div class="absolute inset-0 flex items-center"><div class="w-full border-t border-neutral-800"></div></div>
          <div class="relative flex justify-center text-xs uppercase"><span class="bg-neutral-900 px-4 text-neutral-500 tracking-widest">O con tu email</span></div>
        </div>

        <form @submit.prevent="handleEmailLogin" class="space-y-4">
          <div class="space-y-2">
            <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-2">Email</label>
            <input v-model="email" type="email" placeholder="tu@email.com" class="w-full bg-black border border-neutral-800 p-4 rounded-xl text-white focus:border-amber-500 outline-none transition-all" required />
          </div>
          
          <div class="space-y-2">
            <label class="text-[10px] uppercase tracking-widest text-neutral-400 ml-2">Contraseña</label>
            <input v-model="password" type="password" placeholder="••••••••" class="w-full bg-black border border-neutral-800 p-4 rounded-xl text-white focus:border-amber-500 outline-none transition-all" required />
          </div>

          <button type="submit" :disabled="loading" class="w-full bg-neutral-800 hover:bg-neutral-700 text-white font-bold py-4 rounded-xl transition-all flex items-center justify-center gap-2">
            {{ loading ? 'Iniciando...' : 'Entrar' }}
          </button>
        </form>

        <p class="mt-8 text-center text-xs text-neutral-500 uppercase tracking-widest">
          ¿No tienes cuenta? <a href="#" @click.prevent="isRegister = !isRegister" class="text-amber-500 hover:underline">Regístrate gratis</a>
        </p>
      </div>
    </div>
  </div>
</template>

<script setup>
const supabase = useSupabaseClient()
const user = useSupabaseUser()
const email = ref('')
const password = ref('')
const loading = ref(false)
const isRegister = ref(false)

// Si ya esta logeado, redirige al admin
if (user.value) {
  navigateTo('/admin')
}

// Login con Google
const loginWithGoogle = async () => {
  const { error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: {
      redirectTo: window.location.origin + '/admin'
    }
  })
  if (error) alert(error.message)
}

// Login/Registro con Email
const handleEmailLogin = async () => {
  loading.value = true
  let result
  
  if (isRegister.value) {
    result = await supabase.auth.signUp({ email: email.value, password: password.value })
  } else {
    result = await supabase.auth.signInWithPassword({ email: email.value, password: password.value })
  }

  if (result.error) {
    alert(result.error.message)
  } else {
    navigateTo('/admin')
  }
  loading.value = false
}
</script>