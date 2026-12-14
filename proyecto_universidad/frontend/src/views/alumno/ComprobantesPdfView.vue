<template>
  <div class="panel">
    <h2>Mis Inscripciones y Comprobantes PDF</h2>
    <p class="desc">Descarga tu comprobante oficial generado con los datos vigentes de la base de datos.</p>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando historial de inscripciones...</div>

    <div v-else-if="matriculas.length === 0" class="info-msg">
      Aún no tienes inscripciones registradas.
    </div>

    <div v-else class="table-wrap">
      <table class="data-table">
        <thead>
          <tr>
            <th>Folio</th>
            <th>Periodo</th>
            <th>Fecha de registro</th>
            <th>Materias</th>
            <th>Créditos</th>
            <th>Comprobante</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="m in matriculas" :key="m.matricula_id">
            <td>#{{ m.matricula_id }}</td>
            <td><strong>{{ m.periodo_clave }}</strong> · {{ m.periodo_nombre || '' }}</td>
            <td>{{ formatearFecha(m.fecha_registro) }}</td>
            <td>{{ m.total_materias }}</td>
            <td>{{ m.total_creditos }}</td>
            <td>
              <button type="button" class="btn-pdf" @click="descargarPdf(m.matricula_id)">
                Descargar PDF
              </button>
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

const matriculas = ref([]);
const cargando = ref(true);
const errorMsg = ref('');

const cargarMatriculas = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    let usuario = null;
    try {
      usuario = JSON.parse(localStorage.getItem('usuario') || 'null');
    } catch {
      usuario = null;
    }

    const params = {};
    if (usuario?.alumno_id) {
      params.alumno_id = usuario.alumno_id;
    }

    const res = await api.get('/matriculas', { params });
    matriculas.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudieron consultar tus inscripciones.';
  } finally {
    cargando.value = false;
  }
};

const descargarPdf = async (matriculaId) => {
  errorMsg.value = '';
  try {
    const res = await api.get(`/matriculas/${matriculaId}/comprobante-pdf`, {
      responseType: 'blob'
    });
    const url = window.URL.createObjectURL(new Blob([res.data], { type: 'application/pdf' }));
    const link = document.createElement('a');
    link.href = url;
    link.setAttribute('download', `comprobante-inscripcion-${matriculaId}.pdf`);
    document.body.appendChild(link);
    link.click();
    link.remove();
    window.URL.revokeObjectURL(url);
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo descargar el comprobante PDF.';
  }
};

const formatearFecha = (valor) => {
  if (!valor) return 'N/D';
  return new Date(valor).toLocaleString('es-MX');
};

onMounted(cargarMatriculas);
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
  color: #334155;
}

.btn-pdf {
  padding: 7px 12px;
  background: #16a34a;
  color: #ffffff;
  border: none;
  border-radius: 6px;
  font-weight: bold;
  cursor: pointer;
  font-size: 12px;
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
  padding: 12px 0;
}
</style>