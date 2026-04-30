<template>
  <div class="container mt-5">
    <div class="row justify-content-center">
      <div class="col-md-4">
        <div class="card">
          <div class="card-header bg-primary text-white text-center">
            <h4>Login</h4>
          </div>
          <div class="card-body">
            <div class="mb-3">
              <label>Username</label>
              <input type="text" class="form-control" v-model="username" placeholder="admin">
            </div>
            <div class="mb-3">
              <label>Password</label>
              <input type="password" class="form-control" v-model="password" placeholder="123456">
            </div>
            <button class="btn btn-primary w-100" @click="login">Login</button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import api from '../services/api'

export default {
  data() {
    return {
      username: '',
      password: ''
    }
  },
  methods: {
    async login() {
      try {
        const res = await api.post('/auth/login', {
          username: this.username,
          password: this.password
        })
        if (res.data.token) {
          localStorage.setItem('token', res.data.token)
          this.$router.push('/products')
        } else {
          alert('Login failed')
        }
      } catch (err) {
        alert('Invalid username or password')
      }
    }
  }
}
</script>