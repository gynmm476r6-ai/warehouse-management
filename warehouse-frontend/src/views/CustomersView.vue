<template>
  <div class="container mt-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h2>Customer Management</h2>
      <button class="btn btn-danger" @click="logout">Logout</button>
    </div>
    <hr>
    <div class="row mb-3">
      <div class="col-md-3">
        <input class="form-control" v-model="newCustomer.name" placeholder="Name">
      </div>
      <div class="col-md-3">
        <input class="form-control" v-model="newCustomer.email" placeholder="Email">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newCustomer.phone" placeholder="Phone">
      </div>
      <div class="col-md-3">
        <input class="form-control" v-model="newCustomer.address" placeholder="Address">
      </div>
      <div class="col-md-1">
        <button class="btn btn-success w-100" @click="addCustomer">Add</button>
      </div>
    </div>
    <table class="table table-bordered table-striped">
      <thead class="table-dark">
        <tr>
          <th>ID</th>
          <th>Name</th>
          <th>Email</th>
          <th>Phone</th>
          <th>Address</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="c in customers" :key="c.customerId">
          <td>{{ c.customerId }}</td>
          <td>{{ c.name }}</td>
          <td>{{ c.email }}</td>
          <td>{{ c.phone }}</td>
          <td>{{ c.address }}</td>
          <td>
            <button class="btn btn-sm btn-danger" @click="deleteCustomer(c.customerId)">Delete</button>
          </td>
        </tr>
        <tr v-if="customers.length === 0">
          <td colspan="6" class="text-center">No customers found</td>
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
      customers: [],
      newCustomer: {
        name: '',
        email: '',
        phone: '',
        address: ''
      }
    }
  },
  mounted() {
    this.fetchCustomers()
  },
  methods: {
    async fetchCustomers() {
      try {
        const res = await api.get('/api/customers')
        this.customers = res.data
      } catch (err) {
        alert('Cannot load customer list')
      }
    },
    async addCustomer() {
      if (!this.newCustomer.name) {
        alert('Please enter customer name')
        return
      }
      try {
        await api.post('/api/customers', this.newCustomer)
        this.newCustomer = {
          name: '',
          email: '',
          phone: '',
          address: ''
        }
        this.fetchCustomers()
      } catch (err) {
        alert('Add customer failed')
      }
    },
    async deleteCustomer(id) {
      if (confirm('Are you sure you want to delete this customer?')) {
        try {
          await api.delete(`/api/customers/${id}`)
          this.fetchCustomers()
        } catch (err) {
          alert('Delete customer failed')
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