const express = require('express');
const router = express.Router();
const programasController = require('../controllers/programasController');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.get('/', programasController.getAllProgramas);
router.post('/', verificarToken, autorizarRol('admin'), programasController.crearPrograma);

module.exports = router;