<template>
  <div>
    <nav v-if="isLoggedIn" class="navbar navbar-expand-lg navbar-dark bg-dark">
      <div class="container-fluid">
        <span class="navbar-brand">Warehouse Management</span>
        <div class="collapse navbar-collapse">
          <ul class="navbar-nav">
            <li class="nav-item"><router-link class="nav-link" to="/products">Products</router-link></li>
            <li class="nav-item"><router-link class="nav-link" to="/suppliers">Suppliers</router-link></li>
            <li class="nav-item"><router-link class="nav-link" to="/customers">Customers</router-link></li>        <!-- THÊM DÒNG NÀY -->
            <li class="nav-item"><router-link class="nav-link" to="/inventories">Inventories</router-link></li>    <!-- THÊM DÒNG NÀY -->
          </ul>
        </div>
        <button class="btn btn-outline-light" @click="logout">Logout</button>
      </div>
    </nav>
    <router-view />
  </div>
</template>

<script>
export default {
  computed: {
    isLoggedIn() {
      return localStorage.getItem('token') !== null
    }
  },
  methods: {
    logout() {
      localStorage.removeItem('token')
      this.$router.push('/login')
    }
  }
}
</script>