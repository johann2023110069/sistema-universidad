<template>
  <div class="panel">
    <h2>Revisión de Documentos de Admisión</h2>
    <p class="desc">Consulta los archivos cargados por aspirantes, descárgalos de forma segura y actualiza su estatus.</p>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Cargando documentos...</div>

    <div v-else class="table-wrap">
      <table class="data-table">
        <thead>
          <tr>
            <th>ID</th>
            <th>Aspirante</th>
            <th>Carrera</th>
            <th>Tipo</th>
            <th>Estatus</th>
            <th>Archivo</th>
            <th>Dictamen</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="doc in documentos" :key="doc.id">
            <td>#{{ doc.id }}</td>
            <td><strong>{{ doc.aspirante_nombre }}</strong></td>
            <td>{{ doc.programa_nombre }}</td>
            <td>{{ doc.tipo_documento }}</td>
            <td>{{ doc.estatus }}</td>
            <td>
              <button type="button" class="btn-link" @click="verArchivo(doc.id, doc.ruta_archivo)">
                Abrir archivo
              </button>
            </td>
            <td class="acciones-col">
              <button type="button" class="btn-ok" @click="actualizarDoc(doc.id, 'Aprobado')">Aprobar</button>
              <button type="button" class="btn-bad" @click="actualizarDoc(doc.id, 'Rechazado')">Rechazar</button>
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

const documentos = ref([]);
const cargando = ref(true);
const errorMsg = ref('');

const cargarDocumentos = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const res = await api.get('/documentos');
    documentos.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudieron cargar los documentos.';
  } finally {
    cargando.value = false;
  }
};

const actualizarDoc = async (id, estatus) => {
  errorMsg.value = '';
  try {
    await api.put(`/documentos/${id}/estatus`, { estatus });
    await cargarDocumentos();
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo actualizar el documento.';
  }
};

const verArchivo = async (id, rutaArchivo) => {
  errorMsg.value = '';
  try {
    const res = await api.get(`/documentos/${id}/archivo`, { responseType: 'blob' });
    const mime = res.headers['content-type'] || 'application/octet-stream';
    const blob = new Blob([res.data], { type: mime });
    const url = window.URL.createObjectURL(blob);
    const nombre = (rutaArchivo || '').split(/[\\/]/).pop() || `documento-${id}`;
    const link = document.createElement('a');
    link.href = url;
    link.setAttribute('download', nombre);
    document.body.appendChild(link);
    link.click();
    link.remove();
    window.URL.revokeObjectURL(url);
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo obtener el archivo.';
  }
};

onMounted(cargarDocumentos);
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
  padding: 9px;
  border-bottom: 1px solid #e5e7eb;
  text-align: left;
}

.data-table th {
  background: #f8fafc;
}

.acciones-col {
  display: flex;
  gap: 6px;
}

.btn-link {
  background: transparent;
  border: 1px solid #0284c7;
  color: #0284c7;
  border-radius: 5px;
  padding: 5px 9px;
  font-size: 12px;
  font-weight: bold;
  cursor: pointer;
}

.btn-ok,
.btn-bad {
  border: none;
  border-radius: 5px;
  padding: 6px 10px;
  font-size: 12px;
  font-weight: bold;
  cursor: pointer;
  color: #ffffff;
}

.btn-ok {
  background: #16a34a;
}

.btn-bad {
  background: #dc2626;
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