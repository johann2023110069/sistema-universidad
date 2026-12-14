const express = require('express');
const router = express.Router();
const biController = require('../controllers/biController');
const { verificarToken, autorizarRol } = require('../middleware/authMiddleware');

router.get('/dashboard', verificarToken, autorizarRol('admin'), biController.getDashboardBI);

module.exports = router;