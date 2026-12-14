<template>
  <div class="panel">
    <h2>Padrón de Alumnos Aceptados</h2>
    <p class="desc">Consulta los alumnos registrados con matrícula válida y expediente de admisión aceptado.</p>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando alumnos...</div>

    <div v-else class="table-wrap">
      <table class="data-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Matrícula</th>
            <th>Nombre completo</th>
            <th>Carrera</th>
            <th>Correo</th>
            <th>Teléfono</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="al in alumnos" :key="al.id">
            <td>{{ al.id }}</td>
            <td><strong>{{ al.matricula }}</strong></td>
            <td>{{ al.nombre }} {{ al.apellidos }}</td>
            <td>{{ al.programa_nombre }}</td>
            <td>{{ al.email || '—' }}</td>
            <td>{{ al.telefono || '—' }}</td>
          </tr>
        </tbody>
      </table>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../../services/api';

const alumnos = ref([]);
const cargando = ref(true);
const errorMsg = ref('');

const cargarAlumnos = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const res = await api.get('/alumnos');
    alumnos.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo cargar el padrón de alumnos.';
  } finally {
    cargando.value = false;
  }
};

onMounted(cargarAlumnos);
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
  margin: 0 0 18px;
  color: #64748b;
  font-size: 13px;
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
  padding: 10px;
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