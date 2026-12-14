<template>
  <div class="bi-panel">
    <div class="head">
      <div>
        <h2>Dashboard de Inteligencia de Negocios (BI)</h2>
        <p class="desc">
          Haz clic en cualquiera de las 6 gráficas para abrir el análisis riguroso (Clustering K-Means, procedencia, promedio e ingreso familiar).
        </p>
      </div>
      <div class="head-actions">
        <button type="button" class="btn-kmeans" @click="abrirModal('kmeans')">
          Ver Análisis K-Means Completo
        </button>
        <button type="button" class="btn-reset" @click="limpiarFiltros">Limpiar Filtros</button>
      </div>
    </div>

    <!-- Filtros -->
    <div class="filters-grid">
      <div class="field">
        <label>Periodo académico</label>
        <select v-model="filtros.periodo_id" @change="cargarDashboard">
          <option value="">Todos los periodos</option>
          <option v-for="per in periodos" :key="per.id" :value="per.id">
            {{ per.clave }} — {{ per.nombre }}
          </option>
        </select>
      </div>

      <div class="field">
        <label>Carrera</label>
        <select v-model="filtros.programa_id" @change="cargarDashboard">
          <option value="">Todas las carreras</option>
          <option v-for="prog in programas" :key="prog.id" :value="prog.id">
            {{ prog.nombre }}
          </option>
        </select>
      </div>

      <div class="field">
        <label>Fecha inicio</label>
        <input type="date" v-model="filtros.fecha_inicio" @change="cargarDashboard" />
      </div>

      <div class="field">
        <label>Fecha fin</label>
        <input type="date" v-model="filtros.fecha_fin" @change="cargarDashboard" />
      </div>
    </div>

    <div v-if="errorMsg" class="alert error">{{ errorMsg }}</div>
    <div v-if="cargando" class="info-msg">Calculando indicadores, segmentación K-Means y gráficas...</div>

    <template v-else>
      <!-- KPIs -->
      <div class="kpi-grid">
        <div class="kpi-box">
          <span>Aspirantes</span>
          <strong>{{ kpis.total_aspirantes ?? 0 }}</strong>
        </div>
        <div class="kpi-box">
          <span>Aceptados / Rechazados</span>
          <strong>
            <span class="ok">{{ kpis.aceptados ?? 0 }}</span> /
            <span class="bad">{{ kpis.rechazados ?? 0 }}</span>
          </strong>
        </div>
        <div class="kpi-box">
          <span>Tasa Aceptación</span>
          <strong>{{ kpis.tasa_aceptacion ?? 0 }}%</strong>
        </div>
        <div class="kpi-box">
          <span>Promedio Bachillerato</span>
          <strong>{{ kpis.promedio_general ?? 0 }}</strong>
        </div>
        <div class="kpi-box">
          <span>Ingreso Familiar Prom.</span>
          <strong>${{ formatearMoneda(kpis.ingreso_promedio) }}</strong>
        </div>
        <div class="kpi-box">
          <span>Edad Promedio</span>
          <strong>{{ kpis.edad_promedio ?? 0 }} años</strong>
        </div>
        <div class="kpi-box">
          <span>Alumnos / Matrículas</span>
          <strong>{{ kpis.total_alumnos ?? 0 }} / {{ kpis.total_matriculas ?? 0 }}</strong>
        </div>
        <div class="kpi-box">
          <span>Clústeres K-Means</span>
          <strong>K = {{ kmeans.k || 3 }} ({{ kmeans.iteraciones || 0 }} iter.)</strong>
        </div>
      </div>

      <!-- 6 Gráficas Resumen (clicables para profundizar) -->
      <div class="charts-grid">
        <div class="chart-card clickable" @click="abrirModal('geografico')">
          <div class="card-top">
            <h3>1. Aspirantes por Carrera</h3>
            <span class="pill-detail">Clic: Ver por Municipio y Estado</span>
          </div>
          <div class="chart-box">
            <Bar :data="dataAspirantesCarrera" :options="opcionesBarra" />
          </div>
        </div>

        <div class="chart-card clickable" @click="abrirModal('kmeans')">
          <div class="card-top">
            <h3>2. Estados de Admisión</h3>
            <span class="pill-detail">Clic: Ver Clústeres K-Means</span>
          </div>
          <div class="chart-box">
            <Doughnut :data="dataEstadosAdmision" :options="opcionesDona" />
          </div>
        </div>

        <div class="chart-card clickable" @click="abrirModal('edad_geografico')">
          <div class="card-top">
            <h3>3. Registros de Aspirantes por Mes</h3>
            <span class="pill-detail">Clic: Ver Región Centro de México</span>
          </div>
          <div class="chart-box">
            <Line :data="dataAspirantesMes" :options="opcionesLinea" />
          </div>
        </div>

        <div class="chart-card clickable" @click="abrirModal('rendimiento')">
          <div class="card-top">
            <h3>4. Materias con Mayor Demanda</h3>
            <span class="pill-detail">Clic: Ver Promedio vs Admisión</span>
          </div>
          <div class="chart-box">
            <Bar :data="dataMateriasDemanda" :options="opcionesBarra" />
          </div>
        </div>

        <div class="chart-card clickable" @click="abrirModal('rendimiento')">
          <div class="card-top">
            <h3>5. Tasa de Aceptación por Carrera (%)</h3>
            <span class="pill-detail">Clic: Ver Impacto de Promedio</span>
          </div>
          <div class="chart-box">
            <Bar :data="dataTasaCarrera" :options="opcionesBarra" />
          </div>
        </div>

        <div class="chart-card clickable" @click="abrirModal('socioeconomico')">
          <div class="card-top">
            <h3>6. Matrículas por Periodo Académico</h3>
            <span class="pill-detail">Clic: Ver Ingreso Familiar y Pago</span>
          </div>
          <div class="chart-box">
            <Bar :data="dataMatriculasPeriodo" :options="opcionesBarra" />
          </div>
        </div>
      </div>
    </template>

    <!-- MODAL DE ANÁLISIS RIGUROSO (K-MEANS + VARIABLES MULTIDIMENSIONALES) -->
    <div v-if="modalAbierto" class="modal-backdrop" @click.self="cerrarModal">
      <div class="modal-window">
        <div class="modal-header">
          <div>
            <h2>Análisis Riguroso de Inteligencia de Negocios (K-Means & Variables)</h2>
            <p class="modal-sub">
              Modelo K-Means (K={{ kmeans.k }}, iteraciones={{ kmeans.iteraciones }}, inercia WCSS={{ kmeans.inercia }}) sobre Promedio Bachillerato, Ingreso Familiar y Edad.
            </p>
          </div>
          <button type="button" class="btn-close" @click="cerrarModal">Cerrar ✕</button>
        </div>

        <div class="modal-tabs">
          <button
            type="button"
            :class="['m-tab', { active: tabModal === 'kmeans' }]"
            @click="tabModal = 'kmeans'"
          >
            Segmentación K-Means (Dispersión y Centroides)
          </button>
          <button
            type="button"
            :class="['m-tab', { active: tabModal === 'geografico' || tabModal === 'edad_geografico' }]"
            @click="tabModal = 'geografico'"
          >
            Municipios de Puebla y Estados Vecinos
          </button>
          <button
            type="button"
            :class="['m-tab', { active: tabModal === 'socioeconomico' }]"
            @click="tabModal = 'socioeconomico'"
          >
            Ingreso Familiar vs. Viabilidad de Pago
          </button>
          <button
            type="button"
            :class="['m-tab', { active: tabModal === 'rendimiento' }]"
            @click="tabModal = 'rendimiento'"
          >
            Promedio Bachillerato vs. Admisión
          </button>
        </div>

        <div class="modal-body">
          <!-- TAB 1: K-MEANS -->
          <div v-if="tabModal === 'kmeans'">
            <div class="two-cols">
              <div class="detail-card">
                <h4>Dispersión 2D K-Means: Promedio Bachillerato vs. Ingreso Familiar ($ MXN)</h4>
                <p class="hint">Cada punto representa un aspirante real de la BD; las estrellas grandes son los centroides calculados.</p>
                <div class="chart-box-lg">
                  <Scatter :data="dataScatterKMeans" :options="opcionesScatter" />
                </div>
              </div>

              <div class="detail-card">
                <h4>Volumen y Tasa de Aceptación por Clúster</h4>
                <p class="hint">Comparativa de aspirantes agrupados y su probabilidad de aceptación.</p>
                <div class="chart-box-lg">
                  <Bar :data="dataResumenClusters" :options="opcionesAgrupadas" />
                </div>
              </div>
            </div>

            <div class="table-card">
              <h4>Tabla de Centroides e Interpretación de Perfiles (K-Means)</h4>
              <table class="data-table">
                <thead>
                  <tr>
                    <th>Perfil / Clúster</th>
                    <th>Aspirantes</th>
                    <th>Centroide Promedio</th>
                    <th>Centroide Ingreso Mensual</th>
                    <th>Centroide Edad</th>
                    <th>Aceptados / Rechazados</th>
                    <th>Tasa Aceptación</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="c in kmeans.resumen_clusters" :key="c.cluster">
                    <td><strong>{{ c.etiqueta }}</strong></td>
                    <td>{{ c.total }}</td>
                    <td>{{ c.promedio_centroide }}</td>
                    <td>${{ formatearMoneda(c.ingreso_centroide) }}</td>
                    <td>{{ c.edad_centroide }} años</td>
                    <td>{{ c.aceptados }} / {{ c.rechazados }}</td>
                    <td><strong>{{ c.tasa_aceptacion }}%</strong></td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- TAB 2: GEOGRAFICO -->
          <div v-else-if="tabModal === 'geografico' || tabModal === 'edad_geografico'">
            <div class="two-cols">
              <div class="detail-card">
                <h4>Top Municipios de Procedencia: Total vs. Aceptados</h4>
                <p class="hint">Incluye zona metropolitana de Puebla, región Texmelucan/Tlahuapan e interior del estado.</p>
                <div class="chart-box-lg">
                  <Bar :data="dataMunicipios" :options="opcionesAgrupadas" />
                </div>
              </div>

              <div class="detail-card">
                <h4>Procedencia Regional (Puebla y Estados Vecinos del Centro)</h4>
                <p class="hint">Comparativa entre Puebla, Tlaxcala, CDMX, Morelos, Hidalgo y Veracruz.</p>
                <div class="chart-box-lg">
                  <Bar :data="dataEstados" :options="opcionesAgrupadas" />
                </div>
              </div>
            </div>

            <div class="table-card">
              <h4>Detalle Académico y Socioeconómico por Municipio</h4>
              <table class="data-table">
                <thead>
                  <tr>
                    <th>Municipio</th>
                    <th>Estado</th>
                    <th>Total Aspirantes</th>
                    <th>Aceptados</th>
                    <th>Promedio Bachillerato</th>
                    <th>Ingreso Familiar Promedio</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="m in analisis.por_municipio" :key="`${m.municipio}-${m.estado_procedencia}`">
                    <td><strong>{{ m.municipio }}</strong></td>
                    <td>{{ m.estado_procedencia }}</td>
                    <td>{{ m.total }}</td>
                    <td>{{ m.aceptados }}</td>
                    <td>{{ m.promedio_bachillerato }}</td>
                    <td>${{ formatearMoneda(m.ingreso_promedio) }}</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- TAB 3: SOCIOECONOMICO -->
          <div v-else-if="tabModal === 'socioeconomico'">
            <div class="detail-card">
              <h4>Ingreso Familiar Mensual vs. Admisión y Viabilidad de Sostenimiento</h4>
              <p class="hint">
                Relación entre el ingreso mensual de padres/tutores, la tasa de admisión y el promedio académico del aspirante.
              </p>
              <div class="chart-box-lg">
                <Bar :data="dataSocioeconomico" :options="opcionesAgrupadas" />
              </div>
            </div>

            <div class="table-card">
              <h4>Análisis de Capacidad de Pago y Necesidad de Apoyo Financiero</h4>
              <table class="data-table">
                <thead>
                  <tr>
                    <th>Segmento de Ingreso Familiar</th>
                    <th>Aspirantes</th>
                    <th>Aceptados</th>
                    <th>Rechazados</th>
                    <th>Promedio Académico</th>
                    <th>Diagnóstico BI</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="s in analisis.socioeconomico" :key="s.segmento_ingreso">
                    <td><strong>{{ s.segmento_ingreso }}</strong></td>
                    <td>{{ s.total }}</td>
                    <td>{{ s.aceptados }}</td>
                    <td>{{ s.rechazados }}</td>
                    <td>{{ s.promedio_grupo }}</td>
                    <td>
                      <span v-if="s.segmento_ingreso.startsWith('Bajo')">Alta prioridad de beca / riesgo de deserción financiera</span>
                      <span v-else-if="s.segmento_ingreso.startsWith('Medio-Bajo')">Candidato a beca parcial por mérito</span>
                      <span v-else>Alta viabilidad de pago de colegiatura</span>
                    </td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>

          <!-- TAB 4: RENDIMIENTO -->
          <div v-else-if="tabModal === 'rendimiento'">
            <div class="detail-card">
              <h4>Promedio de Bachillerato vs. Aceptados y Rechazados</h4>
              <p class="hint">Demuestra cómo el desempeño previo en bachillerato determina el dictamen de admisión.</p>
              <div class="chart-box-lg">
                <Bar :data="dataRendimiento" :options="opcionesAgrupadas" />
              </div>
            </div>

            <div class="table-card">
              <h4>Tabla Cruzada: Rendimiento Bachillerato e Ingreso Familiar</h4>
              <table class="data-table">
                <thead>
                  <tr>
                    <th>Rango de Promedio</th>
                    <th>Total Aspirantes</th>
                    <th>Aceptados</th>
                    <th>Rechazados</th>
                    <th>Ingreso Familiar Promedio</th>
                  </tr>
                </thead>
                <tbody>
                  <tr v-for="r in analisis.rendimiento_aceptacion" :key="r.rango_promedio">
                    <td><strong>{{ r.rango_promedio }}</strong></td>
                    <td>{{ r.total }}</td>
                    <td>{{ r.aceptados }}</td>
                    <td>{{ r.rechazados }}</td>
                    <td>${{ formatearMoneda(r.ingreso_promedio) }}</td>
                  </tr>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
import { ref, computed, onMounted } from 'vue';
import {
  Chart as ChartJS,
  Title,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  ArcElement
} from 'chart.js';
import { Bar, Doughnut, Line, Scatter } from 'vue-chartjs';
import api from '../../services/api';

ChartJS.register(
  Title,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  ArcElement
);

const periodos = ref([]);
const programas = ref([]);
const kpis = ref({});
const graficas = ref({
  aspirantes_por_carrera: [],
  estados_admision: [],
  aspirantes_por_mes: [],
  materias_mayor_demanda: [],
  tasa_aceptacion_por_carrera: [],
  matriculas_por_periodo: []
});
const analisis = ref({
  kmeans: { k: 3, iteraciones: 0, inercia: 0, centroides: [], puntos: [], resumen_clusters: [] },
  por_municipio: [],
  por_estado: [],
  socioeconomico: [],
  rendimiento_aceptacion: []
});

const filtros = ref({
  periodo_id: '',
  programa_id: '',
  fecha_inicio: '',
  fecha_fin: ''
});

const cargando = ref(true);
const errorMsg = ref('');
const modalAbierto = ref(false);
const tabModal = ref('kmeans');

const kmeans = computed(() => analisis.value.kmeans || { k: 3, iteraciones: 0, inercia: 0, centroides: [], puntos: [], resumen_clusters: [] });

const abrirModal = (tab) => {
  tabModal.value = tab || 'kmeans';
  modalAbierto.value = true;
};

const cerrarModal = () => {
  modalAbierto.value = false;
};

const formatearMoneda = (valor) => {
  const num = Number(valor || 0);
  return num.toLocaleString('es-MX', { maximumFractionDigits: 0 });
};

const opcionesBarra = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: { legend: { display: false } }
};

const opcionesLinea = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: { legend: { display: false } }
};

const opcionesDona = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: { legend: { position: 'bottom' } }
};

const opcionesAgrupadas = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: { legend: { position: 'bottom' } }
};

const opcionesScatter = {
  responsive: true,
  maintainAspectRatio: false,
  plugins: {
    legend: { position: 'bottom' },
    tooltip: {
      callbacks: {
        label: (ctx) => {
          const raw = ctx.raw || {};
          if (raw.esCentroide) {
            return `${raw.etiqueta}: Promedio ${raw.x} | Ingreso $${Number(raw.y).toLocaleString('es-MX')}`;
          }
          return `${raw.nombre || 'Aspirante'} (${raw.municipio || ''}) - Prom: ${raw.x}, Ingreso: $${Number(raw.y).toLocaleString('es-MX')} [${raw.estatus || ''}]`;
        }
      }
    }
  },
  scales: {
    x: {
      title: { display: true, text: 'Promedio de Bachillerato' },
      min: 6,
      max: 10
    },
    y: {
      title: { display: true, text: 'Ingreso Familiar Mensual ($ MXN)' }
    }
  }
};

// Gráficas ejecutivas principales
const dataAspirantesCarrera = computed(() => ({
  labels: (graficas.value.aspirantes_por_carrera || []).map((x) => x.carrera),
  datasets: [
    {
      label: 'Aspirantes',
      data: (graficas.value.aspirantes_por_carrera || []).map((x) => Number(x.total || 0)),
      backgroundColor: '#0284c7'
    }
  ]
}));

const dataEstadosAdmision = computed(() => ({
  labels: (graficas.value.estados_admision || []).map((x) => x.estado),
  datasets: [
    {
      data: (graficas.value.estados_admision || []).map((x) => Number(x.total || 0)),
      backgroundColor: ['#16a34a', '#dc2626', '#f59e0b']
    }
  ]
}));

const dataAspirantesMes = computed(() => ({
  labels: (graficas.value.aspirantes_por_mes || []).map((x) => x.mes),
  datasets: [
    {
      label: 'Registros',
      data: (graficas.value.aspirantes_por_mes || []).map((x) => Number(x.total || 0)),
      borderColor: '#0f172a',
      backgroundColor: '#0284c7',
      tension: 0.25
    }
  ]
}));

const dataMateriasDemanda = computed(() => ({
  labels: (graficas.value.materias_mayor_demanda || []).map((x) => x.materia),
  datasets: [
    {
      label: 'Inscripciones',
      data: (graficas.value.materias_mayor_demanda || []).map((x) => Number(x.inscripciones || 0)),
      backgroundColor: '#16a34a'
    }
  ]
}));

const dataTasaCarrera = computed(() => ({
  labels: (graficas.value.tasa_aceptacion_por_carrera || []).map((x) => x.carrera),
  datasets: [
    {
      label: 'Tasa (%)',
      data: (graficas.value.tasa_aceptacion_por_carrera || []).map((x) => Number(x.tasa_aceptacion || 0)),
      backgroundColor: '#6366f1'
    }
  ]
}));

const dataMatriculasPeriodo = computed(() => ({
  labels: (graficas.value.matriculas_por_periodo || []).map((x) => x.periodo),
  datasets: [
    {
      label: 'Matrículas',
      data: (graficas.value.matriculas_por_periodo || []).map((x) => Number(x.total_matriculas || 0)),
      backgroundColor: '#0ea5e9'
    }
  ]
}));

// Gráficas rigurosas del modal
const dataScatterKMeans = computed(() => {
  const puntos = kmeans.value.puntos || [];
  const centroides = kmeans.value.centroides || [];

  const c0 = puntos
    .filter((p) => p.cluster === 0)
    .map((p) => ({ x: p.promedio, y: p.ingreso, nombre: p.nombre, municipio: p.municipio, estatus: p.estatus }));
  const c1 = puntos
    .filter((p) => p.cluster === 1)
    .map((p) => ({ x: p.promedio, y: p.ingreso, nombre: p.nombre, municipio: p.municipio, estatus: p.estatus }));
  const c2 = puntos
    .filter((p) => p.cluster === 2)
    .map((p) => ({ x: p.promedio, y: p.ingreso, nombre: p.nombre, municipio: p.municipio, estatus: p.estatus }));

  const centros = centroides.map((c) => ({
    x: c.promedio_centroide,
    y: c.ingreso_centroide,
    etiqueta: c.etiqueta,
    esCentroide: true
  }));

  return {
    datasets: [
      {
        label: 'Clúster 1: Alto Rendimiento y Solvencia',
        data: c0,
        backgroundColor: '#16a34a',
        pointRadius: 5
      },
      {
        label: 'Clúster 2: Mérito Académico / Apoyo Beca',
        data: c1,
        backgroundColor: '#0284c7',
        pointRadius: 5
      },
      {
        label: 'Clúster 3: Riesgo Académico/Socioeconómico',
        data: c2,
        backgroundColor: '#dc2626',
        pointRadius: 5
      },
      {
        label: 'Centroides K-Means',
        data: centros,
        backgroundColor: '#111827',
        borderColor: '#facc15',
        borderWidth: 2,
        pointStyle: 'star',
        pointRadius: 11
      }
    ]
  };
});

const dataResumenClusters = computed(() => {
  const lista = kmeans.value.resumen_clusters || [];
  return {
    labels: lista.map((c) => `Clúster ${c.cluster + 1}`),
    datasets: [
      {
        label: 'Total Aspirantes',
        data: lista.map((c) => c.total),
        backgroundColor: '#0284c7'
      },
      {
        label: 'Aceptados',
        data: lista.map((c) => c.aceptados),
        backgroundColor: '#16a34a'
      },
      {
        label: 'Rechazados',
        data: lista.map((c) => c.rechazados),
        backgroundColor: '#dc2626'
      }
    ]
  };
});

const dataMunicipios = computed(() => {
  const lista = analisis.value.por_municipio || [];
  return {
    labels: lista.map((m) => m.municipio),
    datasets: [
      {
        label: 'Total Aspirantes',
        data: lista.map((m) => Number(m.total || 0)),
        backgroundColor: '#0284c7'
      },
      {
        label: 'Aceptados',
        data: lista.map((m) => Number(m.aceptados || 0)),
        backgroundColor: '#16a34a'
      }
    ]
  };
});

const dataEstados = computed(() => {
  const lista = analisis.value.por_estado || [];
  return {
    labels: lista.map((e) => e.estado),
    datasets: [
      {
        label: 'Total Aspirantes',
        data: lista.map((e) => Number(e.total || 0)),
        backgroundColor: '#6366f1'
      },
      {
        label: 'Aceptados',
        data: lista.map((e) => Number(e.aceptados || 0)),
        backgroundColor: '#16a34a'
      }
    ]
  };
});

const dataSocioeconomico = computed(() => {
  const lista = analisis.value.socioeconomico || [];
  return {
    labels: lista.map((s) => s.segmento_ingreso),
    datasets: [
      {
        label: 'Total Aspirantes',
        data: lista.map((s) => Number(s.total || 0)),
        backgroundColor: '#0284c7'
      },
      {
        label: 'Aceptados',
        data: lista.map((s) => Number(s.aceptados || 0)),
        backgroundColor: '#16a34a'
      },
      {
        label: 'Rechazados',
        data: lista.map((s) => Number(s.rechazados || 0)),
        backgroundColor: '#dc2626'
      }
    ]
  };
});

const dataRendimiento = computed(() => {
  const lista = analisis.value.rendimiento_aceptacion || [];
  return {
    labels: lista.map((r) => r.rango_promedio),
    datasets: [
      {
        label: 'Aceptados',
        data: lista.map((r) => Number(r.aceptados || 0)),
        backgroundColor: '#16a34a'
      },
      {
        label: 'Rechazados',
        data: lista.map((r) => Number(r.rechazados || 0)),
        backgroundColor: '#dc2626'
      }
    ]
  };
});

const cargarCatalogosFiltro = async () => {
  try {
    const [resPer, resProg] = await Promise.all([
      api.get('/catalogo/periodos'),
      api.get('/programas')
    ]);
    periodos.value = Array.isArray(resPer.data) ? resPer.data : [];
    programas.value = Array.isArray(resProg.data) ? resProg.data : [];
  } catch {
    // Continuar con dashboard
  }
};

const cargarDashboard = async () => {
  cargando.value = true;
  errorMsg.value = '';
  try {
    const params = {};
    if (filtros.value.periodo_id) params.periodo_id = filtros.value.periodo_id;
    if (filtros.value.programa_id) params.programa_id = filtros.value.programa_id;
    if (filtros.value.fecha_inicio) params.fecha_inicio = filtros.value.fecha_inicio;
    if (filtros.value.fecha_fin) params.fecha_fin = filtros.value.fecha_fin;

    const res = await api.get('/bi/dashboard', { params });
    kpis.value = res.data?.kpis || {};
    graficas.value = {
      aspirantes_por_carrera: res.data?.graficas?.aspirantes_por_carrera || [],
      estados_admision: res.data?.graficas?.estados_admision || [],
      aspirantes_por_mes: res.data?.graficas?.aspirantes_por_mes || [],
      materias_mayor_demanda: res.data?.graficas?.materias_mayor_demanda || [],
      tasa_aceptacion_por_carrera: res.data?.graficas?.tasa_aceptacion_por_carrera || [],
      matriculas_por_periodo: res.data?.graficas?.matriculas_por_periodo || []
    };
    analisis.value = {
      kmeans: res.data?.analisis_riguroso?.kmeans || { k: 3, iteraciones: 0, inercia: 0, centroides: [], puntos: [], resumen_clusters: [] },
      por_municipio: res.data?.analisis_riguroso?.por_municipio || [],
      por_estado: res.data?.analisis_riguroso?.por_estado || [],
      socioeconomico: res.data?.analisis_riguroso?.socioeconomico || [],
      rendimiento_aceptacion: res.data?.analisis_riguroso?.rendimiento_aceptacion || []
    };
  } catch (err) {
    errorMsg.value = err.response?.data?.error || 'No se pudo cargar el dashboard BI.';
  } finally {
    cargando.value = false;
  }
};

const limpiarFiltros = async () => {
  filtros.value = {
    periodo_id: '',
    programa_id: '',
    fecha_inicio: '',
    fecha_fin: ''
  };
  await cargarDashboard();
};

onMounted(async () => {
  await cargarCatalogosFiltro();
  await cargarDashboard();
});
</script>

<style scoped>
.bi-panel {
  background: #ffffff;
  border: 1px solid #e5e7eb;
  border-radius: 10px;
  padding: 24px;
}

.head {
  display: flex;
  flex-wrap: wrap;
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

.head-actions {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.btn-kmeans {
  padding: 8px 14px;
  border: none;
  background: #0f172a;
  color: #ffffff;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
  cursor: pointer;
}

.btn-reset {
  padding: 8px 14px;
  border: 1px solid #cbd5e1;
  background: #f8fafc;
  color: #0f172a;
  border-radius: 6px;
  font-size: 13px;
  font-weight: bold;
  cursor: pointer;
}

.filters-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
  gap: 12px;
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  padding: 14px;
  border-radius: 8px;
  margin-bottom: 20px;
}

.field {
  display: flex;
  flex-direction: column;
  gap: 5px;
}

.field label {
  font-size: 12px;
  font-weight: bold;
  color: #334155;
}

.field select,
.field input {
  padding: 8px;
  border: 1px solid #cbd5e1;
  border-radius: 6px;
  font-size: 13px;
  background: #ffffff;
}

.kpi-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
  gap: 12px;
  margin-bottom: 22px;
}

.kpi-box {
  background: #f8fafc;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 12px;
  display: flex;
  flex-direction: column;
  gap: 4px;
}

.kpi-box span {
  font-size: 12px;
  color: #64748b;
}

.kpi-box strong {
  font-size: 18px;
  color: #0f172a;
}

.ok {
  color: #16a34a;
}

.bad {
  color: #dc2626;
}

.charts-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(340px, 1fr));
  gap: 18px;
}

.chart-card {
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 14px;
  background: #ffffff;
  transition: transform 0.15s ease, box-shadow 0.15s ease, border-color 0.15s ease;
}

.chart-card.clickable {
  cursor: pointer;
}

.chart-card.clickable:hover {
  transform: translateY(-2px);
  border-color: #0284c7;
  box-shadow: 0 6px 18px rgba(2, 132, 199, 0.12);
}

.card-top {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 8px;
  margin-bottom: 10px;
}

.card-top h3 {
  margin: 0;
  font-size: 14px;
  color: #0f172a;
}

.pill-detail {
  font-size: 11px;
  background: #e0f2fe;
  color: #0369a1;
  padding: 3px 8px;
  border-radius: 999px;
  font-weight: bold;
  white-space: nowrap;
}

.chart-box {
  position: relative;
  height: 240px;
}

/* Modal */
.modal-backdrop {
  position: fixed;
  inset: 0;
  background: rgba(15, 23, 42, 0.65);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 18px;
  z-index: 1000;
}

.modal-window {
  background: #ffffff;
  width: 100%;
  max-width: 1120px;
  max-height: 92vh;
  overflow-y: auto;
  border-radius: 12px;
  padding: 22px;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
}

.modal-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  gap: 12px;
  border-bottom: 1px solid #e2e8f0;
  padding-bottom: 14px;
}

.modal-header h2 {
  margin: 0 0 4px;
  font-size: 19px;
}

.modal-sub {
  margin: 0;
  font-size: 12px;
  color: #475569;
}

.btn-close {
  border: 1px solid #cbd5e1;
  background: #f8fafc;
  padding: 7px 12px;
  border-radius: 6px;
  font-weight: bold;
  cursor: pointer;
}

.modal-tabs {
  display: flex;
  flex-wrap: wrap;
  gap: 8px;
  margin: 14px 0 18px;
}

.m-tab {
  padding: 8px 12px;
  border: 1px solid #cbd5e1;
  background: #f8fafc;
  color: #334155;
  border-radius: 6px;
  font-size: 12px;
  font-weight: bold;
  cursor: pointer;
}

.m-tab.active {
  background: #0284c7;
  color: #ffffff;
  border-color: #0284c7;
}

.two-cols {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(420px, 1fr));
  gap: 16px;
  margin-bottom: 18px;
}

.detail-card,
.table-card {
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  padding: 14px;
  background: #ffffff;
  margin-bottom: 16px;
}

.detail-card h4,
.table-card h4 {
  margin: 0 0 4px;
  font-size: 14px;
}

.hint {
  margin: 0 0 10px;
  font-size: 12px;
  color: #64748b;
}

.chart-box-lg {
  position: relative;
  height: 290px;
}

.data-table {
  width: 100%;
  border-collapse: collapse;
  font-size: 12px;
  margin-top: 8px;
}

.data-table th,
.data-table td {
  padding: 8px;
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