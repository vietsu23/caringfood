const User = require('../models/user');

const userController = {
    getAllUsers: async (req, res) => {
        try {
            const users = await User.find();
            res.json(users);
        } catch (error) {
            res.status(404).json({ message: 'Không thể lấy thông tin người dùng'}); 
        }   
    },
    getUSerById : async (req, res) => {
        try {
            const user = await User.findById(req.params.id).select('-password');
            if (!user) {
                return res.status(404).json({ error: 'Người dùng không tồn tại' });
            }
            res.json(user);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin người dùng' });
        }
    },
    updateUser: async (req, res) => {
        try {
            const existingUser = await User.findById(req.params.id);
            if (!existingUser) return res.status(404).json({ error: 'Người dùng không tồn tại' });
            let updatedData = {...req.body};
            const updateUser = await User.findByIdAndUpdate(req.params.id, updatedData, { new: true });
            res.json(updateUser);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi cập nhật thông tin người dùng' })
        }
    },
    deleteUser: async (req, res) => {
        try {
            const user = await User.findByIdAndDelete(req.params.id);
            if (!user) return res.status(404).json({ error: 'Người dùng không tồn tại' });
            res.json({ message: 'Xóa người dùng thành công' });
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi xóa người dùng' });
        }
    },
    createUser: async (req, res) => {
        try {
            console.log("REQ BODY >>>", req.body);
            const { username, phone, address } = req.body;
            if (!username || !phone || !address) return res.status(400).json({ error: "Vui lòng cung cấp đầy đủ thông tin người dùng"});
            const newUser = new User({
                username,
                phone,
                address,
                // point: 0,
            });
            const savedUser = await newUser.save();
            res.status(201).json(savedUser);            
        } catch (error){
            console.error("CreateUser error:", error);
            res.status(500).json({ error: "Lỗi khi tạo người dùng mới"})
        }
    }
};

module.exports = userController;