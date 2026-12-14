const db = require('../config/db');

exports.getAllProgramas = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            'SELECT id, nombre, duracion_cuatrimestres, activo FROM programas ORDER BY id ASC'
        );
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.crearPrograma = async (req, res, next) => {
    try {
        const nombre = (req.body.nombre || '').trim();
        const duracion = Number(req.body.duracion_cuatrimestres || 10);

        if (!nombre || duracion < 1 || duracion > 20) {
            return res.status(400).json({ error: 'Nombre del programa y duración válida son obligatorios.' });
        }

        const [result] = await db.query(
            'INSERT INTO programas (nombre, duracion_cuatrimestres, activo) VALUES (?, ?, 1)',
            [nombre, duracion]
        );

        return res.status(201).json({
            id: result.insertId,
            nombre,
            duracion_cuatrimestres: duracion,
            activo: 1
        });
    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'Ya existe un programa académico con ese nombre.' });
        }
        return next(err);
    }
};