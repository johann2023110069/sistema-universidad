<template>
  <div style="padding: 20px; font-family: sans-serif; border: 1px solid #ccc; border-radius: 8px; background-color: #f9f9f9;">
    <h2>Matrícula de Materias</h2>
    <p>Selecciona las materias que deseas cursar este cuatrimestre:</p>

    <div v-if="cargando" style="margin: 20px 0;">Cargando materias del programa...</div>
    
    <div v-else-if="!materiasDisponibles || materiasDisponibles.length === 0" style="margin: 20px 0; color: #ff0000; font-weight: bold;">
      No hay materias con grupos disponibles asignados a tu programa de estudios.
    </div>

    <div v-else>
      <div v-for="materia in materiasDisponibles" :key="materia.grupo_id" style="margin-bottom: 12px; font-size: 16px;">
        <label style="cursor: pointer; display: flex; align-items: center; gap: 10px;">
          <input type="checkbox" :value="materia" v-model="materiasSeleccionadas" style="width: 18px; height: 18px;" />
          <span>
            <strong>{{ materia.materia || 'Sin nombre' }}</strong> 
            - Grupo: {{ materia.grupo || 'Sin grupo' }}
          </span>
        </label>
      </div>
    </div>

    <div style="margin-top: 30px;">
      <button 
        @click="guardarMatricula" 
        :disabled="materiasSeleccionadas.length === 0 || inscripcionExitosa"
        style="padding: 10px 20px; font-size: 15px; cursor: pointer; background-color: #008CBA; color: white; border: none; border-radius: 4px;"
      >
        Confirmar Inscripción
      </button>
      
      <button 
        v-if="inscripcionExitosa" 
        @click="generarPDF" 
        style="margin-left: 15px; padding: 10px 20px; font-size: 15px; background-color: #4CAF50; color: white; border: none; border-radius: 4px; cursor: pointer;"
      >
        Descargar Comprobante PDF
      </button>
    </div>
  </div>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from 'axios';
import { jsPDF } from "jspdf";
import "jspdf-autotable";

const props = defineProps(['programaId', 'alumnoId']);
const emit = defineEmits(['finalizado']);

const materiasDisponibles = ref([]);
const materiasSeleccionadas = ref([]);
const inscripcionExitosa = ref(false);
const cargando = ref(true);

// Carga las materias filtrando por el programa que seleccionó en la pantalla anterior
const cargarMaterias = async () => {
  try {
    cargando.value = true;
    
    // Convertimos el programaId a número por si acaso llega como string ("1" -> 1)
    const progIdVal = props.programaId ? parseInt(props.programaId, 10) : null;
    
    const url = progIdVal 
      ? `http://localhost:3000/api/matriculas/materias?programa_id=${progIdVal}`
      : 'http://localhost:3000/api/matriculas/materias';
    
    const res = await axios.get(url);
    
    // Aseguramos que res.data sea un arreglo para que no truene el v-for
    materiasDisponibles.value = Array.isArray(res.data) ? res.data : [];
  } catch (err) {
    console.error("Error al obtener materias:", err);
    materiasDisponibles.value = [];
  } finally {
    cargando.value = false;
  }
};

// Registra la inscripción en la base de datos
const guardarMatricula = async () => {
  if (materiasSeleccionadas.value.length === 0) {
    return alert("Por favor, selecciona al menos una materia.");
  }

  try {
    // Aseguramos el envío de datos numéricos limpios
    await axios.post('http://localhost:3000/api/matriculas/registrar', {
      alumno_id: parseInt(props.alumnoId, 10) || 1,
      grupos: materiasSeleccionadas.value.map(m => parseInt(m.grupo_id, 10))
    });
    
    alert('¡Matrícula guardada con éxito en la base de datos!');
    inscripcionExitosa.value = true;
  } catch (err) {
    console.error("Error en la petición:", err);
    alert('Ocurrió un error al guardar tu matrícula en el servidor.');
  }
};

// Genera el documento PDF y avanza al listado de estatus
const generarPDF = () => {
  const doc = new jsPDF();
  
  // Encabezado
  doc.setFont("Helvetica", "bold");
  doc.setFontSize(18);
  doc.text("UNIVERSIDAD - COMPROBANTE DE MATRÍCULA", 20, 20);
  
  doc.setFont("Helvetica", "normal");
  doc.setFontSize(12);
  doc.text(`ID Alumno: ${props.alumnoId || 'N/A'}`, 20, 32);
  doc.text(`Fecha de Registro: ${new Date().toLocaleDateString()}`, 20, 38);
  
  // Tabla de materias inscritas
  const columnas = ["Materia", "Grupo Asignado"];
  const filas = materiasSeleccionadas.value.map(m => [m.materia || 'N/A', m.grupo || 'N/A']);

  doc.autoTable({
    head: [columnas],
    body: filas,
    startY: 45,
    theme: 'grid',
    styles: { fontSize: 10, cellPadding: 4 }
  });

  // Descarga el PDF
  doc.save(`Comprobante_Matricula_${props.alumnoId || 'nuevo'}.pdf`);

  // Le avisa a App.vue que terminamos para mandarlo a la tabla de estatus
  emit('finalizado');
};

onMounted(cargarMaterias);
</script>