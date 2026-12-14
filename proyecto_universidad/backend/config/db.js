const mysql = require('mysql2/promise');
require('dotenv').config();

const pool = mysql.createPool({
    host: process.env.DB_HOST || '127.0.0.1',
    port: Number(process.env.DB_PORT || 3306),
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD || '',
    database: process.env.DB_NAME || 'sistema_universidad',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0,
    charset: 'utf8mb4'
});

// Prueba para confirmar la conexión
pool.getConnection()
    .then(connection => {
        console.log('Conexión a la base de datos MySQL exitosa.');
        connection.release();
    })
    .catch(err => {
        console.error('Error conectando a MySQL:', err.message);
    });

module.exports = pool;