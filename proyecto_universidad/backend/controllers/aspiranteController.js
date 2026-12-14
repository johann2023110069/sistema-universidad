const db = require('../config/db');

function generarMatriculaUnica(aspiranteId) {
    const sufijoAleatorio = Math.floor(100 + Math.random() * 900);
    return `MAT-${aspiranteId}-${sufijoAleatorio}`;
}

// 1. Registrar aspirante (SIEMPRE inicia en 'Pendiente')
exports.registrarAspirante = async (req, res, next) => {
    const conexion = await db.getConnection();
    try {
        const programaId = Number(req.body.programa_id);
        const nombre = (req.body.nombre || '').trim();
        const apellidos = (req.body.apellidos || '').trim();
        const email = (req.body.email || '').trim().toLowerCase();
        const telefono = (req.body.telefono || '').trim();
        const tipoDocumento = (req.body.tipo_documento || 'Admisión').trim();

        const edad = req.body.edad ? Number(req.body.edad) : 18;
        const municipio = (req.body.municipio || 'Puebla').trim() || 'Puebla';
        const estadoProcedencia = (req.body.estado_procedencia || 'Puebla').trim() || 'Puebla';
        const promedioBachillerato = req.body.promedio_bachillerato !== undefined && req.body.promedio_bachillerato !== ''
            ? Number(req.body.promedio_bachillerato)
            : 8.50;
        const ingresoFamiliarMensual = req.body.ingreso_familiar_mensual !== undefined && req.body.ingreso_familiar_mensual !== ''
            ? Number(req.body.ingreso_familiar_mensual)
            : 12000.00;

        if (!programaId || !nombre || !apellidos || !email) {
            return res.status(400).json({
                error: 'Los campos carrera, nombre, apellidos y correo electrónico son obligatorios.'
            });
        }

        if (!req.file) {
            return res.status(400).json({
                error: 'El documento de admisión es obligatorio (PDF, JPG o PNG).'
            });
        }

        if (Number.isNaN(edad) || edad < 15 || edad > 70) {
            return res.status(400).json({ error: 'La edad debe estar entre 15 y 70 años.' });
        }

        if (Number.isNaN(promedioBachillerato) || promedioBachillerato < 0 || promedioBachillerato > 10) {
            return res.status(400).json({ error: 'El promedio de bachillerato debe estar entre 0 y 10.' });
        }

        if (Number.isNaN(ingresoFamiliarMensual) || ingresoFamiliarMensual < 0) {
            return res.status(400).json({ error: 'El ingreso familiar mensual no puede ser negativo.' });
        }

        const [programas] = await conexion.query(
            'SELECT id FROM programas WHERE id = ? AND activo = 1',
            [programaId]
        );
        if (programas.length === 0) {
            return res.status(400).json({ error: 'El programa académico seleccionado no existe o no está activo.' });
        }

        const [duplicados] = await conexion.query(
            'SELECT id FROM aspirantes WHERE LOWER(email) = ?',
            [email]
        );
        if (duplicados.length > 0) {
            return res.status(409).json({ error: 'Ya existe un aspirante registrado con ese correo electrónico.' });
        }

        await conexion.beginTransaction();

        const [resultAspirante] = await conexion.query(
            `INSERT INTO aspirantes (
                programa_id, nombre, apellidos, email, telefono,
                edad, municipio, estado_procedencia, promedio_bachillerato, ingreso_familiar_mensual,
                estatus
             )
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 'Pendiente')`,
            [
                programaId, nombre, apellidos, email, telefono || null,
                edad, municipio, estadoProcedencia, promedioBachillerato, ingresoFamiliarMensual
            ]
        );
        const aspiranteId = resultAspirante.insertId;

        const rutaRelativa = `uploads/${req.file.filename}`;
        await conexion.query(
            `INSERT INTO documentos (aspirante_id, tipo_documento, ruta_archivo, mime_type, tamano_bytes, estatus)
             VALUES (?, ?, ?, ?, ?, 'En revisión')`,
            [aspiranteId, tipoDocumento, rutaRelativa, req.file.mimetype, req.file.size]
        );

        await conexion.query(
            `INSERT INTO historial_estatus_admision (aspirante_id, estatus_anterior, estatus_nuevo, motivo)
             VALUES (?, NULL, 'Pendiente', 'Registro inicial de solicitud de admisión')`,
            [aspiranteId]
        );

        await conexion.commit();

        return res.status(201).json({
            message: 'Solicitud registrada con éxito. Tu estatus inicial es Pendiente de revisión.',
            aspirante: {
                id: aspiranteId,
                programa_id: programaId,
                nombre,
                apellidos,
                email,
                edad,
                municipio,
                estado_procedencia: estadoProcedencia,
                promedio_bachillerato: promedioBachillerato,
                ingreso_familiar_mensual: ingresoFamiliarMensual,
                estatus: 'Pendiente'
            }
        });
    } catch (err) {
        await conexion.rollback();
        if (err.code === 'ER_DUP_ENTRY') {
            return res.status(409).json({ error: 'El correo electrónico ya se encuentra registrado.' });
        }
        return next(err);
    } finally {
        conexion.release();
    }
};

// 2. Obtener lista de aspirantes (con nombre de carrera y matrícula si ya fue aceptado)
exports.getAllAspirantes = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            `SELECT
                a.id,
                a.programa_id,
                p.nombre AS programa_nombre,
                a.nombre,
                a.apellidos,
                a.email,
                a.telefono,
                a.edad,
                a.municipio,
                a.estado_procedencia,
                a.promedio_bachillerato,
                a.ingreso_familiar_mensual,
                a.estatus,
                a.observaciones_admin,
                a.fecha_postulacion,
                al.id AS alumno_id,
                al.matricula
             FROM aspirantes a
             INNER JOIN programas p ON a.programa_id = p.id
             LEFT JOIN alumnos al ON al.aspirante_id = a.id
             ORDER BY a.fecha_postulacion DESC, a.id DESC`
        );
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

// 3. Actualizar estatus (Aceptado / Rechazado / Pendiente) con transacción
exports.actualizarEstatus = async (req, res, next) => {
    const conexion = await db.getConnection();
    try {
        const aspiranteId = Number(req.params.id);
        const nuevoEstatus = (req.body.estatus || '').trim();
        const motivo = (req.body.observaciones_admin || req.body.motivo || '').trim() || null;
        const usuarioId = req.usuario?.id || null;

        const estadosValidos = ['Pendiente', 'Aceptado', 'Rechazado'];
        if (!aspiranteId || !estadosValidos.includes(nuevoEstatus)) {
            return res.status(400).json({
                error: 'Estatus no válido. Debe ser Pendiente, Aceptado o Rechazado.'
            });
        }

        await conexion.beginTransaction();

        const [aspirantes] = await conexion.query(
            'SELECT * FROM aspirantes WHERE id = ? FOR UPDATE',
            [aspiranteId]
        );
        if (aspirantes.length === 0) {
            await conexion.rollback();
            return res.status(404).json({ error: 'Aspirante no encontrado.' });
        }

        const aspirante = aspirantes[0];
        const estatusAnterior = aspirante.estatus;

        await conexion.query(
            'UPDATE aspirantes SET estatus = ?, observaciones_admin = ? WHERE id = ?',
            [nuevoEstatus, motivo, aspiranteId]
        );

        if (estatusAnterior !== nuevoEstatus || motivo) {
            await conexion.query(
                `INSERT INTO historial_estatus_admision
                    (aspirante_id, estatus_anterior, estatus_nuevo, motivo, cambiado_por_usuario_id)
                 VALUES (?, ?, ?, ?, ?)`,
                [aspiranteId, estatusAnterior, nuevoEstatus, motivo, usuarioId]
            );
        }

        let alumnoCreado = null;

        if (nuevoEstatus === 'Aceptado') {
            const [alumnosExistentes] = await conexion.query(
                'SELECT id, matricula FROM alumnos WHERE aspirante_id = ?',
                [aspiranteId]
            );

            if (alumnosExistentes.length === 0) {
                let matricula = generarMatriculaUnica(aspiranteId);
                let intentos = 0;
                while (intentos < 5) {
                    const [dupMat] = await conexion.query(
                        'SELECT id FROM alumnos WHERE matricula = ?',
                        [matricula]
                    );
                    if (dupMat.length === 0) break;
                    matricula = generarMatriculaUnica(aspiranteId);
                    intentos += 1;
                }

                const [resAlumno] = await conexion.query(
                    `INSERT INTO alumnos (matricula, aspirante_id, programa_id, nombre, apellidos)
                     VALUES (?, ?, ?, ?, ?)`,
                    [matricula, aspirante.id, aspirante.programa_id, aspirante.nombre, aspirante.apellidos]
                );

                alumnoCreado = {
                    id: resAlumno.insertId,
                    matricula,
                    aspirante_id: aspirante.id
                };
            } else {
                alumnoCreado = alumnosExistentes[0];
            }
        }

        await conexion.commit();

        return res.json({
            message: `Estatus actualizado a ${nuevoEstatus}.`,
            estatus: nuevoEstatus,
            alumno: alumnoCreado
        });
    } catch (err) {
        await conexion.rollback();
        return next(err);
    } finally {
        conexion.release();
    }
};