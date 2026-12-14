# Sistema Universitario de Gestión Escolar, Admisión e Inteligencia de Negocios (BI)

Aplicación web integral de gestión empresarial orientada al sector educativo superior. Permite administrar el proceso completo de admisión de aspirantes, validación documental, control escolar, matrícula académica con generación de comprobantes en PDF y un módulo ejecutivo de **Inteligencia de Negocios (BI)** respaldado por segmentación mediante el algoritmo de aprendizaje no supervisado **K-Means (K-Medias)**.

---

## 1. Arquitectura y Stack Tecnológico

El sistema sigue una arquitectura cliente-servidor desacoplada bajo el patrón REST:

* **Frontend (GUI):** Vue 3 (Composition API), Vite, Vue Router, Axios y Chart.js (`vue-chartjs`).
* **Backend (API REST):** Node.js, Express, `mysql2/promise`, JWT (`jsonwebtoken`), `bcryptjs`, `multer` (carga de documentos) y `pdfkit` (generación de comprobantes oficiales en PDF).
* **Almacenamiento de Datos:** MySQL (`sistema_universidad`) con modelo relacional normalizado, integridad referencial y transacciones ACID.

---

## 2. Estructura del Proyecto

```text
proyecto_universidad/
├── database/
│   └── sistema_universidad.sql      # Esquema completo de BD y dataset de prueba
├── backend/
│   ├── config/                      # Conexión a MySQL (pool de conexiones)
│   ├── controllers/                 # Lógica de negocio, Auth, Admisión, Matrícula y BI (K-Means)
│   ├── middlewares/                 # Verificación de JWT, roles y carga de archivos
│   ├── routes/                      # Definición de endpoints REST
│   ├── scripts/                     # Utilidades administrativas (creación de admin)
│   ├── uploads/                     # Almacenamiento local de expedientes de aspirantes
│   ├── .env.example                 # Plantilla de variables de entorno
│   ├── package.json
│   └── server.js                    # Punto de entrada del servidor Express
├── frontend/
│   ├── src/
│   │   ├── router/                  # Rutas protegidas por rol (Admin / Alumno)
│   │   ├── services/                # Cliente HTTP Axios con interceptores JWT
│   │   └── views/
│   │       ├── admin/               # Resumen, Dashboard BI (K-Means), Aspirantes, Alumnos, Catálogo y Documentos
│   │       └── alumno/              # Inicio, Inscripción de Materias y Comprobantes PDF
│   ├── package.json
│   └── vite.config.js
├── .gitignore
└── README.md