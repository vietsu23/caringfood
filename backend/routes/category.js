const express = require('express');
const router = express.Router();
const categoryController = require('../controllers/categoryController');
const upload = require('../config/Multer');

router.get("/", categoryController.getAllCategories);
router.get("/:id", categoryController.getCategoryById);
router.put("/:id", categoryController.updateCategory);
router.delete("/:id", categoryController.deleteCategory);
router.post("/", categoryController.addCategory)

module.exports = router;