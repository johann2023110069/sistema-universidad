const express = require('express');
const router = express.Router();
const matriculaController = require('../controllers/matriculaController');
const { verificarToken } = require('../middleware/authMiddleware');

router.get('/materias', verificarToken, matriculaController.getMateriasParaMatricular);
router.post('/registrar', verificarToken, matriculaController.registrarMatricula);
router.get('/', verificarToken, matriculaController.getMatriculas);
router.get('/:id/comprobante-pdf', verificarToken, matriculaController.descargarComprobantePDF);

module.exports = router;