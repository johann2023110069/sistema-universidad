const jwt = require('jsonwebtoken');

function verificarToken(req, res, next) {
    const authHeader = req.headers.authorization || '';
    const token = authHeader.startsWith('Bearer ') ? authHeader.slice(7).trim() : null;

    if (!token) {
        return res.status(401).json({ error: 'Acceso no autorizado. Inicia sesión primero.' });
    }

    if (!process.env.JWT_SECRET) {
        return res.status(500).json({ error: 'Error de configuración de seguridad en el servidor.' });
    }

    try {
        const payload = jwt.verify(token, process.env.JWT_SECRET);
        req.usuario = payload;
        return next();
    } catch (err) {
        return res.status(401).json({ error: 'Sesión inválida o expirada.' });
    }
}

function autorizarRol(...rolesPermitidos) {
    return (req, res, next) => {
        if (!req.usuario || !rolesPermitidos.includes(req.usuario.rol)) {
            return res.status(403).json({ error: 'No tienes permisos para realizar esta acción.' });
        }
        return next();
    };
}

module.exports = { verificarToken, autorizarRol };