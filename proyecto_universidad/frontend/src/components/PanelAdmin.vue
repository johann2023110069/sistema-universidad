<template>
  <div style="padding: 20px;">
    <h1>Panel de Admisión</h1>
    <table border="1" style="width: 100%; border-collapse: collapse; margin-top: 10px;">
      <thead>
        <tr>
          <th>Nombre</th>
          <th>Estatus</th>
          <th>Acciones</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="a in aspirantes" :key="a.id">
          <td style="padding: 8px;">{{ a.nombre }} {{ a.apellidos }}</td>
          <td style="padding: 8px;">{{ a.estatus }}</td>
          <td style="padding: 8px;">
            <button @click="actualizar(a.id, 'Aceptado')">Aceptar</button>
            <button @click="actualizar(a.id, 'Rechazado')">Rechazar</button>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from 'axios';

const aspirantes = ref([]);

const cargarAspirantes = async () => {
  try {
    const res = await axios.get('http://localhost:3000/api/aspirantes');
    aspirantes.value = res.data;
  } catch (err) {
    console.error("Error al cargar aspirantes:", err);
  }
};

const actualizar = async (id, estatus) => {
  try {
    await axios.put(`http://localhost:3000/api/aspirantes/${id}`, { estatus });
    cargarAspirantes(); // Recargamos la lista después de actualizar
  } catch (err) {
    alert("Error al actualizar estatus");
  }
};

onMounted(cargarAspirantes);
</script>