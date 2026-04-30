<template>
  <div class="container mt-3">
    <div class="d-flex justify-content-between align-items-center mb-3">
      <h2>Inventory Management</h2>
      <button class="btn btn-danger" @click="logout">Logout</button>
    </div>
    <hr>
    <div class="row mb-3">
      <div class="col-md-2">
        <input class="form-control" v-model="newInventory.productId" placeholder="Product ID" type="number">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newInventory.locationId" placeholder="Location ID" type="number">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newInventory.quantityOnHand" placeholder="Quantity" type="number">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newInventory.lotNumber" placeholder="Lot Number">
      </div>
      <div class="col-md-2">
        <input class="form-control" v-model="newInventory.status" placeholder="Status">
      </div>
      <div class="col-md-2">
        <button class="btn btn-success w-100" @click="addInventory">Add</button>
      </div>
    </div>
    <table class="table table-bordered table-striped">
      <thead class="table-dark">
        <tr>
          <th>ID</th>
          <th>Product ID</th>
          <th>Location ID</th>
          <th>Quantity</th>
          <th>Lot Number</th>
          <th>Status</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="inv in inventories" :key="inv.inventoryId">
          <td>{{ inv.inventoryId }}</td>
          <td>{{ inv.productId }}</td>
          <td>{{ inv.locationId }}</td>
          <td>{{ inv.quantityOnHand }}</td>
          <td>{{ inv.lotNumber }}</td>
          <td>{{ inv.status }}</td>
          <td>
            <button class="btn btn-sm btn-danger" @click="deleteInventory(inv.inventoryId)">Delete</button>
          </td>
        </tr>
        <tr v-if="inventories.length === 0">
          <td colspan="7" class="text-center">No inventory records found</td>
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
      inventories: [],
      newInventory: {
        productId: '',
        locationId: '',
        quantityOnHand: '',
        quantityAllocated: 0,
        lotNumber: '',
        expirationDate: null,
        status: ''
      }
    }
  },
  mounted() {
    this.fetchInventories()
  },
  methods: {
    async fetchInventories() {
      try {
        const res = await api.get('/api/inventories')
        this.inventories = res.data
      } catch (err) {
        alert('Cannot load inventory list')
      }
    },
    async addInventory() {
      if (!this.newInventory.productId || !this.newInventory.quantityOnHand) {
        alert('Please enter Product ID and Quantity')
        return
      }
      try {
        await api.post('/api/inventories', this.newInventory)
        this.newInventory = {
          productId: '',
          locationId: '',
          quantityOnHand: '',
          quantityAllocated: 0,
          lotNumber: '',
          expirationDate: null,
          status: ''
        }
        this.fetchInventories()
      } catch (err) {
        alert('Add inventory failed')
      }
    },
    async deleteInventory(id) {
      if (confirm('Are you sure you want to delete this inventory record?')) {
        try {
          await api.delete(`/api/inventories/${id}`)
          this.fetchInventories()
        } catch (err) {
          alert('Delete inventory failed')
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