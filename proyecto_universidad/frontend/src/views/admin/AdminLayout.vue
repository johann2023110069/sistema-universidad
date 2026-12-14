<template>
  <div class="admin-shell">
    <header class="topbar">
      <div class="brand">
        <span class="title">Gestión Escolar y BI</span>
        <span class="subtitle" v-if="usuario">Administrador · {{ usuario.email }}</span>
      </div>

      <nav class="nav-links">
        <router-link to="/admin/resumen" class="nav-item">Resumen</router-link>
        <router-link to="/admin/bi" class="nav-item">Dashboard BI</router-link>
        <router-link to="/admin/aspirantes" class="nav-item">Aspirantes</router-link>
        <router-link to="/admin/alumnos" class="nav-item">Alumnos</router-link>
        <router-link to="/admin/catalogo" class="nav-item">Catálogo</router-link>
        <router-link to="/admin/documentos" class="nav-item">Documentos</router-link>
      </nav>

      <button type="button" class="btn-logout" @click="cerrarSesion">Cerrar Sesión</button>
    </header>

    <main class="content">
      <router-view />
    </main>
  </div>
</template>

<script setup>
import { computed } from 'vue';
import { useRouter } from 'vue-router';

const router = useRouter();

const usuario = computed(() => {
  try {
    return JSON.parse(localStorage.getItem('usuario') || 'null');
  } catch {
    return null;
  }
});

const cerrarSesion = () => {
  localStorage.removeItem('token');
  localStorage.removeItem('usuario');
  router.push('/login');
};
</script>

<style scoped>
.admin-shell {
  min-height: 100vh;
  background: #f4f6f9;
}

.topbar {
  background: #0f172a;
  color: #ffffff;
  padding: 14px 24px;
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
}

.brand {
  display: flex;
  flex-direction: column;
}

.title {
  font-size: 18px;
  font-weight: bold;
}

.subtitle {
  font-size: 12px;
  color: #94a3b8;
}

.nav-links {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.nav-item {
  color: #e2e8f0;
  text-decoration: none;
  padding: 7px 11px;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
}

.nav-item.router-link-active {
  background: #0284c7;
  color: #ffffff;
}

.btn-logout {
  padding: 7px 13px;
  border: 1px solid #ef4444;
  background: transparent;
  color: #fca5a5;
  border-radius: 6px;
  cursor: pointer;
  font-size: 13px;
  font-weight: bold;
}

.btn-logout:hover {
  background: #ef4444;
  color: #ffffff;
}

.content {
  max-width: 1240px;
  margin: 0 auto;
  padding: 24px;
}
</style>