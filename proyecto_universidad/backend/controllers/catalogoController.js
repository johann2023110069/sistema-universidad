const db = require('../config/db');

// Periodos académicos
exports.getPeriodos = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            `SELECT id, clave, nombre, fecha_inicio, fecha_fin, activo, inscripciones_abiertas
             FROM periodos_academicos
             ORDER BY fecha_inicio DESC, id DESC`
        );
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.crearPeriodo = async (req, res, next) => {
    const conexion = await db.getConnection();
    try {
        const clave = (req.body.clave || '').trim();
        const nombre = (req.body.nombre || '').trim();
        const fechaInicio = req.body.fecha_inicio;
        const fechaFin = req.body.fecha_fin;
        const activo = req.body.activo ? 1 : 0;
        const inscripcionesAbiertas = req.body.inscripciones_abiertas ? 1 : 0;

        if (!clave || !nombre || !fechaInicio || !fechaFin) {
            return res.status(400).json({ error: 'Clave, nombre, fecha de inicio y fecha de fin son obligatorios.' });
        }

        await conexion.beginTransaction();
        if (activo === 1) {
            await conexion.query('UPDATE periodos_academicos SET activo = 0');
        }

        const [result] = await conexion.query(
            `INSERT INTO periodos_academicos (clave, nombre, fecha_inicio, fecha_fin, activo, inscripciones_abiertas)
             VALUES (?, ?, ?, ?, ?, ?)`,
            [clave, nombre, fechaInicio, fechaFin, activo, inscripcionesAbiertas]
        );
        await conexion.commit();

        return res.status(201).json({ id: result.insertId, clave, nombre, activo, inscripciones_abiertas: inscripcionesAbiertas });
    } catch (err) {
        await conexion.rollback();
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'Ya existe un periodo académico con esa clave.' });
        }
        return next(err);
    } finally {
        conexion.release();
    }
};

// Materias
exports.getMaterias = async (req, res, next) => {
    try {
        const programaId = req.query.programa_id ? Number(req.query.programa_id) : null;
        const semestre = req.query.semestre ? Number(req.query.semestre) : null;

        let sql = `
            SELECT m.id, m.programa_id, p.nombre AS programa_nombre, m.nombre, m.semestre, m.creditos
            FROM materias m
            INNER JOIN programas p ON m.programa_id = p.id
            WHERE 1 = 1
        `;
        const params = [];

        if (programaId) {
            sql += ' AND m.programa_id = ?';
            params.push(programaId);
        }
        if (semestre) {
            sql += ' AND m.semestre = ?';
            params.push(semestre);
        }

        sql += ' ORDER BY m.programa_id ASC, m.semestre ASC, m.nombre ASC';
        const [rows] = await db.query(sql, params);
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.crearMateria = async (req, res, next) => {
    try {
        const programaId = Number(req.body.programa_id);
        const nombre = (req.body.nombre || '').trim();
        const semestre = Number(req.body.semestre);
        const creditos = Number(req.body.creditos);

        if (!programaId || !nombre || !semestre || semestre < 1 || semestre > 12 || !creditos || creditos < 1) {
            return res.status(400).json({ error: 'Datos de la materia incompletos o no válidos.' });
        }

        const [result] = await db.query(
            'INSERT INTO materias (programa_id, nombre, semestre, creditos) VALUES (?, ?, ?, ?)',
            [programaId, nombre, semestre, creditos]
        );

        return res.status(201).json({ id: result.insertId, programa_id: programaId, nombre, semestre, creditos });
    } catch (err) {
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'Esa materia ya existe en el programa seleccionado.' });
        }
        return next(err);
    }
};

// Grupos y horarios
exports.getGruposYHorarios = async (req, res, next) => {
    try {
        const programaId = req.query.programa_id ? Number(req.query.programa_id) : null;
        let sql = `
            SELECT
                g.id AS grupo_id,
                g.nombre AS grupo_nombre,
                g.cupo_maximo,
                m.id AS materia_id,
                m.nombre AS materia_nombre,
                m.semestre,
                m.creditos,
                p.id AS programa_id,
                p.nombre AS programa_nombre,
                h.id AS horario_id,
                h.dia_semana,
                h.hora_inicio,
                h.hora_fin,
                h.aula,
                COUNT(md.id) AS inscritos
            FROM grupos g
            INNER JOIN materias m ON g.materia_id = m.id
            INNER JOIN programas p ON m.programa_id = p.id
            LEFT JOIN horarios h ON g.id = h.grupo_id
            LEFT JOIN matricula_detalle md ON g.id = md.grupo_id
            WHERE 1 = 1
        `;
        const params = [];

        if (programaId) {
            sql += ' AND m.programa_id = ?';
            params.push(programaId);
        }

        sql += ' GROUP BY g.id, g.nombre, g.cupo_maximo, m.id, m.nombre, m.semestre, m.creditos, p.id, p.nombre, h.id, h.dia_semana, h.hora_inicio, h.hora_fin, h.aula ORDER BY p.id ASC, m.semestre ASC, g.id ASC';
        const [rows] = await db.query(sql, params);
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.crearGrupoConHorario = async (req, res, next) => {
    const conexion = await db.getConnection();
    try {
        const materiaId = Number(req.body.materia_id);
        const nombre = (req.body.nombre || '').trim();
        const cupoMaximo = Number(req.body.cupo_maximo || 25);
        const diaSemana = req.body.dia_semana;
        const horaInicio = req.body.hora_inicio;
        const horaFin = req.body.hora_fin;
        const aula = (req.body.aula || '').trim() || null;

        if (!materiaId || !nombre || cupoMaximo < 1) {
            return res.status(400).json({ error: 'Materia, nombre de grupo y cupo máximo válido son obligatorios.' });
        }

        await conexion.beginTransaction();

        const [resGrupo] = await conexion.query(
            'INSERT INTO grupos (materia_id, nombre, cupo_maximo) VALUES (?, ?, ?)',
            [materiaId, nombre, cupoMaximo]
        );
        const grupoId = resGrupo.insertId;

        if (diaSemana && horaInicio && horaFin) {
            if (horaFin <= horaInicio) {
                await conexion.rollback();
                return res.status(400).json({ error: 'La hora de fin debe ser posterior a la hora de inicio.' });
            }

            // Verificar que no choque con otro grupo en la misma aula y día
            if (aula) {
                const [choques] = await conexion.query(
                    `SELECT id FROM horarios
                     WHERE dia_semana = ? AND aula = ?
                       AND ? < hora_fin AND hora_inicio < ?`,
                    [diaSemana, aula, horaInicio, horaFin]
                );
                if (choques.length > 0) {
                    await conexion.rollback();
                    return res.status(409).json({
                        error: `Conflicto de aula/horario: ${aula} ya está ocupada el ${diaSemana} en ese rango.`
                    });
                }
            }

            await conexion.query(
                'INSERT INTO horarios (grupo_id, dia_semana, hora_inicio, hora_fin, aula) VALUES (?, ?, ?, ?, ?)',
                [grupoId, diaSemana, horaInicio, horaFin, aula]
            );
        }

        await conexion.commit();
        return res.status(201).json({ id: grupoId, materia_id: materiaId, nombre, cupo_maximo: cupoMaximo });
    } catch (err) {
        await conexion.rollback();
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'Ya existe un grupo con ese nombre para esta materia.' });
        }
        return next(err);
    } finally {
        conexion.release();
    }
};