const db = require('../config/db');

exports.getAllAlumnos = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            `SELECT
                al.id,
                al.matricula,
                al.aspirante_id,
                al.programa_id,
                p.nombre AS programa_nombre,
                al.nombre,
                al.apellidos,
                al.fecha_alta,
                asp.email,
                asp.telefono,
                asp.estatus AS estatus_admision
             FROM alumnos al
             INNER JOIN programas p ON al.programa_id = p.id
             LEFT JOIN aspirantes asp ON al.aspirante_id = asp.id
             WHERE asp.id IS NULL OR asp.estatus = 'Aceptado'
             ORDER BY al.id DESC`
        );
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.getAlumnoPorId = async (req, res, next) => {
    try {
        const id = Number(req.params.id);
        if (!id) {
            return res.status(400).json({ error: 'ID de alumno no válido.' });
        }

        if (req.usuario.rol === 'alumno' && Number(req.usuario.alumno_id) !== id) {
            return res.status(403).json({ error: 'Solo puedes consultar tu propio expediente.' });
        }

        const [rows] = await db.query(
            `SELECT
                al.id,
                al.matricula,
                al.aspirante_id,
                al.programa_id,
                p.nombre AS programa_nombre,
                al.nombre,
                al.apellidos,
                al.fecha_alta,
                asp.email,
                asp.telefono,
                asp.estatus AS estatus_admision
             FROM alumnos al
             INNER JOIN programas p ON al.programa_id = p.id
             LEFT JOIN aspirantes asp ON al.aspirante_id = asp.id
             WHERE al.id = ?`,
            [id]
        );

        if (rows.length === 0) {
            return res.status(404).json({ error: 'Alumno no encontrado.' });
        }

        return res.json(rows[0]);
    } catch (err) {
        return next(err);
    }
};