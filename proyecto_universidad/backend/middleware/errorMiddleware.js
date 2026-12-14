const multer = require('multer');

function errorMiddleware(err, req, res, next) {
    if (err instanceof multer.MulterError) {
        if (err.code === 'LIMIT_FILE_SIZE') {
            return res.status(400).json({ error: 'El archivo excede el tamaño máximo permitido.' });
        }
        return res.status(400).json({ error: `Error al subir archivo: ${err.message}` });
    }

    const status = err.statusCode || 500;
    const mensaje = status < 500
        ? err.message
        : 'Ocurrió un error interno en el servidor.';

    if (status >= 500) {
        console.error('[ERROR INTERNO]:', err.message);
    }

    return res.status(status).json({ error: mensaje });
}

module.exports = errorMiddleware;