<script setup lang="ts">
interface Profile {
  user_role: string
}

const user = useSupabaseUser()
const supabase = useSupabaseClient()
const { data, error } = user.value?.sub
  ? await supabase
        .from('profiles')
        .select('user_role')
        .eq('id', user.value.sub)
        .single<Profile>()
  : { data: null as Profile | null, error: null }

watch(user, () => {
  if (user.value) {
    if (data?.user_role === 'admin') {
      navigateTo('/admin')
    } else if (data?.user_role === 'client') {
      navigateTo('/client')
    } else if (data?.user_role === 'employee') {
      navigateTo('/employee')
    }
  }
}, { immediate: true })
</script>

<template>
  <div>Waiting for login...</div>
</template>