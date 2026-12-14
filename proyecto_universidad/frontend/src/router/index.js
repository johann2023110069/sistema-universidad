import { createRouter, createWebHistory } from 'vue-router';

import LoginView from '../views/LoginView.vue';
import RegistroAspiranteView from '../views/RegistroAspiranteView.vue';

import AdminLayout from '../views/admin/AdminLayout.vue';
import ResumenAdminView from '../views/admin/ResumenAdminView.vue';
import DashboardBiView from '../views/admin/DashboardBiView.vue';
import AspirantesView from '../views/admin/AspirantesView.vue';
import AlumnosView from '../views/admin/AlumnosView.vue';
import CatalogoAcademicoView from '../views/admin/CatalogoAcademicoView.vue';
import DocumentosAdminView from '../views/admin/DocumentosAdminView.vue';

import AlumnoLayout from '../views/alumno/AlumnoLayout.vue';
import InicioAlumnoView from '../views/alumno/InicioAlumnoView.vue';
import InscripcionMateriasView from '../views/alumno/InscripcionMateriasView.vue';
import ComprobantesPdfView from '../views/alumno/ComprobantesPdfView.vue';

const routes = [
  { path: '/', redirect: '/login' },
  { path: '/login', name: 'Login', component: LoginView, meta: { publica: true } },
  { path: '/registro-aspirante', name: 'RegistroAspirante', component: RegistroAspiranteView, meta: { publica: true } },

  {
    path: '/admin',
    component: AdminLayout,
    meta: { requiereAuth: true, rol: 'admin' },
    children: [
      { path: '', redirect: '/admin/resumen' },
      { path: 'resumen', name: 'AdminResumen', component: ResumenAdminView },
      { path: 'bi', name: 'AdminBI', component: DashboardBiView },
      { path: 'aspirantes', name: 'AdminAspirantes', component: AspirantesView },
      { path: 'alumnos', name: 'AdminAlumnos', component: AlumnosView },
      { path: 'catalogo', name: 'AdminCatalogo', component: CatalogoAcademicoView },
      { path: 'documentos', name: 'AdminDocumentos', component: DocumentosAdminView }
    ]
  },

  {
    path: '/alumno',
    component: AlumnoLayout,
    meta: { requiereAuth: true, rol: 'alumno' },
    children: [
      { path: '', redirect: '/alumno/inicio' },
      { path: 'inicio', name: 'AlumnoInicio', component: InicioAlumnoView },
      { path: 'inscripcion', name: 'AlumnoInscripcion', component: InscripcionMateriasView },
      { path: 'comprobantes', name: 'AlumnoComprobantes', component: ComprobantesPdfView }
    ]
  },

  { path: '/:pathMatch(.*)*', redirect: '/login' }
];

const router = createRouter({
  history: createWebHistory(),
  routes
});

router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token');
  const usuarioRaw = localStorage.getItem('usuario');
  let usuario = null;

  try {
    usuario = usuarioRaw ? JSON.parse(usuarioRaw) : null;
  } catch {
    usuario = null;
  }

  if (to.meta.requiereAuth) {
    if (!token || !usuario) {
      return next('/login');
    }
    if (to.meta.rol && usuario.rol !== to.meta.rol) {
      return next(usuario.rol === 'admin' ? '/admin/resumen' : '/alumno/inicio');
    }
  }

  if (to.path === '/login' && token && usuario) {
    return next(usuario.rol === 'admin' ? '/admin/resumen' : '/alumno/inicio');
  }

  return next();
});

export default router;