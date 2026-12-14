const fs = require('fs');
const path = require('path');
const db = require('../config/db');
const { uploadsDir } = require('../config/upload');

exports.getDocumentos = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            `SELECT
                d.id,
                d.aspirante_id,
                CONCAT(a.nombre, ' ', a.apellidos) AS aspirante_nombre,
                a.email AS aspirante_email,
                p.nombre AS programa_nombre,
                d.tipo_documento,
                d.ruta_archivo,
                d.mime_type,
                d.tamano_bytes,
                d.estatus,
                d.observacion,
                d.fecha_carga
             FROM documentos d
             INNER JOIN aspirantes a ON d.aspirante_id = a.id
             INNER JOIN programas p ON a.programa_id = p.id
             ORDER BY d.fecha_carga DESC, d.id DESC`
        );
        return res.json(rows);
    } catch (err) {
        return next(err);
    }
};

exports.actualizarEstatusDocumento = async (req, res, next) => {
    try {
        const id = Number(req.params.id);
        const estatus = (req.body.estatus || '').trim();
        const observacion = (req.body.observacion || '').trim() || null;

        const estadosValidos = ['En revisión', 'Aprobado', 'Rechazado'];
        if (!id || !estadosValidos.includes(estatus)) {
            return res.status(400).json({ error: 'Estatus de documento no válido.' });
        }

        const [result] = await db.query(
            'UPDATE documentos SET estatus = ?, observacion = ? WHERE id = ?',
            [estatus, observacion, id]
        );

        if (result.affectedRows === 0) {
            return res.status(404).json({ error: 'Documento no encontrado.' });
        }

        return res.json({ message: 'Estatus del documento actualizado.', id, estatus });
    } catch (err) {
        return next(err);
    }
};

exports.descargarDocumentoSeguro = async (req, res, next) => {
    try {
        const id = Number(req.params.id);
        if (!id) {
            return res.status(400).json({ error: 'ID de documento no válido.' });
        }

        const [rows] = await db.query(
            `SELECT d.id, d.aspirante_id, d.ruta_archivo, asp.email AS aspirante_email
             FROM documentos d
             INNER JOIN aspirantes asp ON d.aspirante_id = asp.id
             WHERE d.id = ?`,
            [id]
        );

        if (rows.length === 0) {
            return res.status(404).json({ error: 'Documento no encontrado.' });
        }

        const docRow = rows[0];
        if (
            req.usuario.rol === 'alumno' &&
            (req.usuario.email || '').toLowerCase() !== (docRow.aspirante_email || '').toLowerCase()
        ) {
            return res.status(403).json({ error: 'No tienes permiso para acceder a este documento.' });
        }

        const nombreArchivo = path.basename(docRow.ruta_archivo);
        const rutaCompleta = path.resolve(uploadsDir, nombreArchivo);

        if (!rutaCompleta.startsWith(path.resolve(uploadsDir)) || !fs.existsSync(rutaCompleta)) {
            return res.status(404).json({ error: 'El archivo físico no se encuentra en el servidor.' });
        }

        return res.sendFile(rutaCompleta);
    } catch (err) {
        return next(err);
    }
};