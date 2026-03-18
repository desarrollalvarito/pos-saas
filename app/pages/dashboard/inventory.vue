<template>
  <div class="p-8 bg-white rounded-xl shadow-sm border border-gray-200">
    <h2 class="text-2xl font-bold mb-6 text-neutral-800">Inventario de Productos</h2>

    <form @submit.prevent="saveProduct" class="grid grid-cols-1 md:grid-cols-4 gap-4 mb-10 p-4 bg-gray-50 rounded-lg">
      <input v-model="newProduct.name" type="text" placeholder="Nombre (ej. Cera Mate)" class="p-2 border rounded" required />
      <input v-model="newProduct.brand" type="text" placeholder="Marca" class="p-2 border rounded" />
      <input v-model.number="newProduct.price" type="number" step="0.01" placeholder="Precio" class="p-2 border rounded" required />
      <input v-model.number="newProduct.stock_quantity" type="number" placeholder="Stock Inicial" class="p-2 border rounded" required />
      
      <div class="md:col-span-4 flex items-center gap-4">
        <input type="file" @change="uploadImage" accept="image/*" class="text-sm" />
        <button type="submit" class="bg-amber-600 text-white px-6 py-2 rounded-lg font-bold hover:bg-amber-700 transition">
          {{ loading ? 'Guardando...' : 'Añadir al Inventario' }}
        </button>
      </div>
    </form>

    <div class="overflow-x-auto">
      <table class="w-full text-left">
        <thead>
          <tr class="text-gray-400 text-sm uppercase">
            <th class="pb-4">Producto</th>
            <th class="pb-4">Marca</th>
            <th class="pb-4">Stock</th>
            <th class="pb-4">Precio</th>
            <th class="pb-4">Acción</th>
          </tr>
        </thead>
        <tbody class="divide-y">
          <tr v-for="item in products" :key="item.id" class="text-neutral-700">
            <td class="py-4 font-medium">{{ item.name }}</td>
            <td class="py-4">{{ item.brand }}</td>
            <td class="py-4">
              <span :class="item.stock_quantity < 5 ? 'text-red-600 font-bold' : ''">
                {{ item.stock_quantity }} unidades
              </span>
            </td>
            <td class="py-4">${{ item.price }}</td>
            <td class="py-4">
              <button @click="updateStock(item.id, 1)" class="text-green-600 px-2">+</button>
              <button @click="updateStock(item.id, -1)" class="text-red-600 px-2">-</button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
const client = useSupabaseClient()
const user = useSupabaseUser()
const loading = ref(false)
const products = ref([])

const newProduct = ref({
  name: '',
  brand: '',
  price: 0,
  stock_quantity: 0,
  image_url: ''
})

// Cargar productos
const fetchProducts = async () => {
  const { data } = await client.from('products').select('*').eq('profile_id', user.value.sub)
  products.value = data
}

// Subir imagen a Storage
const uploadImage = async (event) => {
  const file = event.target.files[0]
  const fileExt = file.name.split('.').pop()
  const fileName = `${Math.random()}.${fileExt}`
  const filePath = `${fileName}`

  let { error: uploadError } = await client.storage
    .from('products')
    .upload(filePath, file)

  if (!uploadError) {
    const { data } = client.storage.from('products').getPublicUrl(filePath)
    newProduct.value.image_url = data.publicUrl
  }
}

const saveProduct = async () => {
  loading.value = true
  const { error } = await client.from('products').insert([{
    ...newProduct.value,
    profile_id: user.value.sub
  }])
  
  if (!error) {
    newProduct.value = { name: '', brand: '', price: 0, stock_quantity: 0, image_url: '' }
    fetchProducts()
  }
  loading.value = false
}

const updateStock = async (id, change) => {
  const product = products.value.find(p => p.id === id)
  const newStock = product.stock_quantity + change
  
  await client.from('products').update({ stock_quantity: newStock }).eq('id', id)
  fetchProducts()
}

onMounted(() => fetchProducts())
</script>