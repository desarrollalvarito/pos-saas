<template>
  <div class="space-y-6">

    <!-- Company Information -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200 mb-8">
      <div class="px-6 py-4 border-b border-gray-200">
        <h2 class="text-xl font-semibold text-gray-900">Información de la Empresa</h2>
      </div>
      <div class="p-6">
        <form @submit.prevent="updateCompany" class="space-y-6">
          <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Nombre de la Empresa *
              </label>
              <input v-model="companyForm.name" type="text" required
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="Nombre de tu empresa" />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Lema/Slogan
              </label>
              <input v-model="companyForm.slogan" type="text"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="Tu lema o slogan" />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Teléfono
              </label>
              <input v-model="companyForm.phone" type="tel"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="+1234567890" />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Email
              </label>
              <input v-model="companyForm.email" type="email"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="contacto@empresa.com" />
            </div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Dirección
              </label>
              <textarea v-model="companyForm.address" rows="3"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="Dirección completa de la empresa"></textarea>
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Sitio Web
              </label>
              <input v-model="companyForm.website" type="url"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="https://www.empresa.com" />
            </div>

            <div>
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Logo URL
              </label>
              <input v-model="companyForm.logo_url" type="url"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="https://..." />
            </div>

            <div class="md:col-span-2">
              <label class="block text-sm font-medium text-gray-700 mb-2">
                Descripción
              </label>
              <textarea v-model="companyForm.description" rows="4"
                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                placeholder="Describe tu empresa..."></textarea>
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

    <!-- Branches Management -->
    <div class="bg-white rounded-lg shadow-sm border border-gray-200">
      <div class="px-6 py-4 border-b border-gray-200 flex justify-between items-center">
        <h2 class="text-xl font-semibold text-gray-900">Sucursales</h2>
        <button @click="showBranchModal = true"
          class="px-4 py-2 bg-accent-500 text-white rounded-md hover:bg-accent-600 focus:outline-none focus:ring-2 focus:ring-accent-500">
          Agregar Sucursal
        </button>
      </div>
      <div class="p-6">
        <div v-if="branches.length === 0" class="text-center py-8">
          <p class="text-gray-500">No tienes sucursales registradas</p>
        </div>
        <div v-else class="space-y-4">
          <div v-for="branch in branches" :key="branch.id" class="border border-gray-200 rounded-lg p-4">
            <div class="flex justify-between items-start">
              <div>
                <h3 class="text-lg font-medium text-gray-900">{{ branch.name }}</h3>
                <p class="text-gray-600">{{ branch.address }}</p>
                <p class="text-sm text-gray-500">{{ branch.phone }} • {{ branch.email }}</p>
              </div>
              <div class="flex space-x-2">
                <button @click="editBranch(branch)"
                  class="px-3 py-1 text-sm bg-primary-100 text-primary-700 rounded hover:bg-primary-200">
                  Editar
                </button>
                <button @click="deleteBranch(branch.id)"
                  class="px-3 py-1 text-sm bg-red-100 text-red-700 rounded hover:bg-red-200">
                  Eliminar
                </button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Branch Modal -->
  <BaseModal :open="showBranchModal" @close="showBranchModal = false">
    <template #header>
      <h3 class="text-lg font-medium text-gray-900">
        {{ editingBranch ? 'Editar Sucursal' : 'Agregar Sucursal' }}
      </h3>
    </template>

    <form @submit.prevent="saveBranch" class="space-y-4">
      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Nombre de la Sucursal *
        </label>
        <input v-model="branchForm.name" type="text" required
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="Nombre de la sucursal" />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Dirección
        </label>
        <textarea v-model="branchForm.address" rows="3"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="Dirección de la sucursal"></textarea>
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Teléfono
        </label>
        <input v-model="branchForm.phone" type="tel"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="+1234567890" />
      </div>

      <div>
        <label class="block text-sm font-medium text-gray-700 mb-2">
          Email
        </label>
        <input v-model="branchForm.email" type="email"
          class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-primary-500 focus:border-transparent"
          placeholder="sucursal@empresa.com" />
      </div>

      <div class="flex justify-end space-x-3">
        <button type="button" @click="showBranchModal = false"
          class="px-4 py-2 text-gray-700 bg-gray-100 rounded-md hover:bg-gray-200">
          Cancelar
        </button>
        <button type="submit" :disabled="loading"
          class="px-4 py-2 bg-primary-600 text-white rounded-md hover:bg-primary-700 disabled:opacity-50">
          {{ loading ? 'Guardando...' : 'Guardar' }}
        </button>
      </div>
    </form>
  </BaseModal>
</template>

<script setup lang="ts">
definePageMeta({
  layout: 'admin'
})
import { ref, onMounted } from 'vue'
import { useSupabaseClient, useSupabaseUser } from '#imports'
import type { Database } from '~/types/database.types'

type Company = Database['public']['Tables']['companies']['Row']
type Branch = Database['public']['Tables']['branches']['Row']

const supabase = useSupabaseClient<Database>()
const user = useSupabaseUser()

const loading = ref(false)
const showBranchModal = ref(false)
const editingBranch = ref<Branch | null>(null)

const companyForm = ref({
  name: '',
  slogan: '',
  logo_url: '',
  description: '',
  address: '',
  phone: '',
  email: '',
  website: ''
})

const branchForm = ref({
  name: '',
  address: '',
  phone: '',
  email: ''
})

const company = ref<Company | null>(null)
const branches = ref<Branch[]>([])

// Load company and branches data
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

    // Load company data
    const { data: companyData, error: companyError } = await supabase
      .from('companies')
      .select('*')
      .eq('id', companyId)
      .single()

    if (companyError && companyError.code !== 'PGRST116') {
      throw companyError
    }

    company.value = companyData

    if (companyData) {
      companyForm.value = {
        name: companyData.name || '',
        slogan: companyData.slogan || '',
        logo_url: companyData.logo_url || '',
        description: companyData.description || '',
        address: companyData.address || '',
        phone: companyData.phone || '',
        email: companyData.email || '',
        website: companyData.website || ''
      }
    }

    // Load branches
    const { data: branchesData, error: branchesError } = await supabase
      .from('branches')
      .select('*')
      .eq('company_id', companyId)
      .order('name')

    if (branchesError) throw branchesError
    branches.value = branchesData || []

  } catch (error) {
    console.error('Error loading data:', error)
  }
}

// Update company
const updateCompany = async () => {
  if (!user.value || !company.value) return

  loading.value = true
  try {
    const { error } = await supabase
      .from('companies')
      .update(companyForm.value)
      .eq('id', company.value.id)

    if (error) throw error

    await loadData()
    // Show success message
  } catch (error) {
    console.error('Error updating company:', error)
  } finally {
    loading.value = false
  }
}

// Save branch
const saveBranch = async () => {
  if (!user.value) return

  loading.value = true
  try {
    const branchData = {
      ...branchForm.value,
      company_id: user.value.user_metadata?.company_id
    }

    if (editingBranch.value) {
      const { error } = await supabase
        .from('branches')
        .update(branchData)
        .eq('id', editingBranch.value.id)

      if (error) throw error
    } else {
      const { error } = await supabase
        .from('branches')
        .insert(branchData)

      if (error) throw error
    }

    showBranchModal.value = false
    editingBranch.value = null
    branchForm.value = { name: '', address: '', phone: '', email: '' }
    await loadData()
  } catch (error) {
    console.error('Error saving branch:', error)
  } finally {
    loading.value = false
  }
}

// Edit branch
const editBranch = (branch: Branch) => {
  editingBranch.value = branch
  branchForm.value = {
    name: branch.name,
    address: branch.address || '',
    phone: branch.phone || '',
    email: branch.email || ''
  }
  showBranchModal.value = true
}

// Delete branch
const deleteBranch = async (branchId: string) => {
  if (!confirm('¿Estás seguro de que quieres eliminar esta sucursal?')) return

  try {
    const { error } = await supabase
      .from('branches')
      .delete()
      .eq('id', branchId)

    if (error) throw error

    await loadData()
  } catch (error) {
    console.error('Error deleting branch:', error)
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