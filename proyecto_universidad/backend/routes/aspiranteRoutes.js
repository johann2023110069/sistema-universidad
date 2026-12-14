const express = require('express');
const router = express.Router();
const aspiranteController = require('../controllers/aspiranteController');
const { upload } = require('../config/upload');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.post('/', upload.single('documento'), aspiranteController.registrarAspirante);
router.get('/', verificarToken, autorizarRol('admin'), aspiranteController.getAllAspirantes);
router.put('/:id', verificarToken, autorizarRol('admin'), aspiranteController.actualizarEstatus);

module.exports = router;