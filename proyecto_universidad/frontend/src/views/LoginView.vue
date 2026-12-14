<template>
  <div class="auth-wrapper">
    <div class="auth-card">
      <div class="auth-header">
        <h1>Sistema Universitario</h1>
        <p>Admisión, Control Escolar e Inteligencia de Negocios</p>
      </div>

      <div class="registro-banner">
        <div>
          <strong>¿Eres aspirante de nuevo ingreso?</strong>
          <p>Registra tu solicitud y sube tu documento (PDF, JPG o PNG).</p>
        </div>
        <router-link to="/registro-aspirante" class="btn-registro">
          Registrarse
        </router-link>
      </div>

      <div class="tabs">
        <button
          type="button"
          :class="['tab-btn', { active: modo === 'login' }]"
          @click="cambiarModo('login')"
        >
          Iniciar Sesión
        </button>
        <button
          type="button"
          :class="['tab-btn', { active: modo === 'activar' }]"
          @click="cambiarModo('activar')"
        >
          Activar Cuenta Alumno
        </button>
      </div>

      <div v-if="mensajeError" class="alert error">{{ mensajeError }}</div>
      <div v-if="mensajeExito" class="alert success">{{ mensajeExito }}</div>

      <form v-if="modo === 'login'" @submit.prevent="iniciarSesion" class="form-box">
        <div class="field">
          <label>Correo electrónico</label>
          <input
            type="email"
            v-model.trim="loginForm.email"
            required
            placeholder="correo@universidad.edu.mx"
          />
        </div>

        <div class="field">
          <label>Contraseña</label>
          <input
            type="password"
            v-model="loginForm.password"
            required
            placeholder="Tu contraseña"
          />
        </div>

        <button type="submit" class="btn-primary" :disabled="cargando">
          {{ cargando ? 'Ingresando...' : 'Entrar al Sistema' }}
        </button>
      </form>

      <form v-else @submit.prevent="activarCuenta" class="form-box">
        <p class="helper-text">
          Si tu solicitud de admisión ya fue marcada como <strong>Aceptada</strong> y tienes matrícula asignada, crea aquí tu contraseña de acceso.
        </p>

        <div class="field">
          <label>Correo electrónico registrado</label>
          <input
            type="email"
            v-model.trim="activarForm.email"
            required
            placeholder="ejemplo@correo.com"
          />
        </div>

        <div class="field">
          <label>Matrícula asignada</label>
          <input
            type="text"
            v-model.trim="activarForm.matricula"
            required
            placeholder="Ej. MAT-1-123"
          />
        </div>

        <div class="field">
          <label>Nueva contraseña (mínimo 8 caracteres)</label>
          <input
            type="password"
            v-model="activarForm.password"
            minlength="8"
            required
            placeholder="Mínimo 8 caracteres"
          />
        </div>

        <button type="submit" class="btn-primary" :disabled="cargando">
          {{ cargando ? 'Activando...' : 'Activar Cuenta' }}
        </button>
      </form>
    </div>
  </div>
</template>

<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import api from '../services/api';

const router = useRouter();
const modo = ref('login');
const cargando = ref(false);
const mensajeError = ref('');
const mensajeExito = ref('');

const loginForm = ref({
  email: '',
  password: ''
});

const activarForm = ref({
  email: '',
  matricula: '',
  password: ''
});

const cambiarModo = (nuevoModo) => {
  modo.value = nuevoModo;
  mensajeError.value = '';
  mensajeExito.value = '';
};

const iniciarSesion = async () => {
  mensajeError.value = '';
  mensajeExito.value = '';
  cargando.value = true;
  try {
    const res = await api.post('/auth/login', {
      email: loginForm.value.email,
      password: loginForm.value.password
    });

    const { token, usuario } = res.data;
    localStorage.setItem('token', token);
    localStorage.setItem('usuario', JSON.stringify(usuario));

    if (usuario.rol === 'admin') {
      router.push('/admin/resumen');
    } else {
      router.push('/alumno/inicio');
    }
  } catch (err) {
    mensajeError.value = err.response?.data?.error || 'No se pudo iniciar sesión.';
  } finally {
    cargando.value = false;
  }
};

const activarCuenta = async () => {
  mensajeError.value = '';
  mensajeExito.value = '';
  cargando.value = true;
  try {
    const res = await api.post('/auth/activar-alumno', {
      email: activarForm.value.email,
      matricula: activarForm.value.matricula,
      password: activarForm.value.password
    });
    mensajeExito.value = res.data.message || 'Cuenta activada. Ya puedes iniciar sesión.';
    loginForm.value.email = activarForm.value.email;
    modo.value = 'login';
  } catch (err) {
    mensajeError.value = err.response?.data?.error || 'No se pudo activar la cuenta.';
  } finally {
    cargando.value = false;
  }
};
</script>

<style scoped>
.auth-wrapper {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 20px;
}

.auth-card {
  width: 100%;
  max-width: 450px;
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 28px;
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.06);
}

.auth-header {
  text-align: center;
  margin-bottom: 18px;
}

.auth-header h1 {
  margin: 0 0 6px;
  font-size: 22px;
  color: #0f172a;
}

.auth-header p {
  margin: 0;
  font-size: 13px;
  color: #64748b;
}

.registro-banner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 12px;
  background: #f0f9ff;
  border: 1px solid #bae6fd;
  border-radius: 8px;
  padding: 12px 14px;
  margin-bottom: 18px;
}

.registro-banner strong {
  font-size: 13px;
  color: #0369a1;
  display: block;
}

.registro-banner p {
  margin: 2px 0 0;
  font-size: 12px;
  color: #334155;
}

.btn-registro {
  background: #16a34a;
  color: #ffffff;
  text-decoration: none;
  padding: 8px 13px;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
  white-space: nowrap;
}

.tabs {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 8px;
  margin-bottom: 18px;
}

.tab-btn {
  padding: 9px;
  border: 1px solid #cbd5e1;
  background: #f8fafc;
  color: #334155;
  border-radius: 6px;
  cursor: pointer;
  font-weight: bold;
  font-size: 13px;
}

.tab-btn.active {
  background: #0284c7;
  color: #ffffff;
  border-color: #0284c7;
}

.form-box {
  display: flex;
  flex-direction: column;
  gap: 14px;
}

.field {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.field label {
  font-size: 13px;
  font-weight: bold;
  color: #334155;
}

.field input {
  padding: 10px;
  border: 1px solid #cbd5e1;
  border-radius: 6px;
  font-size: 14px;
}

.helper-text {
  margin: 0;
  font-size: 13px;
  color: #475569;
  line-height: 1.4;
}

.btn-primary {
  padding: 11px;
  border: none;
  border-radius: 6px;
  background: #0284c7;
  color: #ffffff;
  font-weight: bold;
  font-size: 15px;
  cursor: pointer;
}

.btn-primary:disabled {
  opacity: 0.65;
  cursor: not-allowed;
}

.alert {
  padding: 10px 12px;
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
</style>