const express = require('express');
const router = express.Router();
const catalogoController = require('../controllers/catalogoController');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.get('/periodos', catalogoController.getPeriodos);
router.post('/periodos', verificarToken, autorizarRol('admin'), catalogoController.crearPeriodo);

router.get('/materias', catalogoController.getMaterias);
router.post('/materias', verificarToken, autorizarRol('admin'), catalogoController.crearMateria);

router.get('/grupos-horarios', catalogoController.getGruposYHorarios);
router.post('/grupos-horarios', verificarToken, autorizarRol('admin'), catalogoController.crearGrupoConHorario);

module.exports = router;