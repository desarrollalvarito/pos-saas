<template>
  <div class="space-y-6">

    <!-- Header con botón de refresh -->
    <div class="flex justify-between items-center">
      <h1 class="text-2xl font-bold text-slate-900">Punto de Venta</h1>
      <button
        @click="refreshData"
        class="px-4 py-2 bg-primary-600 hover:bg-primary-700 text-white rounded-lg transition-colors flex items-center gap-2"
      >
        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"></path>
        </svg>
        Actualizar
      </button>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
      <!-- Selector reutilizable: Productos / Servicios / Pedidos / Citas -->
      <div class="lg:col-span-2 space-y-6">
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
          <button
            :class="['px-4 py-2 rounded-lg font-semibold transition', activeTab === 'orders' ? 'bg-white text-primary-700 shadow' : 'text-slate-600 hover:text-slate-800']"
            @click="activeTab = 'orders'"
          >
            Pedidos
          </button>
          <button
            :class="['px-4 py-2 rounded-lg font-semibold transition', activeTab === 'bookings' ? 'bg-white text-primary-700 shadow' : 'text-slate-600 hover:text-slate-800']"
            @click="activeTab = 'bookings'"
          >
            Citas
          </button>
        </div>

        <div v-if="activeTab === 'products'" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
          <SaleItemCard
            v-for="product in availableProducts"
            :key="product.id"
            :item="product"
            type="product"
            @add-to-cart="addToCart"
          />
        </div>

        <div v-if="activeTab === 'services'" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
          <SaleItemCard
            v-for="service in availableServices"
            :key="service.id"
            :item="service"
            type="service"
            @add-to-cart="addToCart"
          />
        </div>

        <div v-if="activeTab === 'orders'" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
          <SaleItemCard
            v-for="order in productOrders"
            :key="order.id"
            :item="order"
            type="order"
            @add-to-cart="addToCart"
          />
        </div>

        <div v-if="activeTab === 'bookings'" class="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-4">
          <SaleItemCard
            v-for="booking in activeBookings"
            :key="booking.id"
            :item="booking"
            type="booking"
            @add-to-cart="addToCart"
          />
        </div>
      </div>

      <!-- Cart Reusable -->
      <div class="lg:col-span-1">
        <SalesCart
          :cart="cart"
          :total="total"
          :loading="loading"
          @update-quantity="updateQuantity"
          @remove-item="removeFromCart"
          @complete-sale="openClientModal"
        />

        <!-- Client Selection Modal -->
        <div v-if="showClientModal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
          <div class="bg-white rounded-lg p-6 w-full max-w-md mx-4">
            <h3 class="text-lg font-semibold text-slate-900 mb-4">Seleccionar Cliente</h3>

            <div class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-slate-700 mb-2">Buscar cliente existente</label>
                <input
                  v-model="clientSearch"
                  type="text"
                  placeholder="Nombre o teléfono"
                  class="w-full px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                  @input="searchClients"
                />
                <div v-if="clientSearchResults.length > 0" class="mt-2 max-h-32 overflow-y-auto border border-slate-200 rounded-lg">
                  <div
                    v-for="client in clientSearchResults"
                    :key="client.id"
                    @click="selectClient(client)"
                    class="p-2 hover:bg-slate-50 cursor-pointer border-b border-slate-100 last:border-b-0"
                  >
                    {{ client.first_name }} {{ client.last_name }} - {{ client.phone || 'Sin teléfono' }}
                  </div>
                </div>
              </div>

              <div class="border-t border-slate-200 pt-4">
                <h4 class="text-sm font-medium text-slate-700 mb-2">O registrar nuevo cliente</h4>
                <div class="space-y-3">
                  <input
                    v-model="newClient.firstName"
                    type="text"
                    placeholder="Nombre"
                    class="w-full px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                  />
                  <input
                    v-model="newClient.lastName"
                    type="text"
                    placeholder="Apellido"
                    class="w-full px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                  />
                  <input
                    v-model="newClient.phone"
                    type="tel"
                    placeholder="Teléfono"
                    class="w-full px-3 py-2 border border-slate-300 rounded-lg focus:ring-2 focus:ring-primary-500 focus:border-transparent"
                  />
                </div>
              </div>
            </div>

            <div class="flex gap-3 mt-6">
              <button
                @click="showClientModal = false"
                class="flex-1 px-4 py-2 border border-slate-300 text-slate-700 rounded-lg hover:bg-slate-50"
              >
                Cancelar
              </button>
              <button
                @click="completeSale"
                :disabled="!selectedClient && (!newClient.firstName || !newClient.lastName || !newClient.phone)"
                class="flex-1 px-4 py-2 bg-primary-600 hover:bg-primary-700 text-white rounded-lg disabled:opacity-50 disabled:cursor-not-allowed"
              >
                Completar Venta
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Receipt Modal -->
  <div v-if="showReceipt" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center z-50">
    <div class="bg-white rounded-lg p-6 w-full max-w-md mx-4 max-h-[90vh] overflow-y-auto">
      <div class="flex justify-between items-center mb-4">
        <h3 class="text-lg font-semibold text-slate-900">Recibo de Venta</h3>
        <button @click="showReceipt = false" class="text-slate-400 hover:text-slate-600">
          <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <div id="receipt-content" class="space-y-4">
        <div class="text-center border-b border-slate-200 pb-4">
          <h4 class="text-xl font-bold text-slate-900">POS SAAS</h4>
          <p class="text-sm text-slate-600">Recibo #{{ currentReceipt?.saleId }}</p>
          <p class="text-xs text-slate-500">{{ formatDate(currentReceipt?.date) }}</p>
        </div>

        <div class="space-y-2">
          <div class="flex justify-between text-sm">
            <span class="font-medium">Cliente:</span>
            <span>{{ currentReceipt?.client?.business_name }}</span>
          </div>
          <div class="flex justify-between text-sm">
            <span class="font-medium">Teléfono:</span>
            <span>{{ currentReceipt?.client?.phone }}</span>
          </div>
        </div>

        <div class="border-t border-b border-slate-200 py-4">
          <table class="w-full text-sm">
            <thead>
              <tr class="border-b border-slate-200">
                <th class="text-left py-1">Producto</th>
                <th class="text-center py-1">Cant</th>
                <th class="text-right py-1">Precio</th>
                <th class="text-right py-1">Total</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="item in currentReceipt?.items" :key="item.id" class="border-b border-slate-100">
                <td class="py-1">{{ item.name }}</td>
                <td class="text-center py-1">{{ item.quantity }}</td>
                <td class="text-right py-1">${{ item.price.toFixed(2) }}</td>
                <td class="text-right py-1">${{ ((item.price * item.quantity) - (item.discount || 0)).toFixed(2) }}</td>
              </tr>
            </tbody>
          </table>
        </div>

        <div class="text-right">
          <div class="text-lg font-bold text-slate-900">
            Total: ${{ currentReceipt?.total?.toFixed(2) }}
          </div>
        </div>

        <div class="text-center border-t border-slate-200 pt-4">
          <div class="mb-2">
            <div class="w-24 h-24 bg-slate-100 mx-auto flex items-center justify-center rounded">
              <img v-if="receiptQRCode" :src="receiptQRCode" alt="QR Code" class="w-full h-full rounded" />
              <span v-else class="text-xs text-slate-500">Generando QR...</span>
            </div>
          </div>
          <p class="text-xs text-slate-500">Código de verificación: {{ generateVerificationCode(currentReceipt?.saleId) }}</p>
        </div>
      </div>

      <div class="flex gap-3 mt-6">
        <button
          @click="printReceipt"
          class="flex-1 px-4 py-2 bg-primary-600 hover:bg-primary-700 text-white rounded-lg"
        >
          Imprimir
        </button>
        <button
          @click="showReceipt = false"
          class="flex-1 px-4 py-2 border border-slate-300 text-slate-700 rounded-lg hover:bg-slate-50"
        >
          Cerrar
        </button>
      </div>
    </div>
  </div>

  <!-- Toast -->
  <Toast ref="toast" />
</template>

<script setup>
import { ref, onMounted, computed } from 'vue'
import QRCode from 'qrcode'
import Toast from '~/components/Toast.vue'
import SaleItemCard from '~/components/admin/SaleItemCard.vue'
import SalesCart from '~/components/admin/SalesCart.vue'
definePageMeta({
  layout: 'admin'
})

const client = useSupabaseClient()
const user = useSupabaseUser()
const toast = ref(null)

const activeTab = ref('products')
const saleType = ref('walk-in')
const selectedBooking = ref('')
const paymentMethod = ref('cash')
const loading = ref(false)

const products = ref([])
const services = ref([])
const bookings = ref([])
const productOrders = ref([])
const userBranchId = ref(null);
const cart = ref([])

// Receipt
const showReceipt = ref(false)
const currentReceipt = ref(null)
const receiptQRCode = ref('')

// Client modal
const showClientModal = ref(false)
const selectedClient = ref(null)
const newClient = ref({ firstName: '', lastName: '', phone: '' })
const clientSearch = ref('')
const clientSearchResults = ref([])

const availableProducts = computed(() => products.value.filter(p => p.stock_quantity > 0))
const availableServices = computed(() => services.value.filter(s => s.is_active))
const activeBookings = computed(() => bookings.value.filter(b => b.status === 'pending'))
const availableOrders = computed(() => productOrders.value || [])

const total = computed(() => {
  return cart.value.reduce((sum, item) => {
    const itemTotal = item.price * item.quantity
    const discount = item.discount || 0
    return sum + (itemTotal - discount)
  }, 0)
})

const fetchData = async () => {
  console.log('Fetching data for branch:', userBranchId.value)
  if (!user.value || !userBranchId.value) {
    console.log('Skipping fetchData: user or branch not available')
    return
  }

  try {
    const [productsRes, servicesRes, bookingsRes, ordersRes] = await Promise.all([
      client.from('products').select('*').eq('branch_id', userBranchId.value),
      client.from('services').select('*').eq('branch_id', userBranchId.value),
      client.from('bookings').select('*').eq('branch_id', userBranchId.value).eq('status', 'pending'),
      client.from('product_orders').select('*').eq('branch_id', userBranchId.value)
    ])

    if (productsRes.error) {
      console.error('Error fetching products:', productsRes.error)
    } else {
      products.value = productsRes.data || []
      console.log(`Loaded ${products.value.length} products`)
    }

    if (servicesRes.error) {
      console.error('Error fetching services:', servicesRes.error)
    } else {
      services.value = servicesRes.data || []
      console.log(`Loaded ${services.value.length} services`)
    }

    if (bookingsRes.error) {
      console.error('Error fetching bookings:', bookingsRes.error)
    } else {
      bookings.value = bookingsRes.data || []
      console.log(`Loaded ${bookings.value.length} pending bookings`)
    }

    if (ordersRes && ordersRes.error) {
      console.error('Error fetching orders:', ordersRes.error)
    } else if (ordersRes && ordersRes.data) {
      productOrders.value = ordersRes.data || []
      console.log(`Loaded ${productOrders.value.length} orders`)
    }

  } catch (error) {
    console.error('Unexpected error in fetchData:', error)
  }
}

// Función para recargar datos manualmente
const refreshData = async () => {
  await fetchData()
  toast.value?.showToast('Datos actualizados')
}

// --- Data Fetching ---
const loadUserBranch = async () => {
  if (!user.value) return

  try {
    const { data: profileData, error: profileError } = await client
      .from('profiles')
      .select('branch_id')
      .eq('id', user.value.sub)
      .single()

    if (profileError) {
      console.error('Error loading user branch:', profileError)
      toast.value?.showToast('Error al cargar la información de la sucursal', 'error')
      return
    }

    if (profileData?.branch_id) {
      userBranchId.value = profileData.branch_id
      console.log('User branch loaded:', userBranchId.value)
    } else {
      console.warn('No branch_id found for user')
      toast.value?.showToast('No se encontró una sucursal asignada a tu usuario', 'error')
    }
  } catch (error) {
    console.error('Unexpected error loading user branch:', error)
    toast.value?.showToast('Error inesperado al cargar la sucursal', 'error')
  }
}

onMounted(async () => {
  await loadUserBranch()
  await fetchData()
})

const addToCart = (item, type) => {
  const existingItem = cart.value.find(cartItem => cartItem.id === item.id)
  if (existingItem) {
    existingItem.quantity += 1
  } else {
    cart.value.push({
      ...item,
      type,
      quantity: 1,
      discount: 0
    })
  }
}

const updateQuantity = (id, newQuantity) => {
  if (newQuantity <= 0) {
    removeFromCart(id)
    return
  }

  const item = cart.value.find(item => item.id === id)
  if (item) {
    // Check stock for products
    if (item.type === 'product' && newQuantity > item.stock_quantity) {
      toast.value?.showToast('No hay suficiente stock', 'error')
      return
    }
    item.quantity = newQuantity
  }
}

const removeFromCart = (id) => {
  cart.value = cart.value.filter(item => item.id !== id)
}

// Client functions
const openClientModal = () => {
  if (cart.value.length === 0) return
  showClientModal.value = true
}

const searchClients = async () => {
  if (clientSearch.value.length < 2) {
    clientSearchResults.value = []
    return
  }

  try {
    const { data, error } = await client
      .from('clients')
      .select('id, business_name, phone, first_name, last_name')
      .eq('branch_id', userBranchId.value)
      .or(`business_name.ilike.%${clientSearch.value}%,phone.ilike.%${clientSearch.value}%,first_name.ilike.%${clientSearch.value}%,last_name.ilike.%${clientSearch.value}%`)
      .limit(5)

    if (error) throw error
    clientSearchResults.value = data || []
  } catch (error) {
    console.error('Error searching clients:', error)
  }
}

const selectClient = (client) => {
  selectedClient.value = client
  clientSearch.value = `${client.first_name} ${client.last_name}`
  clientSearchResults.value = []
}

const completeSale = async () => {
  if (cart.value.length === 0) return

  loading.value = true

  try {
    let clientId = selectedClient.value?.id

    // Create new client if needed
    if (!clientId && newClient.value.firstName && newClient.value.lastName && newClient.value.phone) {
      const { data: newClientData, error: clientError } = await client
        .from('clients')
        .insert([{
          first_name: newClient.value.firstName,
          last_name: newClient.value.lastName,
          phone: newClient.value.phone,
          business_name: `${newClient.value.firstName} ${newClient.value.lastName}`,
          branch_id: userBranchId.value
        }])
        .select()
        .single()

      if (clientError) throw clientError
      clientId = newClientData.id
    }

    // Create sale record
    const saleData = {
      branch_id: userBranchId.value,
      client_id: clientId,
      payment_method: paymentMethod.value,
      total_amount: total.value,
      items: cart.value.map(item => ({
        id: item.id,
        type: item.type,
        name: item.name,
        price: item.price,
        quantity: item.quantity,
        discount: item.discount || 0
      }))
    }

    const { data: sale, error: saleError } = await client
      .from('sales')
      .insert([saleData])
      .select()
      .single()

    if (saleError) throw saleError

    // Insert into junction tables
    for (const item of cart.value) {
      if (item.type === 'product') {
        await client.from('sales_products').insert([{
          sale_id: sale.id,
          product_id: item.id,
          quantity: item.quantity,
          unit_price: item.price
        }])

        // Update stock
        await client
          .from('products')
          .update({ stock_quantity: item.stock_quantity - item.quantity })
          .eq('id', item.id)
      }

      if (item.type === 'service') {
        await client.from('sales_services').insert([{
          sale_id: sale.id,
          service_id: item.id,
          quantity: item.quantity,
          unit_price: item.price
        }])
      }

      if (item.type === 'booking') {
        await client.from('sales_bookings').insert([{
          sale_id: sale.id,
          booking_id: item.id
        }])

        // Update booking status
        await client
          .from('bookings')
          .update({ status: 'completed' })
          .eq('id', item.id)
      }

      if (item.type === 'order') {
        await client.from('sales_product_orders').insert([{
          sale_id: sale.id,
          order_id: item.id,
          quantity: item.quantity,
          unit_price: item.price
        }])
      }
    }

    // Generate receipt
    const receiptData = {
      saleId: sale.id,
      client: selectedClient.value ? {
        business_name: `${selectedClient.value.first_name} ${selectedClient.value.last_name}`,
        phone: selectedClient.value.phone
      } : {
        business_name: `${newClient.value.firstName} ${newClient.value.lastName}`,
        phone: newClient.value.phone
      },
      items: cart.value,
      total: total.value,
      date: new Date().toISOString(),
      branchId: userBranchId.value
    }

    generateReceipt(receiptData)

    toast.value?.showToast('Venta completada exitosamente')
    cart.value = []
    selectedClient.value = null
    newClient.value = { firstName: '', lastName: '', phone: '' }
    showClientModal.value = false
    await fetchData()

  } catch (error) {
    console.error('Error completing sale:', error)
    toast.value?.showToast('Error al completar la venta', 'error')
  } finally {
    loading.value = false
  }
}

const generateReceipt = async (receiptData) => {
  currentReceipt.value = receiptData
  showReceipt.value = true
  // Generate QR code for verification
  await generateVerificationCode(receiptData.saleId)
}

const printReceipt = () => {
  const printContent = document.getElementById('receipt-content')
  if (!printContent) return

  const printWindow = window.open('', '_blank')
  printWindow.document.write(`
    <html>
      <head>
        <title>Recibo de Venta</title>
        <style>
          body { font-family: Arial, sans-serif; margin: 20px; }
          .receipt { max-width: 300px; margin: 0 auto; }
          table { width: 100%; border-collapse: collapse; }
          th, td { padding: 5px; text-align: left; }
          .text-center { text-align: center; }
          .text-right { text-align: right; }
          .border-b { border-bottom: 1px solid #ccc; }
          .font-bold { font-weight: bold; }
        </style>
      </head>
      <body>
        <div class="receipt">
          ${printContent.innerHTML}
        </div>
      </body>
    </html>
  `)
  printWindow.document.close()
  printWindow.print()
}

const generateVerificationCode = async (saleId) => {
  try {
    const verificationData = {
      saleId,
      timestamp: Date.now(),
      branchId: userBranchId.value
    }
    const qrData = JSON.stringify(verificationData)
    const qrCodeDataURL = await QRCode.toDataURL(qrData, {
      width: 150,
      margin: 1,
      color: {
        dark: '#000000',
        light: '#FFFFFF'
      }
    })
    receiptQRCode.value = qrCodeDataURL
    return btoa(saleId + Date.now()).substring(0, 8).toUpperCase()
  } catch (error) {
    console.error('Error generating QR code:', error)
    return btoa(saleId + Date.now()).substring(0, 8).toUpperCase()
  }
}

const formatDate = (dateString) => {
  return new Date(dateString).toLocaleString('es-ES', {
    day: 'numeric',
    month: 'short',
    year: 'numeric',
    hour: '2-digit',
    minute: '2-digit'
  })
}

</script>