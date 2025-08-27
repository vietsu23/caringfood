const Staff = require('../models/staff');

const staffController = {
    getAllStaffs: async (req, res) => {
        try {
            const staffs = await Staff.find();
            res.json(staffs);
        } catch (error) {
            res.status(404).json({ message: 'Không thể lấy thông tin nhân viên' });
        }
    },
    getStaffById: async (req, res) => {
        try {
            const staff = await Staff.findById(req.params.id);
            if (!staff) {
                return res.status(404).json({ error: 'Nhân viên không tồn tại' });
            }
            res.json(staff);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin nhân viên' });
        }
    },
    addStaff: async (req, res) => {
        try {
            const { name, phone, salary, password } = req.body;
            if (!name || !phone || !salary || !password) {
                return res.status(400).json({ error: 'Vui lòng cung cấp đầy đủ thông tin nhân viên' });
            }

            const newStaff = new Staff({
                name,
                phone,
                salary,
                password,
            });

            const savedStaff = await newStaff.save();
            res.status(201).json(savedStaff);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi thêm nhân viên mới' });
        }
    },
    updateStaff: async (req, res) => {
        try {
            const existingStaff = await Staff.findById(req.params.id);
            if (!existingStaff) return res.status(404).json({ error: 'Nhân viên không tồn tại' });

            const updatedData = { ...req.body };
            const updatedStaff = await Staff.findByIdAndUpdate(req.params.id, updatedData, { new: true });
            res.json(updatedStaff);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi cập nhật thông tin nhân viên' });
        }
    },
    deleteStaff: async (req, res) => {
        try {
            const staff = await Staff.findByIdAndDelete(req.params.id);
            if (!staff) return res.status(404).json({ error: 'Nhân viên không tồn tại' });
            res.json({ message: 'Xóa nhân viên thành công' });
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi xóa nhân viên' });
        }
    }
}

module.exports = staffController;