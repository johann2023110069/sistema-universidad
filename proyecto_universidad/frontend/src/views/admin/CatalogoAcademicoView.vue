<template>
  <div class="panel">
    <h2>Catálogo Académico (Carreras, Materias y Grupos)</h2>
    <p class="desc">Consulta las 80 materias del plan de estudios, grupos, cupos y horarios.</p>

    <div class="filters">
      <label>
        Carrera:
        <select v-model="programaFiltro" @change="cargarCatalogo">
          <option value="">Todas las carreras</option>
          <option v-for="p in programas" :key="p.id" :value="p.id">{{ p.nombre }}</option>
        </select>
      </label>
    </div>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando catálogo...</div>

    <div v-else class="table-wrap">
      <table class="data-table">
        <thead>
          <tr>
            <th>Cuatri</th>
            <th>Carrera</th>
            <th>Materia</th>
            <th>Créditos</th>
            <th>Grupo</th>
            <th>Inscritos / Cupo</th>
            <th>Horario / Aula</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="(fila, i) in gruposHorarios" :key="fila.horario_id || `${fila.grupo_id}-${i}`">
            <td>{{ fila.semestre }}°</td>
            <td>{{ fila.programa_nombre }}</td>
            <td><strong>{{ fila.materia_nombre }}</strong></td>
            <td>{{ fila.creditos }}</td>
            <td>{{ fila.grupo_nombre }}</td>
            <td>{{ fila.inscritos }} / {{ fila.cupo_maximo }}</td>
            <td>
              <span v-if="fila.dia_semana">
                {{ fila.dia_semana }} {{ fila.hora_inicio }} - {{ fila.hora_fin }} ({{ fila.aula || 'Sin aula' }})
              </span>
              <span v-else>Sin horario asignado</span>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../../services/api';

const programas = ref([]);
const gruposHorarios = ref([]);
const programaFiltro = ref('');
const cargando = ref(true);
const errorMsg = ref('');

const cargarProgramas = async () => {
  try {
    const res = await api.get('/programas');
    programas.value = Array.isArray(res.data) ? res.data : [];
  } catch {
    programas.value = [];
  }
};

const cargarCatalogo = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const params = {};
    if (programaFiltro.value) {
      params.programa_id = programaFiltro.value;
    }
    const res = await api.get('/catalogo/grupos-horarios', { params });
    gruposHorarios.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo cargar el catálogo académico.';
  } finally {
    cargando.value = false;
  }
};

onMounted(async () => {
  await cargarProgramas();
  await cargarCatalogo();
});
</script>

<style scoped>
.panel {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 24px;
}

.panel h2 {
  margin: 0 0 4px;
}

.desc {
  margin: 0 0 16px;
  color: #64748b;
  font-size: 13px;
}

.filters {
  margin-bottom: 16px;
  font-size: 13px;
  font-weight: bold;
}

.filters select {
  margin-left: 8px;
  padding: 7px 10px;
  border: 1px solid #cbd5e1;
  border-radius: 6px;
}

.table-wrap {
  overflow-x: auto;
}

.data-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 13px;
}

.data-table th,
.data-table td {
  padding: 9px;
  border-bottom: 1px solid #e5e7eb;
  text-align: left;
}

.data-table th {
  background: #f8fafc;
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