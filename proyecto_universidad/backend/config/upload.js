const fs = require('fs');
const path = require('path');
const multer = require('multer');

const uploadsDir = path.join(__dirname, '..', 'uploads');
if (!fs.existsSync(uploadsDir)) {
    fs.mkdirSync(uploadsDir, { recursive: true });
}

const FORMATOS_PERMITIDOS = {
    'application/pdf': ['.pdf'],
    'image/jpeg': ['.jpg', '.jpeg'],
    'image/png': ['.png']
};

const storage = multer.diskStorage({
    destination: (req, file, cb) => {
        cb(null, uploadsDir);
    },
    filename: (req, file, cb) => {
        const ext = path.extname(file.originalname || '').toLowerCase();
        const unico = `${Date.now()}-${Math.round(Math.random() * 1e9)}${ext}`;
        cb(null, unico);
    }
});

const fileFilter = (req, file, cb) => {
    const mime = (file.mimetype || '').toLowerCase();
    const ext = path.extname(file.originalname || '').toLowerCase();
    const extensionesValidas = FORMATOS_PERMITIDOS[mime];

    if (!extensionesValidas || !extensionesValidas.includes(ext)) {
        const err = new Error('Tipo de archivo no permitido. Solo se aceptan PDF, JPG y PNG.');
        err.statusCode = 400;
        return cb(err, false);
    }
    return cb(null, true);
};

const maxMb = Number(process.env.MAX_UPLOAD_MB || 5);

const upload = multer({
    storage,
    fileFilter,
    limits: {
        fileSize: maxMb * 1024 * 1024
    }
});

module.exports = { upload, uploadsDir };