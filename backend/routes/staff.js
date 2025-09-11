const express = require('express');
const router = express.Router();
const staffController = require('../controllers/staffController');
const upload = require('../config/Multer');

router.get("/", staffController.getAllStaffs);
router.get("/:id", staffController.getStaffById);
router.put("/:id", staffController.updateStaff);
router.delete("/:id", staffController.deleteStaff);
router.post("/", staffController.addStaff);
router.post("/login", staffController.loginStaff);

module.exports = router;