<template>
  <div class="container mt-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h2>Product Management</h2>
      <button class="btn btn-danger" @click="logout">Logout</button>
    </div>
    <hr>
    <div class="row mb-3">
      <div class="col-md-3">
        <input class="form-control" v-model="newProduct.sku" placeholder="SKU Code">
      </div>
      <div class="col-md-4">
        <input class="form-control" v-model="newProduct.name" placeholder="Product Name">
      </div>
      <div class="col-md-3">
        <input class="form-control" v-model="newProduct.description" placeholder="Description">
      </div>
      <div class="col-md-2">
        <button class="btn btn-success w-100" @click="addProduct">Add</button>
      </div>
    </div>
    <table class="table table-bordered table-striped">
      <thead class="table-dark">
        <tr>
          <th>ID</th>
          <th>SKU</th>
          <th>Name</th>
          <th>Description</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="p in products" :key="p.productId">
          <td>{{ p.productId }}</td>
          <td>{{ p.sku }}</td>
          <td>{{ p.name }}</td>
          <td>{{ p.description }}</td>
          <td>
            <button class="btn btn-sm btn-danger" @click="deleteProduct(p.productId)">Delete</button>
          </td>
        </tr>
        <tr v-if="products.length === 0">
          <td colspan="5" class="text-center">No products found</td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script>
import api from '../services/api'

export default {
  data() {
    return {
      products: [],
      newProduct: {
        sku: '',
        name: '',
        description: '',
        supplierId: 1,
        categoryId: 1,
        reorderLevel: 0,
        length: 0
      }
    }
  },
  mounted() {
    this.fetchProducts()
  },
  methods: {
    async fetchProducts() {
      try {
        const res = await api.get('/api/products')
        this.products = res.data
      } catch (err) {
        alert('Cannot load product list')
      }
    },
    async addProduct() {
      if (!this.newProduct.sku || !this.newProduct.name) {
        alert('Please enter SKU and product name')
        return
      }
      try {
        await api.post('/api/products', this.newProduct)
        this.newProduct = {
          sku: '',
          name: '',
          description: '',
          supplierId: 1,
          categoryId: 1,
          reorderLevel: 0,
          length: 0
        }
        this.fetchProducts()
      } catch (err) {
        alert('Add product failed')
      }
    },
    async deleteProduct(id) {
      if (confirm('Are you sure you want to delete this product?')) {
        try {
          await api.delete(`/api/products/${id}`)
          this.fetchProducts()
        } catch (err) {
          alert('Delete product failed')
        }
      }
    },
    logout() {
      localStorage.removeItem('token')
      this.$router.push('/login')
    }
  }
}
</script>