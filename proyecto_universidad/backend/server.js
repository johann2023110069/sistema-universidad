const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();

const allowedOrigins = (process.env.FRONTEND_URL || 'http://localhost:5173')
    .split(',')
    .map(origin => origin.trim());

app.use(cors({
    origin: (origin, callback) => {
        if (!origin || allowedOrigins.includes(origin)) {
            return callback(null, true);
        }
        return callback(new Error('Origen no permitido por CORS'));
    },
    credentials: true
}));

app.use(express.json({ limit: '1mb' }));

// Inicializa y verifica el pool de conexión a MySQL
require('./config/db');

// --- RUTAS DE LA API ---
app.use('/api/auth', require('./routes/authRoutes'));
app.use('/api/programas', require('./routes/programasRoutes'));
app.use('/api/aspirantes', require('./routes/aspiranteRoutes'));
app.use('/api/alumnos', require('./routes/alumnoRoutes'));
app.use('/api/catalogo', require('./routes/catalogoRoutes'));
app.use('/api/matriculas', require('./routes/matriculaRoutes'));
app.use('/api/documentos', require('./routes/documentoRoutes'));
app.use('/api/bi', require('./routes/biRoutes'));

// Ruta principal de prueba
app.get('/', (req, res) => {
    res.send('El servidor del sistema universitario está funcionando');
});

// Ruta no encontrada (404)
app.use((req, res) => {
    res.status(404).json({ error: 'Ruta no encontrada.' });
});

// Manejador centralizado y seguro de errores
app.use(require('./middleware/errorMiddleware'));

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Servidor corriendo en el puerto ${PORT}`);
});