const bcrypt = require('bcrypt');
const jwt = require('jsonwebtoken');
const db = require('../config/db');

exports.login = async (req, res, next) => {
    try {
        const email = (req.body.email || '').trim().toLowerCase();
        const password = req.body.password || '';

        if (!email || !password) {
            return res.status(400).json({ error: 'Ingresa tu correo y contraseña.' });
        }

        const [rows] = await db.query(
            `SELECT u.id, u.email, u.password_hash, u.rol, u.alumno_id, u.activo,
                    al.matricula, al.nombre, al.apellidos, al.programa_id
             FROM usuarios u
             LEFT JOIN alumnos al ON u.alumno_id = al.id
             WHERE LOWER(u.email) = ?
             LIMIT 1`,
            [email]
        );

        if (rows.length === 0) {
            return res.status(401).json({ error: 'Credenciales inválidas.' });
        }

        const usuario = rows[0];
        if (!usuario.activo) {
            return res.status(403).json({ error: 'El usuario se encuentra inactivo.' });
        }

        const passwordValido = await bcrypt.compare(password, usuario.password_hash);
        if (!passwordValido) {
            return res.status(401).json({ error: 'Credenciales inválidas.' });
        }

        await db.query('UPDATE usuarios SET ultimo_acceso = CURRENT_TIMESTAMP WHERE id = ?', [usuario.id]);

        const payload = {
            id: usuario.id,
            email: usuario.email,
            rol: usuario.rol,
            alumno_id: usuario.alumno_id || null
        };

        const token = jwt.sign(payload, process.env.JWT_SECRET, {
            expiresIn: process.env.JWT_EXPIRES_IN || '8h'
        });

        return res.json({
            token,
            usuario: {
                id: usuario.id,
                email: usuario.email,
                rol: usuario.rol,
                alumno_id: usuario.alumno_id,
                matricula: usuario.matricula || null,
                nombre: usuario.nombre || null,
                apellidos: usuario.apellidos || null,
                programa_id: usuario.programa_id || null
            }
        });
    } catch (err) {
        return next(err);
    }
};

// Permite que un aspirante Aceptado con registro en alumnos active su cuenta de acceso con contraseña
exports.activarCuentaAlumno = async (req, res, next) => {
    try {
        const email = (req.body.email || '').trim().toLowerCase();
        const matricula = (req.body.matricula || '').trim().toUpperCase();
        const password = req.body.password || '';

        if (!email || !matricula || password.length < 8) {
            return res.status(400).json({
                error: 'Debes indicar correo, matrícula y una contraseña de al menos 8 caracteres.'
            });
        }

        const [alumnos] = await db.query(
            `SELECT al.id AS alumno_id, al.matricula, asp.email, asp.estatus
             FROM alumnos al
             INNER JOIN aspirantes asp ON al.aspirante_id = asp.id
             WHERE UPPER(al.matricula) = ? AND LOWER(asp.email) = ?
             LIMIT 1`,
            [matricula, email]
        );

        if (alumnos.length === 0 || alumnos[0].estatus !== 'Aceptado') {
            return res.status(400).json({
                error: 'No se encontró un alumno aceptado con esa matrícula y correo.'
            });
        }

        const [existeUsuario] = await db.query(
            'SELECT id FROM usuarios WHERE LOWER(email) = ? OR alumno_id = ?',
            [email, alumnos[0].alumno_id]
        );
        if (existeUsuario.length > 0) {
            return res.status(409).json({ error: 'Esta cuenta ya fue activada anteriormente.' });
        }

        const hash = await bcrypt.hash(password, 12);
        const [result] = await db.query(
            `INSERT INTO usuarios (email, password_hash, rol, alumno_id, activo)
             VALUES (?, ?, 'alumno', ?, 1)`,
            [email, hash, alumnos[0].alumno_id]
        );

        return res.status(201).json({
            message: 'Cuenta de alumno activada correctamente. Ya puedes iniciar sesión.',
            usuario_id: result.insertId
        });
    } catch (err) {
        return next(err);
    }
};

exports.perfil = async (req, res, next) => {
    try {
        const [rows] = await db.query(
            `SELECT u.id, u.email, u.rol, u.alumno_id, u.ultimo_acceso,
                    al.matricula, al.nombre, al.apellidos, al.programa_id, p.nombre AS programa_nombre
             FROM usuarios u
             LEFT JOIN alumnos al ON u.alumno_id = al.id
             LEFT JOIN programas p ON al.programa_id = p.id
             WHERE u.id = ?`,
            [req.usuario.id]
        );
        if (rows.length === 0) {
            return res.status(404).json({ error: 'Usuario no encontrado.' });
        }
        return res.json(rows[0]);
    } catch (err) {
        return next(err);
    }
};