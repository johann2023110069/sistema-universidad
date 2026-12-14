<template>
  <div class="panel">
    <div class="head">
      <div>
        <h2>Gestión de Aspirantes</h2>
        <p class="desc">
          Los aspirantes aceptados pasan automáticamente a <strong>Alumnos</strong> y salen de esta lista; los rechazados se muestran abajo.
        </p>
      </div>
      <button type="button" class="btn-secondary" @click="cargarAspirantes">Actualizar</button>
    </div>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="exitoMsg" class="alert success">{{ exitoMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando aspirantes...</div>

    <template v-else>
      <h3 class="section-title">Aspirantes Pendientes ({{ pendientes.length }})</h3>

      <div v-if="pendientes.length === 0" class="empty-box">
        No hay aspirantes pendientes de dictamen por el momento.
      </div>

      <div v-else class="table-wrap">
        <table class="data-table">
          <thead>
            <tr>
              <th>Folio</th>
              <th>Nombre completo</th>
              <th>Correo</th>
              <th>Carrera</th>
              <th>Estatus</th>
              <th>Observación / Motivo</th>
              <th>Acciones</th>
            </tr>
          </thead>
          <tbody>
            <tr v-for="asp in pendientes" :key="asp.id">
              <td>#{{ asp.id }}</td>
              <td><strong>{{ asp.nombre }} {{ asp.apellidos }}</strong></td>
              <td>{{ asp.email }}</td>
              <td>{{ asp.programa_nombre }}</td>
              <td><span class="badge warn">Pendiente</span></td>
              <td>
                <input
                  type="text"
                  class="obs-input"
                  v-model="observaciones[asp.id]"
                  placeholder="Motivo o nota..."
                />
              </td>
              <td class="acciones-col">
                <button
                  type="button"
                  class="btn-accept"
                  :disabled="procesandoId === asp.id"
                  @click="cambiarEstatus(asp.id, 'Aceptado')"
                >
                  Aceptar
                </button>
                <button
                  type="button"
                  class="btn-reject"
                  :disabled="procesandoId === asp.id"
                  @click="cambiarEstatus(asp.id, 'Rechazado')"
                >
                  Rechazar
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <div class="rejected-section">
        <h3 class="section-title rejected-title">Lista de Aspirantes Rechazados ({{ rechazados.length }})</h3>

        <div v-if="rechazados.length === 0" class="empty-box">
          No hay aspirantes rechazados.
        </div>

        <div v-else class="table-wrap">
          <table class="data-table">
            <thead>
              <tr>
                <th>Folio</th>
                <th>Nombre completo</th>
                <th>Correo</th>
                <th>Carrera</th>
                <th>Estatus</th>
                <th>Observación / Motivo</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="asp in rechazados" :key="asp.id">
                <td>#{{ asp.id }}</td>
                <td><strong>{{ asp.nombre }} {{ asp.apellidos }}</strong></td>
                <td>{{ asp.email }}</td>
                <td>{{ asp.programa_nombre }}</td>
                <td><span class="badge bad">Rechazado</span></td>
                <td>{{ asp.observaciones_admin || 'Sin observación' }}</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </template>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue';
import api from '../../services/api';

const aspirantes = ref([]);
const observaciones = ref({});
const cargando = ref(true);
const procesandoId = ref(null);
const errorMsg = ref('');
const exitoMsg = ref('');

const pendientes = computed(() =>
  aspirantes.value.filter((a) => (a.estatus || 'Pendiente') === 'Pendiente')
);

const rechazados = computed(() =>
  aspirantes.value.filter((a) => a.estatus === 'Rechazado')
);

const cargarAspirantes = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const res = await api.get('/aspirantes');
    const lista = Array.isArray(res.data) ? res.data : [];
    aspirantes.value = lista;
    const mapa = {};
    lista.forEach((a) => {
      mapa[a.id] = a.observaciones_admin || '';
    });
    observaciones.value = mapa;
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudieron cargar los aspirantes.';
  } finally {
    cargando.value = false;
  }
};

const cambiarEstatus = async (id, estatus) => {
  errorMsg.value = '';
  exitoMsg.value = '';
  procesandoId.value = id;
  try {
    const res = await api.put(`/aspirantes/${id}`, {
      estatus,
      observaciones_admin: observaciones.value[id] || ''
    });
    exitoMsg.value =
      estatus === 'Aceptado'
        ? `${res.data.message || 'Aspirante aceptado.'} Ya se envió a Alumnos.`
        : `${res.data.message || 'Aspirante rechazado.'} Se movió a la lista de rechazados.`;
    await cargarAspirantes();
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo actualizar el estatus.';
  } finally {
    procesandoId.value = null;
  }
};

onMounted(cargarAspirantes);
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
  justify-content: space-between;
  align-items: center;
  gap: 12px;
  margin-bottom: 18px;
}

.head h2 {
  margin: 0 0 4px;
}

.desc {
  margin: 0;
  color: #64748b;
  font-size: 13px;
}

.section-title {
  margin: 18px 0 10px;
  font-size: 16px;
  color: #0f172a;
}

.rejected-section {
  margin-top: 32px;
  padding-top: 18px;
  border-top: 2px solid #fecaca;
}

.rejected-title {
  color: #991b1b;
}

.empty-box {
  background: #f8fafc;
  border: 1px dashed #cbd5e1;
  border-radius: 8px;
  padding: 14px;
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
  padding: 9px;
  border-bottom: 1px solid #e5e7eb;
  text-align: left;
}

.data-table th {
  background: #f8fafc;
}

.obs-input {
  width: 160px;
  padding: 5px 8px;
  border: 1px solid #cbd5e1;
  border-radius: 5px;
  font-size: 12px;
}

.acciones-col {
  display: flex;
  gap: 6px;
}

.btn-accept,
.btn-reject,
.btn-secondary {
  padding: 6px 10px;
  border: none;
  border-radius: 5px;
  font-size: 12px;
  font-weight: bold;
  cursor: pointer;
}

.btn-accept {
  background: #16a34a;
  color: #ffffff;
}

.btn-reject {
  background: #dc2626;
  color: #ffffff;
}

.btn-secondary {
  background: #f1f5f9;
  color: #0f172a;
  border: 1px solid #cbd5e1;
}

.badge {
  padding: 3px 8px;
  border-radius: 999px;
  font-size: 11px;
  font-weight: bold;
}

.badge.bad {
  background: #fee2e2;
  color: #991b1b;
}

.badge.warn {
  background: #fef3c7;
  color: #92400e;
}

.alert {
  padding: 11px 14px;
  border-radius: 6px;
  margin-bottom: 14px;
  font-size: 13px;
}

.alert.error {
  background: #fef2f2;
  color: #b91c1c;
  border: 1px solid #fecaca;
}

.alert.success {
  background: #f0fdf4;
  color: #15803d;
  border: 1px solid #bbf7d0;
}

.info-msg {
  color: #475569;
}
</style>