const readline = require('readline');
const bcrypt = require('bcrypt');
const db = require('../config/db');
require('dotenv').config();

function preguntar(rl, texto) {
    return new Promise((resolve) => rl.question(texto, resolve));
}

async function main() {
    const rl = readline.createInterface({
        input: process.stdin,
        output: process.stdout
    });

    try {
        const email = (await preguntar(rl, 'Correo del administrador: ')).trim().toLowerCase();
        const password = (await preguntar(rl, 'Contraseña (mínimo 8 caracteres): ')).trim();

        if (!email || !email.includes('@')) {
            throw new Error('Correo electrónico no válido.');
        }
        if (password.length < 8) {
            throw new Error('La contraseña debe tener al menos 8 caracteres.');
        }

        const passwordHash = await bcrypt.hash(password, 12);

        await db.query(
            `INSERT INTO usuarios (email, password_hash, rol, activo)
             VALUES (?, ?, 'admin', 1)
             ON DUPLICATE KEY UPDATE
                password_hash = VALUES(password_hash),
                rol = 'admin',
                activo = 1`,
            [email, passwordHash]
        );

        console.log(`Administrador listo para iniciar sesión con: ${email}`);
    } catch (err) {
        console.error('Error al crear el administrador:', err.message);
        process.exitCode = 1;
    } finally {
        rl.close();
        await db.end();
    }
}

main();