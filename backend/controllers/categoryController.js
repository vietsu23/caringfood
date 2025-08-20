const Category = require('../models/category');

const categroryController = {
    getAllCategories: async (req, res) => {
        try {
            const categories = await Category.find();
            res.json(categories);
        } catch (error) {
            res.status(404).json({ error: 'Không thể lấy thông tin danh mục' });
        }
    },

    getCategoryById: async (req, res) => {
        try {
            const category = await Category.findById(req.params.id);
            if (!category) {
                return res.status(404).json({ error: 'Danh mục không tồn tại' });
            }
            res.json(category);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin danh mục' });
        }
    },

    addCategory: async (req, res) => {
        try {
            const { name, description } = req.body;
            if (!name) {
                return res.status(400).json({ error: 'Vui lòng cung cấp tên danh mục' });
            }

            const newCategory = new Category({
                name,
                description,
            });

            const savedCategory = await newCategory.save();
            res.status(201).json(savedCategory);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi thêm danh mục mới' });
        }
    },

    updateCategory: async (req, res) => {
        try {
            const existingCategory = await Category.findById(req.params.id);
            if (!existingCategory) return res.status(404).json({ error: 'Danh mục không tồn tại' });

            const updatedData = { ...req.body };
            const updatedCategory = await Category.findByIdAndUpdate(req.params.id, updatedData, { new: true });
            res.json(updatedCategory);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi cập nhật thông tin danh mục' });
        }
    },
    
    deleteCategory: async (req, res) => {
        try {
            const category = await Category.findByIdAndDelete(req.params.id);
            if (!category) return res.status(404).json({ error: 'Danh mục không tồn tại' });
            res.json({ message: 'Xóa danh mục thành công' });
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi xóa danh mục' });
        }
    }
}

module.exports = categroryController;
