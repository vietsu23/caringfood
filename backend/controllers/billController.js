const Bill = require('../models/bill');

const billController = {
    getAllBills: async (req, res) => {
        try {
            const bills = await Bill.find().populate('userId').populate('products.productId');
            res.json(bills);
        } catch (error) {
            res.status(404).json({ message: 'Không thể lấy thông tin hóa đơn' });
        }
    },
    getBillById: async (req, res) => {
        try {
            const bill = await Bill.findById(req.params.id).populate('userId').populate('products.productId');
            if (!bill) {
                return res.status(404).json({ error: 'Hóa đơn không tồn tại' });
            }
            res.json(bill);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin hóa đơn' });
        }
    },
    createBill: async (req, res) => {
        try {
            const { userId, products, totalAmount, perdiscount, staff } = req.body;
            if (!userId || !products || !totalAmount || !staff) {
                return res.status(400).json({ error: 'Vui lòng cung cấp đầy đủ thông tin hóa đơn' });
            }

            const newBill = new Bill({
                userId,
                products,
                totalAmount,
                perdiscount,
                staff,
            });

            const savedBill = await newBill.save();
            res.status(201).json(savedBill);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi tạo hóa đơn mới' });
        }
    },
    deleteBill: async (req, res) => {
        try {
            const bill = await Bill.findByIdAndDelete(req.params.id);
            if (!bill) return res.status(404).json({ error: 'Hóa đơn không tồn tại' });
            res.json({ message: 'Xóa hóa đơn thành công' });
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi xóa hóa đơn' });
        }
    }
}

module.exports = billController;