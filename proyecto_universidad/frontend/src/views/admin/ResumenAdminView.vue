<template>
  <div class="panel">
    <div class="head">
      <div>
        <h2>Resumen Ejecutivo de Control Escolar</h2>
        <p class="desc">Indicadores clave obtenidos en tiempo real desde la base de datos.</p>
      </div>
      <router-link to="/admin/bi" class="btn-primary">Abrir Dashboard BI Completo</router-link>
    </div>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando indicadores...</div>

    <div v-else class="kpi-grid">
      <div class="kpi-card">
        <span class="kpi-label">Total Aspirantes</span>
        <strong class="kpi-value">{{ kpis.total_aspirantes ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Aceptados</span>
        <strong class="kpi-value ok">{{ kpis.aceptados ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Rechazados</span>
        <strong class="kpi-value bad">{{ kpis.rechazados ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Pendientes</span>
        <strong class="kpi-value warn">{{ kpis.pendientes ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Total Alumnos</span>
        <strong class="kpi-value">{{ kpis.total_alumnos ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Total Matrículas</span>
        <strong class="kpi-value">{{ kpis.total_matriculas ?? 0 }}</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Tasa de Aceptación</span>
        <strong class="kpi-value">{{ kpis.tasa_aceptacion ?? 0 }}%</strong>
      </div>
      <div class="kpi-card">
        <span class="kpi-label">Materias / Grupos</span>
        <strong class="kpi-value">{{ kpis.total_materias ?? 0 }} / {{ kpis.total_grupos ?? 0 }}</strong>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../../services/api';

const kpis = ref({});
const cargando = ref(true);
const errorMsg = ref('');

const cargarResumen = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const res = await api.get('/bi/dashboard');
    kpis.value = res.data?.kpis || {};
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudieron cargar los KPIs.';
  } finally {
    cargando.value = false;
  }
};

onMounted(cargarResumen);
</script>

<style scoped>
.panel {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 24px;
}

.head {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
}

.head h2 {
  margin: 0 0 4px;
}

.desc {
  margin: 0;
  color: #64748b;
  font-size: 13px;
}

.btn-primary {
  padding: 9px 16px;
  background: #0284c7;
  color: #ffffff;
  text-decoration: none;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
}

.kpi-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
  gap: 14px;
}

.kpi-card {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 16px;
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.kpi-label {
  font-size: 12px;
  color: #64748b;
  font-weight: bold;
}

.kpi-value {
  font-size: 24px;
  color: #0f172a;
}

.kpi-value.ok {
  color: #16a34a;
}

.kpi-value.bad {
  color: #dc2626;
}

.kpi-value.warn {
  color: #d97706;
}

.alert.error {
  background: #fef2f2;
  color: #b91c1c;
  border: 1px solid #fecaca;
  padding: 12px;
  border-radius: 6px;
  margin-bottom: 14px;
  font-size: 13px;
}

.info-msg {
  color: #475569;
}
</style>