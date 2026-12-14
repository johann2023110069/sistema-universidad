const db = require('../config/db');
const { generarComprobantePDF } = require('../utils/pdfGenerator');

function hayTraslapeHorario(h1Inicio, h1Fin, h2Inicio, h2Fin) {
    return h1Inicio < h2Fin && h2Inicio < h1Fin;
}

exports.getMateriasParaMatricular = async (req, res, next) => {
    try {
        const programaId = req.query.programa_id && req.query.programa_id !== 'undefined'
            ? Number(req.query.programa_id)
            : null;
        const semestre = req.query.semestre ? Number(req.query.semestre) : null;

        let sql = `
            SELECT
                m.id AS materia_id,
                m.nombre AS materia,
                m.semestre AS cuatrimestre,
                m.creditos,
                m.programa_id,
                p.nombre AS programa_nombre,
                g.id AS grupo_id,
                g.nombre AS grupo,
                g.cupo_maximo,
                COUNT(md.id) AS inscritos_actuales,
                GREATEST(g.cupo_maximo - COUNT(md.id), 0) AS cupos_disponibles,
                GROUP_CONCAT(
                    CONCAT(h.dia_semana, ' ', TIME_FORMAT(h.hora_inicio, '%H:%i'), '-', TIME_FORMAT(h.hora_fin, '%H:%i'), ' (', COALESCE(h.aula, 'Por asignar'), ')')
                    ORDER BY FIELD(h.dia_semana, 'Lunes','Martes','Miércoles','Jueves','Viernes','Sábado'), h.hora_inicio
                    SEPARATOR ' | '
                ) AS horario_resumen
            FROM materias m
            INNER JOIN programas p ON m.programa_id = p.id
            INNER JOIN grupos g ON m.id = g.materia_id
            LEFT JOIN matricula_detalle md ON g.id = md.grupo_id
            LEFT JOIN horarios h ON g.id = h.grupo_id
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

        sql += `
            GROUP BY m.id, m.nombre, m.semestre, m.creditos, m.programa_id, p.nombre, g.id, g.nombre, g.cupo_maximo
            ORDER BY m.semestre ASC, m.nombre ASC, g.nombre ASC
        `;

        const [rows] = await db.query(sql, params);
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.registrarMatricula = async (req, res, next) => {
    const conexion = await db.getConnection();
    try {
        const alumnoId = Number(req.body.alumno_id);
        const periodoIdSolicitado = req.body.periodo_id ? Number(req.body.periodo_id) : null;
        const gruposRaw = Array.isArray(req.body.grupos) ? req.body.grupos : [];

        if (!alumnoId) {
            return res.status(400).json({ error: 'No se proporcionó un ID de alumno válido.' });
        }

        const gruposIds = [...new Set(gruposRaw.map(id => Number(id)).filter(id => Number.isInteger(id) && id > 0))];
        if (gruposIds.length === 0) {
            return res.status(400).json({ error: 'Debes seleccionar al menos una materia válida.' });
        }

        await conexion.beginTransaction();

        // Validar alumno y que pertenezca a un aspirante Aceptado
        const [alumnos] = await conexion.query(
            `SELECT al.id, al.programa_id, al.aspirante_id, asp.estatus AS estatus_aspirante
             FROM alumnos al
             LEFT JOIN aspirantes asp ON al.aspirante_id = asp.id
             WHERE al.id = ? FOR UPDATE`,
            [alumnoId]
        );
        if (alumnos.length === 0) {
            await conexion.rollback();
            return res.status(404).json({ error: 'El alumno no existe.' });
        }

        const alumno = alumnos[0];
        if (alumno.aspirante_id && alumno.estatus_aspirante !== 'Aceptado') {
            await conexion.rollback();
            return res.status(403).json({ error: 'El alumno no cuenta con un dictamen de admisión Aceptado.' });
        }

        // Obtener periodo académico desde catálogo (activo si no se especifica)
        let periodoRow;
        if (periodoIdSolicitado) {
            const [periodos] = await conexion.query(
                'SELECT * FROM periodos_academicos WHERE id = ?',
                [periodoIdSolicitado]
            );
            periodoRow = periodos[0];
        } else {
            const [periodosActivos] = await conexion.query(
                'SELECT * FROM periodos_academicos WHERE activo = 1 ORDER BY id DESC LIMIT 1'
            );
            periodoRow = periodosActivos[0];
        }

        if (!periodoRow) {
            await conexion.rollback();
            return res.status(400).json({ error: 'No hay un periodo académico configurado o activo.' });
        }

        // Evitar matrícula duplicada para el mismo alumno y periodo
        const [matriculaExistente] = await conexion.query(
            'SELECT id FROM matriculas WHERE alumno_id = ? AND periodo_id = ?',
            [alumnoId, periodoRow.id]
        );
        if (matriculaExistente.length > 0) {
            await conexion.rollback();
            return res.status(409).json({
                error: `El alumno ya cuenta con una matrícula registrada en el periodo ${periodoRow.clave}.`
            });
        }

        // Consultar grupos seleccionados, sus materias y cupos actuales
        const placeholders = gruposIds.map(() => '?').join(',');
        const [gruposInfo] = await conexion.query(
            `SELECT
                g.id AS grupo_id,
                g.nombre AS grupo_nombre,
                g.cupo_maximo,
                m.id AS materia_id,
                m.nombre AS materia_nombre,
                m.programa_id,
                COUNT(md.id) AS inscritos
             FROM grupos g
             INNER JOIN materias m ON g.materia_id = m.id
             LEFT JOIN matricula_detalle md ON g.id = md.grupo_id
             WHERE g.id IN (${placeholders})
             GROUP BY g.id, g.nombre, g.cupo_maximo, m.id, m.nombre, m.programa_id
             FOR UPDATE`,
            gruposIds
        );

        if (gruposInfo.length !== gruposIds.length) {
            await conexion.rollback();
            return res.status(400).json({ error: 'Uno o más grupos seleccionados no existen.' });
        }

        const materiasVistas = new Set();
        for (const grp of gruposInfo) {
            if (grp.programa_id !== alumno.programa_id) {
                await conexion.rollback();
                return res.status(400).json({
                    error: `La materia "${grp.materia_nombre}" no pertenece al programa académico del alumno.`
                });
            }
            if (materiasVistas.has(grp.materia_id)) {
                await conexion.rollback();
                return res.status(400).json({
                    error: `No puedes inscribir más de un grupo para la materia "${grp.materia_nombre}".`
                });
            }
            materiasVistas.add(grp.materia_id);

            if (grp.inscritos >= grp.cupo_maximo) {
                await conexion.rollback();
                return res.status(409).json({
                    error: `El grupo "${grp.grupo_nombre}" de "${grp.materia_nombre}" ya alcanzó su cupo máximo (${grp.cupo_maximo}).`
                });
            }
        }

        // Validar conflictos de horario entre los grupos seleccionados
        const [horariosSeleccionados] = await conexion.query(
            `SELECT grupo_id, dia_semana, hora_inicio, hora_fin
             FROM horarios
             WHERE grupo_id IN (${placeholders})`,
            gruposIds
        );

        for (let i = 0; i < horariosSeleccionados.length; i += 1) {
            for (let j = i + 1; j < horariosSeleccionados.length; j += 1) {
                const a = horariosSeleccionados[i];
                const b = horariosSeleccionados[j];
                if (a.dia_semana === b.dia_semana && hayTraslapeHorario(a.hora_inicio, a.hora_fin, b.hora_inicio, b.hora_fin)) {
                    await conexion.rollback();
                    return res.status(409).json({
                        error: `Conflicto de horario detectado el día ${a.dia_semana} entre ${a.hora_inicio} y ${a.hora_fin}.`
                    });
                }
            }
        }

        const [resMatricula] = await conexion.query(
            `INSERT INTO matriculas (alumno_id, periodo_id, periodo)
             VALUES (?, ?, ?)`,
            [alumnoId, periodoRow.id, periodoRow.clave]
        );
        const matriculaId = resMatricula.insertId;

        for (const grupoId of gruposIds) {
            await conexion.query(
                'INSERT INTO matricula_detalle (matricula_id, grupo_id) VALUES (?, ?)',
                [matriculaId, grupoId]
            );
        }

        await conexion.commit();

        return res.status(201).json({
            message: 'Inscripción registrada con éxito.',
            matricula_id: matriculaId,
            periodo: periodoRow.clave
        });
    } catch (err) {
        await conexion.rollback();
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'Ya existe una inscripción duplicada para este registro.' });
        }
        return next(err);
    } finally {
        conexion.release();
    }
};

exports.getMatriculas = async (req, res, next) => {
    try {
        const alumnoIdFiltro = req.query.alumno_id ? Number(req.query.alumno_id) : null;
        let sql = `
            SELECT
                m.id AS matricula_id,
                m.alumno_id,
                al.matricula,
                CONCAT(al.nombre, ' ', al.apellidos) AS nombre_alumno,
                p.nombre AS programa_nombre,
                COALESCE(pa.clave, m.periodo) AS periodo_clave,
                pa.nombre AS periodo_nombre,
                m.fecha_registro,
                COUNT(md.id) AS total_materias,
                COALESCE(SUM(mat.creditos), 0) AS total_creditos
            FROM matriculas m
            INNER JOIN alumnos al ON m.alumno_id = al.id
            INNER JOIN programas p ON al.programa_id = p.id
            LEFT JOIN periodos_academicos pa ON m.periodo_id = pa.id
            LEFT JOIN matricula_detalle md ON m.id = md.matricula_id
            LEFT JOIN grupos g ON md.grupo_id = g.id
            LEFT JOIN materias mat ON g.materia_id = mat.id
            WHERE 1 = 1
        `;
        const params = [];

        if (alumnoIdFiltro) {
            sql += ' AND m.alumno_id = ?';
            params.push(alumnoIdFiltro);
        }

        sql += `
            GROUP BY m.id, m.alumno_id, al.matricula, al.nombre, al.apellidos, p.nombre, pa.clave, pa.nombre, m.fecha_registro, m.periodo
            ORDER BY m.fecha_registro DESC, m.id DESC
        `;

        const [rows] = await db.query(sql, params);
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.descargarComprobantePDF = async (req, res, next) => {
    try {
        const matriculaId = Number(req.params.id);
        if (!matriculaId) {
            return res.status(400).json({ error: 'ID de matrícula no válido.' });
        }

        const [cabecera] = await db.query(
            `SELECT
                m.id AS matricula_id,
                m.alumno_id,
                m.fecha_registro,
                COALESCE(pa.clave, m.periodo) AS periodo_clave,
                COALESCE(pa.nombre, m.periodo) AS periodo_nombre,
                al.matricula,
                al.nombre,
                al.apellidos,
                p.nombre AS carrera
             FROM matriculas m
             INNER JOIN alumnos al ON m.alumno_id = al.id
             INNER JOIN programas p ON al.programa_id = p.id
             LEFT JOIN periodos_academicos pa ON m.periodo_id = pa.id
             WHERE m.id = ?`,
            [matriculaId]
        );

        if (cabecera.length === 0) {
            return res.status(404).json({ error: 'La inscripción solicitada no existe.' });
        }

        const info = cabecera[0];

        // Si el usuario autenticado es alumno, solo puede descargar su propio comprobante
        if (req.usuario?.rol === 'alumno' && Number(req.usuario.alumno_id) !== Number(info.alumno_id)) {
            return res.status(403).json({ error: 'Solo puedes descargar tus propios comprobantes de inscripción.' });
        }

        const [materiasInscritas] = await db.query(
            `SELECT
                mat.nombre AS materia,
                mat.creditos,
                g.nombre AS grupo,
                GROUP_CONCAT(
                    CONCAT(h.dia_semana, ' ', TIME_FORMAT(h.hora_inicio, '%H:%i'), '-', TIME_FORMAT(h.hora_fin, '%H:%i'), ' (', COALESCE(h.aula, 'Por asignar'), ')')
                    ORDER BY FIELD(h.dia_semana, 'Lunes','Martes','Miércoles','Jueves','Viernes','Sábado'), h.hora_inicio
                    SEPARATOR '; '
                ) AS horarios
             FROM matricula_detalle md
             INNER JOIN grupos g ON md.grupo_id = g.id
             INNER JOIN materias mat ON g.materia_id = mat.id
             LEFT JOIN horarios h ON g.id = h.grupo_id
             WHERE md.matricula_id = ?
             GROUP BY md.id, mat.nombre, mat.creditos, g.nombre
             ORDER BY mat.nombre ASC`,
            [matriculaId]
        );

        return generarComprobantePDF(res, info, materiasInscritas);
    } catch (err) {
        return next(err);
    }
};