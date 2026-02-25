const express = require('express');
const router = express.Router();
const { protect } = require('../middleware/auth');
const productController = require('../controllers/productController');

// Public route
router.get('/', productController.getProducts);
router.get('/:id', productController.getProduct);

// Protected routes
router.use(protect);
router.post('/', productController.createProduct);
router.put('/:id', productController.updateProduct);
router.delete('/:id', productController.deleteProduct);

module.exports = router;
