const express = require('express');
const router = express.Router();
const alumnoController = require('../controllers/alumnoController');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.get('/', verificarToken, autorizarRol('admin'), alumnoController.getAllAlumnos);
router.get('/:id', verificarToken, alumnoController.getAlumnoPorId);

module.exports = router;