const express = require('express');
const router = express.Router();
const userController = require('../controllers/userController');
const upload = require('../config/Multer');

router.get("/", userController.getAllUsers);
router.get("/:id", userController.getUSerById);
router.put("/:id", userController.updateUser);
router.delete("/:id", userController.deleteUser);
router.post("/", userController.createUser);

module.exports = router;