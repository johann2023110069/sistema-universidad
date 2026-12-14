<template>
  <div class="alumno-shell">
    <header class="topbar">
      <div class="brand">
        <span class="title">Portal del Alumno</span>
        <span class="subtitle" v-if="usuario">
          {{ usuario.nombre }} {{ usuario.apellidos }} · {{ usuario.matricula || 'Sin matrícula' }}
        </span>
      </div>

      <nav class="nav-links">
        <router-link to="/alumno/inicio" class="nav-item">Inicio</router-link>
        <router-link to="/alumno/inscripcion" class="nav-item">Inscribir Materias</router-link>
        <router-link to="/alumno/comprobantes" class="nav-item">Comprobantes PDF</router-link>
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
.alumno-shell {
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
  gap: 14px;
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
  gap: 8px;
}

.nav-item {
  color: #e2e8f0;
  text-decoration: none;
  padding: 8px 12px;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
}

.nav-item.router-link-active {
  background: #0284c7;
  color: #ffffff;
}

.btn-logout {
  padding: 8px 14px;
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
  max-width: 1040px;
  margin: 0 auto;
  padding: 24px;
}
</style>