<template>
  <div class="panel">
    <div class="header-row">
      <div>
        <h2>Inscripción de Materias</h2>
        <p class="desc">Filtra por cuatrimestre, revisa cupos y horarios, y envía tu carga académica.</p>
      </div>

      <div class="filter-box">
        <label for="filtro-cuatri">Cuatrimestre:</label>
        <select id="filtro-cuatri" v-model="cuatrimestreFiltro" @change="cargarMaterias">
          <option value="">Todos (1 al 10)</option>
          <option v-for="c in 10" :key="c" :value="c">{{ c }}° Cuatrimestre</option>
        </select>
      </div>
    </div>

    <div v-if="mensajeError" class="alert error">{{ mensajeError }}</div>
    <div v-if="mensajeExito" class="alert success">
      <strong>{{ mensajeExito }}</strong>
      <div v-if="matriculaCreadaId" class="mt-8">
        <button type="button" class="btn-pdf" @click="descargarPdf(matriculaCreadaId)">
          Descargar Comprobante PDF Oficial
        </button>
      </div>
    </div>

    <div v-if="cargando" class="info-msg">Cargando catálogo de materias y grupos...</div>

    <div v-else-if="materias.length === 0" class="info-msg">
      No hay grupos disponibles para el filtro seleccionado.
    </div>

    <div v-else class="table-wrap">
      <table class="data-table">
        <thead>
          <tr>
            <th>Sel.</th>
            <th>Cuatri</th>
            <th>Materia</th>
            <th>Grupo</th>
            <th>Créditos</th>
            <th>Cupo disp.</th>
            <th>Horario / Aula</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="item in materias" :key="item.grupo_id">
            <td>
              <input
                type="checkbox"
                :value="item.grupo_id"
                v-model="gruposSeleccionados"
                :disabled="Number(item.cupos_disponibles) <= 0 || guardando"
              />
            </td>
            <td>{{ item.cuatrimestre }}°</td>
            <td><strong>{{ item.materia }}</strong></td>
            <td>{{ item.grupo }}</td>
            <td>{{ item.creditos }}</td>
            <td>
              <span :class="Number(item.cupos_disponibles) > 0 ? 'badge-ok' : 'badge-full'">
                {{ item.cupos_disponibles }} / {{ item.cupo_maximo }}
              </span>
            </td>
            <td class="horario-col">{{ item.horario_resumen || 'Por asignar' }}</td>
          </tr>
        </tbody>
      </table>
    </div>

    <div class="footer-actions">
      <span>Grupos seleccionados: <strong>{{ gruposSeleccionados.length }}</strong></span>
      <button
        type="button"
        class="btn-primary"
        :disabled="gruposSeleccionados.length === 0 || guardando"
        @click="confirmarInscripcion"
      >
        {{ guardando ? 'Registrando...' : 'Confirmar Inscripción' }}
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../../services/api';

const usuario = ref(null);
const materias = ref([]);
const gruposSeleccionados = ref([]);
const cuatrimestreFiltro = ref('');
const cargando = ref(true);
const guardando = ref(false);
const mensajeError = ref('');
const mensajeExito = ref('');
const matriculaCreadaId = ref(null);

const cargarUsuario = () => {
  try {
    usuario.value = JSON.parse(localStorage.getItem('usuario') || 'null');
  } catch {
    usuario.value = null;
  }
};

const cargarMaterias = async () => {
  cargando.value = true;
  mensajeError.value = '';
  try {
    const params = {};
    if (usuario.value?.programa_id) {
      params.programa_id = usuario.value.programa_id;
    }
    if (cuatrimestreFiltro.value) {
      params.semestre = cuatrimestreFiltro.value;
    }
    const res = await api.get('/matriculas/materias', { params });
    materias.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    mensajeError.value = err.response?.data?.error || 'No se pudieron cargar las materias.';
  } finally {
    cargando.value = false;
  }
};

const confirmarInscripcion = async () => {
  mensajeError.value = '';
  mensajeExito.value = '';
  matriculaCreadaId.value = null;

  if (!usuario.value?.alumno_id) {
    mensajeError.value = 'Tu usuario no tiene un expediente de alumno vinculado.';
    return;
  }

  guardando.value = true;
  try {
    const res = await api.post('/matriculas/registrar', {
      alumno_id: Number(usuario.value.alumno_id),
      grupos: gruposSeleccionados.value.map((id) => Number(id))
    });

    mensajeExito.value = `${res.data.message} (Periodo ${res.data.periodo})`;
    matriculaCreadaId.value = res.data.matricula_id || null;
    gruposSeleccionados.value = [];
    await cargarMaterias();
  } catch (err) {
    mensajeError.value = err.response?.data?.error || 'No se pudo completar la inscripción.';
  } finally {
    guardando.value = false;
  }
};

const descargarPdf = async (matriculaId) => {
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
    mensajeError.value = err.response?.data?.error || 'No se pudo descargar el comprobante PDF.';
  }
};

onMounted(async () => {
  cargarUsuario();
  await cargarMaterias();
});
</script>

<style scoped>
.panel {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 24px;
}

.header-row {
  display: flex;
  flex-wrap: wrap;
  justify-content: space-between;
  align-items: flex-end;
  gap: 14px;
  margin-bottom: 18px;
}

.header-row h2 {
  margin: 0 0 4px;
}

.desc {
  margin: 0;
  color: #64748b;
  font-size: 13px;
}

.filter-box {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 13px;
  font-weight: bold;
}

.filter-box select {
  padding: 8px 10px;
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
  padding: 10px;
  border-bottom: 1px solid #e5e7eb;
  text-align: left;
}

.data-table th {
  background: #f8fafc;
  color: #334155;
}

.horario-col {
  color: #475569;
  font-size: 12px;
}

.badge-ok {
  background: #dcfce7;
  color: #166534;
  padding: 3px 8px;
  border-radius: 999px;
  font-weight: bold;
  font-size: 12px;
}

.badge-full {
  background: #fee2e2;
  color: #991b1b;
  padding: 3px 8px;
  border-radius: 999px;
  font-weight: bold;
  font-size: 12px;
}

.footer-actions {
  margin-top: 20px;
  padding-top: 16px;
  border-top: 1px solid #e5e7eb;
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 12px;
}

.btn-primary {
  padding: 10px 18px;
  background: #0284c7;
  color: #ffffff;
  border: none;
  border-radius: 6px;
  font-weight: bold;
  cursor: pointer;
}

.btn-primary:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn-pdf {
  padding: 8px 14px;
  background: #16a34a;
  color: #ffffff;
  border: none;
  border-radius: 6px;
  font-weight: bold;
  cursor: pointer;
}

.mt-8 {
  margin-top: 8px;
}

.alert {
  padding: 12px 14px;
  border-radius: 6px;
  margin-bottom: 16px;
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
  padding: 12px 0;
}
</style>