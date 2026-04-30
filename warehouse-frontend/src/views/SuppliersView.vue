<template>
  <div class="container mt-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h2>Supplier Management</h2>
      <button class="btn btn-danger" @click="logout">Logout</button>
    </div>
    <hr>
    <div class="row mb-3">
      <div class="col-md-3">
        <input class="form-control" v-model="newSupplier.name" placeholder="Name">
      </div>
      <div class="col-md-3">
        <input class="form-control" v-model="newSupplier.email" placeholder="Email">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newSupplier.phone" placeholder="Phone">
      </div>
      <div class="col-md-3">
        <input class="form-control" v-model="newSupplier.address" placeholder="Address">
      </div>
      <div class="col-md-1">
        <button class="btn btn-success w-100" @click="addSupplier">Add</button>
      </div>
    </div>
    <table class="table table-bordered table-striped">
      <thead class="table-dark">
        <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Address</th><th>Action</th></tr>
      </thead>
      <tbody>
        <tr v-for="s in suppliers" :key="s.supplierId">
          <td>{{ s.supplierId }}</td><td>{{ s.name }}</td><td>{{ s.email }}</td><td>{{ s.phone }}</td><td>{{ s.address }}</td>
          <td><button class="btn btn-sm btn-danger" @click="deleteSupplier(s.supplierId)">Delete</button></td>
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
      suppliers: [],
      newSupplier: { name: '', email: '', phone: '', address: '' }
    }
  },
  mounted() { this.fetchSuppliers() },
  methods: {
    async fetchSuppliers() {
      const res = await api.get('/api/suppliers')
      this.suppliers = res.data
    },
    async addSupplier() {
      await api.post('/api/suppliers', this.newSupplier)
      this.newSupplier = { name: '', email: '', phone: '', address: '' }
      this.fetchSuppliers()
    },
    async deleteSupplier(id) {
      if (confirm('Delete this supplier?')) {
        await api.delete(`/api/suppliers/${id}`)
        this.fetchSuppliers()
      }
    },
    logout() { localStorage.removeItem('token'); this.$router.push('/login') }
  }
}
</script>