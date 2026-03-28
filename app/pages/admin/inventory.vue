<template>
  <div class="space-y-6">
    <!-- Tabs -->
    <div class="flex flex-col md:flex-row items-center justify-between gap-3">
      <div class="flex rounded-xl bg-slate-100 p-1">
        <button
          :class="['px-4 py-2 rounded-lg font-semibold transition', activeTab === 'products' ? 'bg-white text-primary-700 shadow' : 'text-slate-600 hover:text-slate-800']"
          @click="activeTab = 'products'"
        >
          Productos
        </button>
        <button
          :class="['px-4 py-2 rounded-lg font-semibold transition', activeTab === 'services' ? 'bg-white text-primary-700 shadow' : 'text-slate-600 hover:text-slate-800']"
          @click="activeTab = 'services'"
        >
          Servicios
        </button>
      </div>
      <div class="w-full md:w-96">
        <div class="relative">
          <svg class="absolute left-3 top-3 w-5 h-5 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
          </svg>
          <input
            v-model="searchQuery"
            type="text"
            :placeholder="activeTab === 'products' ? 'Buscar productos...' : 'Buscar servicios...'"
            class="w-full pl-10 pr-4 py-2.5 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent transition-all placeholder-slate-400"
          >
        </div>
      </div>
      <button
        @click="activeTab === 'products' ? openModal() : openServiceModal()"
        class="w-full md:w-auto px-6 py-2.5 rounded-lg font-semibold text-white bg-primary-600 hover:bg-primary-700 transition-colors shadow-md flex items-center justify-center gap-2"
      >
        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 6v6m0 0v6m0-6h6m-6 0H6"></path>
        </svg>
        {{ activeTab === 'products' ? 'Agregar Producto' : 'Agregar Servicio' }}
      </button>
    </div>

    <!-- Selección de Sucursal -->
    <div class="mb-4">
      <label class="block text-sm font-medium text-slate-700 mb-2">Sucursal</label>
      <select
        v-model="selectedBranchId"
        class="w-72 px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent"
        @change="onBranchChange"
      >
        <option value="" disabled>Selecciona una sucursal</option>
        <option v-for="branch in branches" :key="branch.id" :value="branch.id">
          {{ branch.name }}
        </option>
      </select>
    </div>

    <!-- Stats Cards (optional) -->
    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
      <AdminStatsCard
        v-if="activeTab === 'products'"
        label="Total de Productos"
        :value="String(products.length)"
        variant="primary"
      />
      <AdminStatsCard
        v-if="activeTab === 'products'"
        label="Stock Total"
        :value="String(totalStock)"
        variant="success"
      />
      <AdminStatsCard
        v-if="activeTab === 'products'"
        label="Valor Inventario"
        :value="`$${totalValue.toFixed(2)}`"
        variant="accent"
      />

      <AdminStatsCard
        v-if="activeTab === 'services'"
        label="Total de Servicios"
        :value="String(services.length)"
        variant="primary"
      />
      <AdminStatsCard
        v-if="activeTab === 'services'"
        label="Servicios Activos"
        :value="String(activeServicesCount)"
        variant="success"
      />
      <AdminStatsCard
        v-if="activeTab === 'services'"
        label="Servicios Inactivos"
        :value="String(inactiveServicesCount)"
        variant="danger"
      />
    </div>

    <!-- List -->
    <ProductList v-if="activeTab === 'products'" :products="filteredProducts" @updateStock="handleUpdateStock" @edit="openModal" />
    <ServiceList v-if="activeTab === 'services'" :services="filteredServices" @edit="openServiceModal" @toggleActive="handleToggleServiceActive" />

    <!-- Modal -->
    <BaseModal :show="showModal" :title="modalTitle" @close="closeModal">
      <ProductForm
        v-if="activeTab === 'products'"
        :initial-data="editingProduct"
        :loading="loading"
        @submit="handleSaveProduct"
        @close="closeModal"
        @image-selected="setSelectedImage"
      />
      <ServiceForm
        v-if="activeTab === 'services'"
        :initial-data="editingService"
        :loading="loading"
        @submit="handleSaveService"
        @close="closeModal"
        @image-selected="setSelectedImage"
      />
    </BaseModal>

    <!-- Toast -->
    <Toast ref="toast" />
  </div>
</template>

<script setup>
import { ref, onMounted, computed } from 'vue';
import ProductList from '~/components/inventory/ProductList.vue';
import ProductForm from '~/components/inventory/ProductForm.vue';
import ServiceList from '~/components/inventory/ServiceList.vue';
import ServiceForm from '~/components/inventory/ServiceForm.vue';
import BaseModal from '~/components/BaseModal.vue';
import Toast from '~/components/Toast.vue';
import AdminStatsCard from '~/components/admin/StatsCard.vue';

const client = useSupabaseClient();
const user = useSupabaseUser();

const activeTab = ref('products');
const products = ref([]);
const services = ref([]);
const loading = ref(false);
const showModal = ref(false);
const branches = ref([]);
const selectedBranchId = ref(null);
const userRole = ref('');
const companyId = ref(null);
const selectedImageFile = ref(null);
const editingProduct = ref(null);
const editingService = ref(null);
const searchQuery = ref('');
const toast = ref(null);
const userBranchId = ref(null);

const modalTitle = computed(() => {
  if (activeTab.value === 'products') {
    return editingProduct.value ? 'Editar Producto' : 'Agregar Nuevo Producto';
  }
  if (activeTab.value === 'services') {
    return editingService.value ? 'Editar Servicio' : 'Agregar Nuevo Servicio';
  }
  return 'Administrar Inventario';
});

const totalStock = computed(() => {
  return products.value.reduce((sum, p) => sum + (p.stock_quantity || 0), 0)
})

const totalValue = computed(() => {
  return products.value.reduce((sum, p) => sum + ((p.price || 0) * (p.stock_quantity || 0)), 0)
})

const activeServicesCount = computed(() => services.value.filter((s) => s.is_active).length)
const inactiveServicesCount = computed(() => services.value.filter((s) => !s.is_active).length)

const filteredProducts = computed(() => {
  if (!products.value) return []
  return products.value.filter(product => 
    (product.name || '').toLowerCase().includes(searchQuery.value.toLowerCase()) ||
    (product.brand || '').toLowerCase().includes(searchQuery.value.toLowerCase())
  )
})

const filteredServices = computed(() => {
  if (!services.value) return []
  return services.value.filter(service =>
    service.name.toLowerCase().includes(searchQuery.value.toLowerCase())
  )
})

// --- Data Fetching ---
const loadUserBranch = async () => {
  if (!user.value) return

  const { data: profileData, error: profileError } = await client
    .from('profiles')
    .select('company_id, user_role')
    .eq('id', user.value.sub)
    .single()

  if (profileError || !profileData?.company_id || !profileData?.user_role) {
    console.error('Profile incomplete:', profileError, profileData)
    return
  }

  userRole.value = profileData.user_role
  companyId.value = profileData.company_id

  if (userRole.value === 'admin') {
    const { data: branchData, error: branchesError } = await client
      .from('branches')
      .select('*')
      .eq('company_id', profileData.company_id)
      .order('name')

    if (branchesError) {
      console.error('Error loading branches for admin:', branchesError)
    } else {
      branches.value = branchData || []
      selectedBranchId.value = branches.value[0]?.id || null
    }
  }

  if (userRole.value === 'employee') {
    const { data: assignedBranches, error: ebError } = await client
      .from('employee_branches')
      .select('branch_id (id, name)')
      .eq('profile_id', user.value.sub)
      .eq('is_active', true)

    if (ebError) {
      console.error('Error loading employee branches:', ebError)
    } else {
      branches.value = (assignedBranches || []).map((item) => item.branch_id)
      selectedBranchId.value = branches.value[0]?.id || null
    }
  }

  if (selectedBranchId.value) {
    userBranchId.value = selectedBranchId.value
  }
}


const fetchProducts = async () => {
  if (!selectedBranchId.value) return

  const { data, error } = await client
    .from('products')
    .select('*')
    .eq('branch_id', selectedBranchId.value)
    .order('name')

  if (error) {
    console.error('Error fetching products:', error)
  } else {
    products.value = data || []
  }
}

const fetchServices = async () => {
  if (!selectedBranchId.value) return

  // obtener servicios globales y locales de la sucursal
  const { data: allServices, error: servicesError } = await client
    .from('services')
    .select('*')
    .eq('company_id', companyId.value)
    .order('name')

  if (servicesError) {
    console.error('Error fetching services:', servicesError)
    services.value = []
    return
  }

  const localFilter = allServices.filter((service) => {
    if (service.is_global) return true
    return false
  })

  const { data: serviceBranches, error: sbError } = await client
    .from('service_branches')
    .select('service_id')
    .eq('branch_id', selectedBranchId.value)

  if (sbError) {
    console.error('Error fetching service branches:', sbError)
  }

  const allowedServiceIds = new Set((serviceBranches || []).map((item) => item.service_id))
  services.value = allServices.filter((service) => service.is_global || allowedServiceIds.has(service.id))
  
  // Dejarlo con estado ordenado
  services.value = services.value.sort((a, b) => a.name.localeCompare(b.name))
}

const onBranchChange = async () => {
  if (!selectedBranchId.value) return
  userBranchId.value = selectedBranchId.value
  await fetchProducts()
  await fetchServices()
}

onMounted(async () => {
  await loadUserBranch()
  await fetchProducts()
  await fetchServices()
})

// --- Modal Handling ---
const openModal = (product = null) => {
  activeTab.value = 'products'
  editingProduct.value = product ? { ...product } : { name: '', brand: '', price: null, stock_quantity: null, image_url: '' };
  editingService.value = null;
  selectedImageFile.value = null;
  showModal.value = true;
};

const openServiceModal = (service = null) => {
  activeTab.value = 'services'
  editingService.value = service ? { ...service } : { name: '', duration_minutes: null, price: null, is_active: true };
  editingProduct.value = null;
  selectedImageFile.value = null;
  showModal.value = true;
};

const closeModal = () => {
  showModal.value = false;
  editingProduct.value = null;
  editingService.value = null;
};

// --- Image Handling ---
const setSelectedImage = (file) => {
  selectedImageFile.value = file;
};

const uploadImage = async (file) => {
  if (!file) return null;

  const userId = user.value?.id || user.value?.sub;
  if (!userId) {
    console.error('No user id available for image upload');
    return null;
  }

  if (!file.type.startsWith('image/')) {
    console.error('Solo se permiten archivos de imagen');
    return null;
  }

  const fileExt = file.name.split('.').pop();
  const safeFileName = encodeURIComponent(file.name.replace(/\s+/g, '-'));
  const filePath = `${userId}/${Date.now()}-${safeFileName}`;

  // Usa el bucket 'assets' y la carpeta 'products'
  const assetPath = `products/${filePath}`
  const { error: uploadError } = await client.storage.from('assets').upload(assetPath, file, {
    cacheControl: '3600',
    upsert: false,
  });

  if (uploadError) {
    console.error('Upload Error:', uploadError);
    return null;
  }

  // Intentamos usar URL pública, si no existe, generamos signedUrl
  const { data: publicData, error: publicError } = client.storage.from('assets').getPublicUrl(assetPath);
  if (publicError) {
    console.warn('No public URL available, intentando URL con firma', publicError);
  }

  let imageUrl = publicData?.publicUrl;

  if (!imageUrl) {
    const { data: signedData, error: signedError } = await client.storage.from('assets').createSignedUrl(assetPath, 60 * 60);
    if (signedError) {
      console.error('Error creando signed URL:', signedError);
      return null;
    }
    imageUrl = signedData?.signedUrl;
  }

  return imageUrl;
};


// --- CRUD Operations ---
const handleSaveProduct = async (productData) => {
  loading.value = true;
  let imageUrl = productData.image_url;

  if (selectedImageFile.value) {
    imageUrl = await uploadImage(selectedImageFile.value);
    selectedImageFile.value = null; // limpiar estado después de subir
  }

  const branchId = userBranchId.value;
  if (!branchId) {
    toast.value.showToast('Error: No se pudo determinar la sucursal', 'error');
    loading.value = false;
    return;
  }

  const dataToSave = {
    ...productData,
    company_id: companyId.value,
    branch_id: branchId,
    profile_id: user.value?.sub,
    image_url: imageUrl,
    tax_rate_id: productData.tax_rate_id || null
  };

  try {
    if (editingProduct.value && editingProduct.value.id) {
      // Update existing product
      const { error } = await client.from('products').update(dataToSave).eq('id', editingProduct.value.id);
      if (error) throw error;
      toast.value.showToast('Producto actualizado exitosamente');
    } else {
      // Insert new product
      const { error } = await client.from('products').insert([dataToSave]);
      if (error) throw error;
      toast.value.showToast('Producto agregado exitosamente');
    }
    await fetchProducts();
    closeModal();
  } catch (error) {
    console.error('Error saving product:', error);
    toast.value.showToast('Error al guardar el producto', 'error');
  } finally {
    loading.value = false;
  }
};

const handleSaveService = async (serviceData) => {
  loading.value = true;
  const branchId = selectedBranchId.value;
  if (!branchId) {
    toast.value.showToast('Error: No se pudo determinar la sucursal', 'error');
    loading.value = false;
    return;
  }

  let imageUrl = serviceData.image_url;
  if (selectedImageFile.value) {
    imageUrl = await uploadImage(selectedImageFile.value);
    selectedImageFile.value = null;
  }

  const dataToSave = {
    ...serviceData,
    company_id: companyId.value,
    profile_id: user.value?.sub,
    image_url: imageUrl,
    is_global: serviceData.is_global ?? false,
    tax_rate_id: serviceData.tax_rate_id || null
  };

  try {
    if (editingService.value && editingService.value.id) {
      const { error } = await client.from('services').update(dataToSave).eq('id', editingService.value.id);
      if (error) throw error;
      toast.value.showToast('Servicio actualizado exitosamente');

      if (!dataToSave.is_global) {
        await client.from('service_branches').upsert([{ service_id: editingService.value.id, branch_id: branchId }], { onConflict: 'service_id,branch_id' });
      } else {
        await client.from('service_branches').delete().eq('service_id', editingService.value.id);
      }
    } else {
      const { data: insertedService, error } = await client.from('services').insert([dataToSave]).select().single();
      if (error) throw error;
      toast.value.showToast('Servicio agregado exitosamente');

      if (!dataToSave.is_global && insertedService?.id) {
        await client.from('service_branches').insert([{ service_id: insertedService.id, branch_id: branchId }]);
      }
    }
    await fetchServices();
    closeModal();
  } catch (error) {
    console.error('Error saving service:', error);
    toast.value.showToast('Error al guardar el servicio', 'error');
  } finally {
    loading.value = false;
  }
};

const handleUpdateStock = async ({ id, change }) => {
  const product = products.value.find(p => p.id === id);
  if (!product) return;

  const newStock = product.stock_quantity + change;
  if (newStock < 0) return;

  try {
    await client.from('products').update({ stock_quantity: newStock }).eq('id', id);
    await fetchProducts();
    toast.value.showToast(`Stock ${change > 0 ? 'aumentado' : 'disminuido'} exitosamente`);
  } catch (error) {
    console.error('Error updating stock:', error);
    toast.value.showToast('Error al actualizar el stock', 'error');
  }
};

const handleToggleServiceActive = async ({ id, is_active }) => {
  try {
    await client.from('services').update({ is_active }).eq('id', id);
    await fetchServices();
    toast.value.showToast(`Servicio ${is_active ? 'activado' : 'desactivado'} exitosamente`);
  } catch (error) {
    console.error('Error updating service status:', error);
    toast.value.showToast('Error al actualizar estado del servicio', 'error');
  }
};

definePageMeta({
  layout: 'admin'
});
</script>
