const express = require('express');
const router = express.Router();
const produkController = require('../controllers/produkController');
const auth = require('../middleware/auth');

router.get('/', auth, produkController.getProduk);
router.post('/', auth, produkController.addProduk);
router.put('/:id', auth, produkController.updateProduk);
router.delete('/:id', auth, produkController.deleteProduk);

module.exports = router;
