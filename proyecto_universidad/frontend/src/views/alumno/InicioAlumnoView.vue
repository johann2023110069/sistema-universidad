<template>
  <div class="panel">
    <h2>Expediente Académico</h2>
    <p class="desc">Consulta tus datos generales, programa académico y accesos rápidos.</p>

    <div v-if="cargando" class="info-msg">Cargando información del alumno...</div>
    <div v-else-if="errorMsg" class="error-msg">{{ errorMsg }}</div>

    <div v-else class="info-grid">
      <div class="info-box">
        <span class="label">Nombre completo</span>
        <span class="value">{{ perfil.nombre }} {{ perfil.apellidos }}</span>
      </div>
      <div class="info-box">
        <span class="label">Matrícula</span>
        <span class="value">{{ perfil.matricula || 'Pendiente de asignación' }}</span>
      </div>
      <div class="info-box">
        <span class="label">Carrera</span>
        <span class="value">{{ perfil.programa_nombre || 'No asignada' }}</span>
      </div>
      <div class="info-box">
        <span class="label">Correo institucional / registrado</span>
        <span class="value">{{ perfil.email }}</span>
      </div>
    </div>

    <div class="quick-actions">
      <router-link to="/alumno/inscripcion" class="btn-primary">Ir a Inscribir Materias</router-link>
      <router-link to="/alumno/comprobantes" class="btn-secondary">Ver y Descargar Comprobantes PDF</router-link>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../../services/api';

const perfil = ref({});
const cargando = ref(true);
const errorMsg = ref('');

const cargarPerfil = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const res = await api.get('/auth/perfil');
    perfil.value = res.data || {};
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo cargar tu perfil.';
  } finally {
    cargando.value = false;
  }
};

onMounted(cargarPerfil);
</script>

<style scoped>
.panel {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 24px;
}

.panel h2 {
  margin: 0 0 6px;
}

.desc {
  margin: 0 0 20px;
  color: #64748b;
  font-size: 14px;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
  gap: 14px;
  margin-bottom: 24px;
}

.info-box {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 14px;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.label {
  font-size: 12px;
  color: #64748b;
}

.value {
  font-size: 15px;
  font-weight: bold;
  color: #0f172a;
}

.quick-actions {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.btn-primary {
  padding: 10px 18px;
  background: #0284c7;
  color: #ffffff;
  text-decoration: none;
  border-radius: 6px;
  font-weight: bold;
  font-size: 14px;
}

.btn-secondary {
  padding: 10px 18px;
  background: #f1f5f9;
  color: #0f172a;
  border: 1px solid #cbd5e1;
  text-decoration: none;
  border-radius: 6px;
  font-weight: bold;
  font-size: 14px;
}

.info-msg {
  color: #475569;
  margin-bottom: 16px;
}

.error-msg {
  background: #fef2f2;
  color: #b91c1c;
  border: 1px solid #fecaca;
  padding: 12px;
  border-radius: 6px;
  margin-bottom: 16px;
}
</style>