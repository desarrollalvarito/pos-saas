<template>
  <div class="space-y-6">

    <!-- Profile Information -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 mb-8">
      <div class="px-6 py-4 border-b border-gray-200">
        <h2 class="text-xl font-semibold text-gray-900">Información Personal</h2>
      </div>
      <div class="p-6">
        <form @submit.prevent="updateProfile" class="space-y-6">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Email *
              </label>
              <input v-model="profileForm.email" type="email" required :disabled="!canEditEmail"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent disabled:bg-gray-100"
                placeholder="tu@email.com" />
              <p v-if="!canEditEmail" class="text-xs text-gray-500 mt-1">
                El email no se puede cambiar desde aquí. Contacta al administrador.
              </p>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Rol
              </label>
              <input :value="getRoleLabel(userProfile?.user_role)" type="text" disabled
                class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100 text-gray-700" />
              <p class="text-xs text-gray-500 mt-1">
                Tu rol en el sistema
              </p>
            </div>

            <div v-if="userProfile?.company_id">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Empresa
              </label>
              <input :value="company?.name || 'Cargando...'" type="text" disabled
                class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100 text-gray-700" />
            </div>

            <div v-if="userProfile?.branch_id">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Sucursal
              </label>
              <input :value="branch?.name || 'Cargando...'" type="text" disabled
                class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100 text-gray-700" />
            </div>
          </div>

          <div class="flex justify-end">
            <button type="submit" :disabled="loading"
              class="px-6 py-2 bg-primary-600 text-white rounded-md hover:bg-primary-700 focus:outline-none focus:ring-2 focus:ring-primary-500 disabled:opacity-50">
              {{ loading ? 'Guardando...' : 'Guardar Cambios' }}
            </button>
          </div>
        </form>
      </div>
    </div>

    <!-- Security Section -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200">
      <div class="px-6 py-4 border-b border-gray-200">
        <h2 class="text-xl font-semibold text-gray-900">Seguridad</h2>
      </div>
      <div class="p-6">
        <div class="space-y-4">
          <div>
            <h3 class="text-lg font-medium text-gray-900 mb-2">Cambiar Contraseña</h3>
            <p class="text-gray-600 mb-4">
              Actualiza tu contraseña para mantener tu cuenta segura.
            </p>
            <button @click="showPasswordModal = true"
              class="px-4 py-2 bg-primary-600 text-white rounded-md hover:bg-primary-700 focus:outline-none focus:ring-2 focus:ring-primary-500">
              Cambiar Contraseña
            </button>
          </div>

          <div class="border-t border-gray-200 pt-4">
            <h3 class="text-lg font-medium text-red-900 mb-2">Zona de Peligro</h3>
            <p class="text-gray-600 mb-4">
              Acciones irreversibles para tu cuenta.
            </p>
            <button @click="confirmDeleteAccount"
              class="px-4 py-2 bg-red-600 text-white rounded-md hover:bg-red-700 focus:outline-none focus:ring-2 focus:ring-red-500">
              Eliminar Cuenta
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Password Change Modal -->
  <BaseModal :show="showPasswordModal" @close="showPasswordModal = false" title="Cambiar Contraseña">

    <form @submit.prevent="changePassword" class="space-y-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Contraseña Actual *
        </label>
        <input v-model="passwordForm.current" type="password" required
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="Ingresa tu contraseña actual" />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Nueva Contraseña *
        </label>
        <input v-model="passwordForm.new" type="password" required minlength="6"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="Ingresa tu nueva contraseña" />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Confirmar Nueva Contraseña *
        </label>
        <input v-model="passwordForm.confirm" type="password" required minlength="6"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="Confirma tu nueva contraseña" />
      </div>

      <div class="flex justify-end space-x-3">
        <button type="button" @click="showPasswordModal = false"
          class="px-4 py-2 text-gray-700 bg-gray-100 rounded-md hover:bg-gray-200">
          Cancelar
        </button>
        <button type="submit" :disabled="loading"
          class="px-4 py-2 bg-primary-600 text-white rounded-md hover:bg-primary-700 disabled:opacity-50">
          {{ loading ? 'Cambiando...' : 'Cambiar Contraseña' }}
        </button>
      </div>
    </form>
  </BaseModal>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'admin'
})
import { ref, onMounted, computed } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import type { Database } from '~/types/database.types'

type Company = Database['public']['Tables']['companies']['Row']
type Branch = Database['public']['Tables']['branches']['Row']
type Profile = Database['public']['Tables']['profiles']['Row']

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const loading = ref(false)
const showPasswordModal = ref(false)

const profileForm = ref({
  email: ''
})

const passwordForm = ref({
  current: '',
  new: '',
  confirm: ''
})

const company = ref<Company | null>(null)
const branch = ref<Branch | null>(null)
const userProfile = ref<Profile | null>(null)

// Get role label
const getRoleLabel = (role: string | undefined) => {
  if (!role) return 'Sin rol asignado'

  const labels = {
    company_admin: 'Administrador de Empresa',
    branch_manager: 'Gerente de Sucursal',
    employee: 'Empleado',
    client: 'Cliente'
  }
  return labels[role as keyof typeof labels] || role
}

// Check if user can edit email
const canEditEmail = computed(() => {
  const role = userProfile.value?.user_role
  return role === 'company_admin' // Only company admins can change emails
})

// Load user data
const loadUserData = async () => {
  if (!user.value) return

  // Load user profile
  const { data: profileData, error: profileError } = await supabase
    .from('profiles')
    .select('*')
    .eq('id', user.value.sub)
    .single()

  if (!profileError && profileData) {
    userProfile.value = profileData
  }

  // Load company data if user has company_id in profile
  if (userProfile.value?.company_id) {
    const { data: companyData, error: companyError } = await supabase
      .from('companies')
      .select('*')
      .eq('id', userProfile.value.company_id)
      .single()

    if (!companyError) {
      company.value = companyData
    }
  }

  // Load branch data if user has branch_id in profile
  if (userProfile.value?.branch_id) {
    const { data: branchData, error: branchError } = await supabase
      .from('branches')
      .select('*')
      .eq('id', userProfile.value.branch_id)
      .single()

    if (!branchError) {
      branch.value = branchData
    }
  }

  // Set form data
  profileForm.value.email = user.value.email || ''
}

// Update profile
const updateProfile = async () => {
  if (!user.value) return

  loading.value = true
  try {
    // For now, only email updates are supported for company admins
    if (canEditEmail.value && profileForm.value.email !== user.value.email) {
      const { error } = await supabase.auth.updateUser({
        email: profileForm.value.email
      })

      if (error) throw error

      alert('Email actualizado. Revisa tu bandeja de entrada para confirmar el cambio.')
    }

    await loadUserData()
  } catch (error: any) {
    console.error('Error updating profile:', error)
    alert('Error al actualizar el perfil: ' + error.message)
  } finally {
    loading.value = false
  }
}

// Change password
const changePassword = async () => {
  if (passwordForm.value.new !== passwordForm.value.confirm) {
    alert('Las contraseñas no coinciden')
    return
  }

  if (passwordForm.value.new.length < 6) {
    alert('La contraseña debe tener al menos 6 caracteres')
    return
  }

  loading.value = true
  try {
    // First, re-authenticate with current password to ensure session is fresh
    const { error: authError } = await supabase.auth.signInWithPassword({
      email: user.value!.email!,
      password: passwordForm.value.current
    })

    if (authError) {
      throw new Error('Contraseña actual incorrecta')
    }

    // Now update the password
    const { error } = await supabase.auth.updateUser({
      password: passwordForm.value.new
    })

    if (error) throw error

    alert('Contraseña cambiada exitosamente')
    showPasswordModal.value = false
    passwordForm.value = { current: '', new: '', confirm: '' }
  } catch (error: any) {
    console.error('Error changing password:', error)
    alert('Error al cambiar la contraseña: ' + error.message)
  } finally {
    loading.value = false
  }
}

// Confirm account deletion
const confirmDeleteAccount = async () => {
  if (!confirm('¿Estás seguro de que quieres eliminar tu cuenta? Esta acción no se puede deshacer.')) {
    return
  }

  if (!confirm('Esta es tu última oportunidad. ¿Realmente quieres eliminar tu cuenta permanentemente?')) {
    return
  }

  try {
    // Note: Account deletion might need to be handled differently based on your auth setup
    const { error } = await supabase.auth.admin.deleteUser(user.value!.id)

    if (error) throw error

    alert('Cuenta eliminada exitosamente')
    await supabase.auth.signOut()
  } catch (error: any) {
    console.error('Error deleting account:', error)
    alert('Error al eliminar la cuenta. Contacta al soporte.')
  }
}

// Handle logout
const handleLogout = async () => {
  await supabase.auth.signOut()
  navigateTo('/login')
}

onMounted(() => {
  loadUserData()
})
</script>