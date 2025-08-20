const express = require('express');
const router = express.Router();
const productController = require('../controllers/productController');
const upload = require('../config/Multer');

router.get("/", productController.getAllProducts);
router.get("/:id", productController.getProductById);
router.put("/:id", upload, productController.updateProduct);
router.delete("/:id", productController.deleteProduct);
router.post("/", upload, productController.addProduct);
router.patch("/:id/nhapkho", productController.importProducts);

module.exports = router;