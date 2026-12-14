const express = require('express');
const router = express.Router();
const documentoController = require('../controllers/documentoController');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.get('/', verificarToken, autorizarRol('admin'), documentoController.getDocumentos);
router.put('/:id/estatus', verificarToken, autorizarRol('admin'), documentoController.actualizarEstatusDocumento);
router.get('/:id/archivo', verificarToken, documentoController.descargarDocumentoSeguro);

module.exports = router;