const express = require('express');
const router = express.Router();
const productController = require('../controllers/productController');
const upload = require('../config/Multer');

router.get("/", Controller.getAllproducts);
router.get("/:id", productController.getproductById);
router.put("/:id", upload.single('avatar'), productController.updateproduct);
router.delete("/:id", productController.deleteproduct);
router.post("/", upload.array('image', 1), productController.addProduct);
router.patch("/:id/nhapkho", productController.importProduct)

module.exports = router;