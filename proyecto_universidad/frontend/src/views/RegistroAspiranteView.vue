<template>
  <div class="registro-wrapper">
    <div class="registro-card">
      <div class="top-bar">
        <h2>Registro de Aspirante</h2>
        <router-link to="/login" class="link-back">Volver al Login</router-link>
      </div>

      <p class="subtitle">
        Completa tu solicitud de admisión, datos socioeconómicos y adjunta tu documento en PDF, JPG o PNG (máximo 5 MB).
      </p>

      <div v-if="mensajeError" class="alert error">{{ mensajeError }}</div>
      <div v-if="mensajeExito" class="alert success">
        {{ mensajeExito }}
        <div class="post-actions">
          <router-link to="/login" class="btn-secondary">Ir a Iniciar Sesión</router-link>
        </div>
      </div>

      <form @submit.prevent="enviarSolicitud" class="form-grid">
        <div class="field full">
          <label>Carrera de interés *</label>
          <select v-model="form.programa_id" required>
            <option value="" disabled>Selecciona una carrera</option>
            <option v-for="prog in programas" :key="prog.id" :value="prog.id">
              {{ prog.nombre }}
            </option>
          </select>
        </div>

        <div class="field">
          <label>Nombre(s) *</label>
          <input type="text" v-model.trim="form.nombre" required placeholder="Ej. Ana María" />
        </div>

        <div class="field">
          <label>Apellidos *</label>
          <input type="text" v-model.trim="form.apellidos" required placeholder="Ej. López Pérez" />
        </div>

        <div class="field">
          <label>Correo electrónico *</label>
          <input type="email" v-model.trim="form.email" required placeholder="aspirante@correo.com" />
        </div>

        <div class="field">
          <label>Teléfono</label>
          <input type="tel" v-model.trim="form.telefono" placeholder="2221234567" />
        </div>

        <div class="field">
          <label>Edad *</label>
          <input type="number" min="15" max="70" v-model.number="form.edad" required />
        </div>

        <div class="field">
          <label>Estado de procedencia *</label>
          <select v-model="form.estado_procedencia" required>
            <option value="Puebla">Puebla</option>
            <option value="Tlaxcala">Tlaxcala</option>
            <option value="CDMX">CDMX</option>
            <option value="Morelos">Morelos</option>
            <option value="Hidalgo">Hidalgo</option>
            <option value="Veracruz">Veracruz</option>
          </select>
        </div>

        <div class="field">
          <label>Municipio / Alcaldía *</label>
          <input
            type="text"
            v-model.trim="form.municipio"
            required
            placeholder="Ej. Puebla, San Martín Texmelucan, Atlixco"
          />
        </div>

        <div class="field">
          <label>Promedio de bachillerato (0 - 10) *</label>
          <input
            type="number"
            step="0.01"
            min="0"
            max="10"
            v-model.number="form.promedio_bachillerato"
            required
          />
        </div>

        <div class="field full">
          <label>Ingreso familiar mensual estimado ($ MXN) *</label>
          <input
            type="number"
            step="100"
            min="0"
            v-model.number="form.ingreso_familiar_mensual"
            required
          />
        </div>

        <div class="field">
          <label>Tipo de documento</label>
          <select v-model="form.tipo_documento">
            <option value="Admisión">Solicitud / Expediente de Admisión</option>
            <option value="Certificado Bachillerato">Certificado de Bachillerato</option>
            <option value="CURP / Acta">CURP o Acta de Nacimiento</option>
          </select>
        </div>

        <div class="field">
          <label>Archivo (PDF, JPG, PNG · máx 5 MB) *</label>
          <input
            ref="fileInput"
            type="file"
            accept=".pdf,.jpg,.jpeg,.png,application/pdf,image/jpeg,image/png"
            required
            @change="onFileChange"
          />
        </div>

        <div class="full">
          <button type="submit" class="btn-primary" :disabled="enviando">
            {{ enviando ? 'Enviando solicitud...' : 'Enviar Solicitud de Admisión' }}
          </button>
        </div>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import api from '../services/api';

const programas = ref([]);
const fileInput = ref(null);
const archivo = ref(null);
const enviando = ref(false);
const mensajeError = ref('');
const mensajeExito = ref('');

const form = ref({
  programa_id: '',
  nombre: '',
  apellidos: '',
  email: '',
  telefono: '',
  edad: 18,
  estado_procedencia: 'Puebla',
  municipio: 'Puebla',
  promedio_bachillerato: 8.5,
  ingreso_familiar_mensual: 14000,
  tipo_documento: 'Admisión'
});

const cargarProgramas = async () => {
  try {
    const res = await api.get('/programas');
    programas.value = Array.isArray(res.data) ? res.data : [];
  } catch {
    mensajeError.value = 'No se pudieron cargar las carreras disponibles.';
  }
};

const onFileChange = (event) => {
  mensajeError.value = '';
  const seleccionado = event.target.files?.[0] || null;
  if (!seleccionado) {
    archivo.value = null;
    return;
  }

  const tiposPermitidos = ['application/pdf', 'image/jpeg', 'image/png'];
  const maxBytes = 5 * 1024 * 1024;

  if (!tiposPermitidos.includes(seleccionado.type)) {
    mensajeError.value = 'Solo se permiten archivos PDF, JPG o PNG.';
    event.target.value = '';
    archivo.value = null;
    return;
  }

  if (seleccionado.size > maxBytes) {
    mensajeError.value = 'El archivo supera el límite máximo de 5 MB.';
    event.target.value = '';
    archivo.value = null;
    return;
  }

  archivo.value = seleccionado;
};

const enviarSolicitud = async () => {
  mensajeError.value = '';
  mensajeExito.value = '';

  if (!archivo.value) {
    mensajeError.value = 'Debes seleccionar un archivo PDF, JPG o PNG.';
    return;
  }

  enviando.value = true;
  try {
    const payload = new FormData();
    payload.append('programa_id', form.value.programa_id);
    payload.append('nombre', form.value.nombre);
    payload.append('apellidos', form.value.apellidos);
    payload.append('email', form.value.email);
    payload.append('telefono', form.value.telefono);
    payload.append('edad', form.value.edad);
    payload.append('estado_procedencia', form.value.estado_procedencia);
    payload.append('municipio', form.value.municipio);
    payload.append('promedio_bachillerato', form.value.promedio_bachillerato);
    payload.append('ingreso_familiar_mensual', form.value.ingreso_familiar_mensual);
    payload.append('tipo_documento', form.value.tipo_documento);
    payload.append('documento', archivo.value);

    const res = await api.post('/aspirantes', payload, {
      headers: { 'Content-Type': 'multipart/form-data' }
    });

    mensajeExito.value = res.data.message || 'Solicitud registrada con estatus Pendiente.';
    form.value = {
      programa_id: '',
      nombre: '',
      apellidos: '',
      email: '',
      telefono: '',
      edad: 18,
      estado_procedencia: 'Puebla',
      municipio: 'Puebla',
      promedio_bachillerato: 8.5,
      ingreso_familiar_mensual: 14000,
      tipo_documento: 'Admisión'
    };
    archivo.value = null;
    if (fileInput.value) fileInput.value.value = '';
  } catch (err) {
    mensajeError.value = err.response?.data?.error || 'No se pudo enviar la solicitud.';
  } finally {
    enviando.value = false;
  }
};

onMounted(cargarProgramas);
</script>

<style scoped>
.registro-wrapper {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 24px;
}

.registro-card {
  width: 100%;
  max-width: 660px;
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 28px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
}

.top-bar {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.top-bar h2 {
  margin: 0;
  font-size: 22px;
  color: #0f172a;
}

.link-back {
  color: #0284c7;
  text-decoration: none;
  font-size: 13px;
  font-weight: bold;
}

.subtitle {
  margin: 0 0 18px;
  font-size: 13px;
  color: #64748b;
}

.form-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 14px;
}

.field {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.field.full,
.full {
  grid-column: 1 / -1;
}

.field label {
  font-size: 13px;
  font-weight: bold;
  color: #334155;
}

.field input,
.field select {
  padding: 9px 10px;
  border: 1px solid #cbd5e1;
  border-radius: 6px;
  font-size: 14px;
}

.btn-primary {
  width: 100%;
  padding: 11px;
  border: none;
  border-radius: 6px;
  background: #0284c7;
  color: #ffffff;
  font-weight: bold;
  font-size: 15px;
  cursor: pointer;
}

.btn-secondary {
  display: inline-block;
  margin-top: 8px;
  padding: 7px 12px;
  background: #0f172a;
  color: #ffffff;
  text-decoration: none;
  border-radius: 6px;
  font-size: 12px;
  font-weight: bold;
}

.alert {
  padding: 11px 14px;
  border-radius: 6px;
  font-size: 13px;
  margin-bottom: 14px;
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

@media (max-width: 600px) {
  .form-grid {
    grid-template-columns: 1fr;
  }
}
</style>