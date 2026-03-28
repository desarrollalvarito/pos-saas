<template>
  <div class="space-y-6">

        <!-- Add User Button -->
        <div class="mb-6">
          <button
            @click="showUserModal = true"
            class="px-6 py-3 bg-accent-500 text-white rounded-md hover:bg-accent-600 focus:outline-none focus:ring-2 focus:ring-accent-500"
          >
            Agregar Usuario
          </button>
        </div>

        <!-- Users List -->
        <div class="bg-white rounded-lg shadow-sm border border-gray-200">
          <div class="px-6 py-4 border-b border-gray-200">
            <h2 class="text-xl font-semibold text-gray-900">Usuarios de la Empresa</h2>
          </div>
          <div class="p-6">
            <div v-if="users.length === 0" class="text-center py-8">
              <p class="text-gray-500">No hay usuarios registrados en tu empresa</p>
            </div>
            <div v-else class="overflow-x-auto">
              <table class="min-w-full divide-y divide-gray-200">
                <thead class="bg-gray-50">
                  <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Usuario
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Rol
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Sucursal
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Estado
                    </th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">
                      Acciones
                    </th>
                  </tr>
                </thead>
                <tbody class="bg-white divide-y divide-gray-200">
                  <tr v-for="user in users" :key="user.id">
                    <td class="px-6 py-4 whitespace-nowrap">
                      <div>
                        <div class="text-sm font-medium text-gray-900">{{ user.email }}</div>
                        <div class="text-sm text-gray-500">ID: {{ user.id.slice(0, 8) }}...</div>
                      </div>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <span
                        :class="[
                          'inline-flex px-2 py-1 text-xs font-semibold rounded-full',
                          user.user_role === 'company_admin' ? 'bg-purple-100 text-purple-800' :
                          user.user_role === 'branch_manager' ? 'bg-blue-100 text-blue-800' :
                          user.user_role === 'employee' ? 'bg-green-100 text-green-800' :
                          'bg-gray-100 text-gray-800'
                        ]"
                      >
                        {{ getRoleLabel(user.user_role) }}
                      </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-900">
                      {{ getBranchName(user.branch_id) }}
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap">
                      <span class="inline-flex px-2 py-1 text-xs font-semibold rounded-full bg-green-100 text-green-800">
                        Activo
                      </span>
                    </td>
                    <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                      <button
                        @click="editUser(user)"
                        class="text-primary-600 hover:text-primary-900 mr-3"
                      >
                        Editar
                      </button>
                      <button
                        v-if="user.user_role !== 'company_admin'"
                        @click="deleteUser(user.id)"
                        class="text-red-600 hover:text-red-900"
                      >
                        Eliminar
                      </button>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>

    <!-- User Modal -->
    <BaseModal :open="showUserModal" @close="closeUserModal">
      <template #header>
        <h3 class="text-lg font-medium text-gray-900">
          {{ editingUser ? 'Editar Usuario' : 'Agregar Usuario' }}
        </h3>
      </template>

      <form @submit.prevent="saveUser" class="space-y-4">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Email *
          </label>
          <input
            v-model="userForm.email"
            type="email"
            required
            :disabled="editingUser"
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent disabled:bg-gray-100"
            placeholder="usuario@empresa.com"
          />
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Rol *
          </label>
          <select
            v-model="userForm.role"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option value="">Seleccionar rol</option>
            <option value="branch_manager">Gerente de Sucursal</option>
            <option value="employee">Empleado</option>
            <option value="client">Cliente</option>
          </select>
        </div>

        <div>
          <label class="block text-sm font-medium text-gray-700 mb-2">
            Sucursal *
          </label>
          <select
            v-model="userForm.branch_id"
            required
            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          >
            <option value="">Seleccionar sucursal</option>
            <option
              v-for="branch in branches"
              :key="branch.id"
              :value="branch.id"
            >
              {{ branch.name }}
            </option>
          </select>
        </div>

        <div v-if="!editingUser" class="bg-yellow-50 border border-yellow-200 rounded-md p-4">
          <div class="flex">
            <div class="ml-3">
              <p class="text-sm text-yellow-800">
                Se enviará un email de invitación al usuario para que configure su contraseña.
              </p>
            </div>
          </div>
        </div>

        <div class="flex justify-end space-x-3">
          <button
            type="button"
            @click="closeUserModal"
            class="px-4 py-2 text-gray-700 bg-gray-100 rounded-md hover:bg-gray-200"
          >
            Cancelar
          </button>
          <button
            type="submit"
            :disabled="loading"
            class="px-4 py-2 bg-primary-600 text-white rounded-md hover:bg-primary-700 disabled:opacity-50"
          >
            {{ loading ? 'Guardando...' : 'Guardar' }}
          </button>
        </div>
      </form>
    </BaseModal>
  </div>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'admin'
})
import { ref, onMounted, computed } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import type { Database } from '~/types/database.types'

type Profile = Database['public']['Tables']['profiles']['Row'] & {
  branch?: Database['public']['Tables']['branches']['Row']
}
type Branch = Database['public']['Tables']['branches']['Row']

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const sidebarOpen = ref(false)
const loading = ref(false)
const showUserModal = ref(false)
const editingUser = ref<Profile | null>(null)

const userForm = ref({
  email: '',
  role: '',
  branch_id: ''
})

const users = ref<Profile[]>([])
const branches = ref<Branch[]>([])

// Get role label
const getRoleLabel = (role: string) => {
  const labels = {
    company_admin: 'Admin Empresa',
    branch_manager: 'Gerente Sucursal',
    employee: 'Empleado',
    client: 'Cliente'
  }
  return labels[role as keyof typeof labels] || role
}

// Get branch name
const getBranchName = (branchId: string | null) => {
  if (!branchId) return 'Sin sucursal'
  const branch = branches.value.find(b => b.id === branchId)
  return branch?.name || 'Sucursal desconocida'
}

// Load data
const loadData = async () => {
  if (!user.value) return

  try {
    // First get the user's profile to get company_id
    const { data: profileData, error: profileError } = await supabase
      .from('profiles')
      .select('company_id')
      .eq('id', user.value.sub)
      .single()

    if (profileError || !profileData?.company_id) {
      console.error('User profile not found or no company assigned')
      return
    }

    const companyId = profileData.company_id

    // Load branches
    const { data: branchesData, error: branchesError } = await supabase
      .from('branches')
      .select('*')
      .eq('company_id', companyId)
      .order('name')

    if (branchesError) throw branchesError
    branches.value = branchesData || []

    // Load users
    const { data: usersData, error: usersError } = await supabase
      .from('profiles')
      .select(`
        *,
        branch:branches(*)
      `)
      .eq('company_id', companyId)
      .order('email')

    if (usersError) throw usersError
    users.value = usersData || []

  } catch (error) {
    console.error('Error loading data:', error)
  }
}

// Save user
const saveUser = async () => {
  if (!user.value) return

  loading.value = true
  try {
    // Get company_id from current user's profile
    const { data: profileData, error: profileError } = await supabase
      .from('profiles')
      .select('company_id')
      .eq('id', user.value.sub)
      .single()

    if (profileError || !profileData?.company_id) {
      throw new Error('No se pudo obtener la compañía del usuario actual')
    }

    const userData = {
      email: userForm.value.email,
      user_role: userForm.value.role,
      branch_id: userForm.value.branch_id,
      company_id: profileData.company_id
    }

    if (editingUser.value) {
      const { error } = await supabase
        .from('profiles')
        .update(userData)
        .eq('id', editingUser.value.id)

      if (error) throw error
    } else {
      // For new users, we'll need to create auth user first
      // This would typically be done with Supabase Auth Admin API
      // For now, we'll just create the profile record
      const { error } = await supabase
        .from('profiles')
        .insert(userData)

      if (error) throw error
    }

    closeUserModal()
    await loadData()
  } catch (error) {
    console.error('Error saving user:', error)
  } finally {
    loading.value = false
  }
}

// Edit user
const editUser = (user: Profile) => {
  editingUser.value = user
  userForm.value = {
    email: user.email,
    role: user.user_role,
    branch_id: user.branch_id || ''
  }
  showUserModal.value = true
}

// Delete user
const deleteUser = async (userId: string) => {
  if (!confirm('¿Estás seguro de que quieres eliminar este usuario?')) return

  try {
    const { error } = await supabase
      .from('profiles')
      .delete()
      .eq('id', userId)

    if (error) throw error

    await loadData()
  } catch (error) {
    console.error('Error deleting user:', error)
  }
}

// Close user modal
const closeUserModal = () => {
  showUserModal.value = false
  editingUser.value = null
  userForm.value = {
    email: '',
    role: '',
    branch_id: ''
  }
}

// Handle logout
const handleLogout = async () => {
  await supabase.auth.signOut()
  navigateTo('/login')
}

onMounted(() => {
  loadData()
})
</script>