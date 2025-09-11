const Bill = require('../models/bill');
const Product = require('../models/product');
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
        const session = await Bill.startSession();
        session.startTransaction();
        try {
            const { products, totalAmount, perdiscount, staff, userId } = req.body;
            if (!products || !totalAmount ) {
                return res.status(400).json({ error: 'Vui lòng cung cấp đầy đủ thông tin hóa đơn' });
            }

            // Duyệt qua từng sản phẩm trong hóa đơn
            for (let item of products) {
                const product = await Product.findById(item.productId).session(session);
                if (!product) {
                    throw new Error(`Sản phẩm với ID ${item.productId} không tồn tại`);
                }
                if (product.quantity < item.quantity) {
                    throw new Error(`Sản phẩm ${product.name} không đủ số lượng tồn kho`);
                }

                // Trừ số lượng tồn kho
                product.quantity -= item.quantity;
                await product.save({ session });
            }

            const newBill = new Bill({
                products,
                totalAmount,
                perdiscount,
                staff,
                userId,
            });

            const savedBill = await newBill.save({ session });

            await session.commitTransaction();
            session.endSession();

            res.status(201).json(savedBill);
        } catch (error) {
            await session.abortTransaction();
            session.endSession();
            res.status(500).json({ error: error.message || 'Lỗi khi tạo hóa đơn mới' });
        }
    },
    deleteBill: async (req, res) => {
        const sessiom = await Bill.startSession();
        session.startTransaction();
        try {
            const bill = await Bill.findById(req.params.id).session(session);
            if (!bill) {
                await session.abortTransaction();
                session.ensSession();
                return res.status(404).json({ error: 'Hóa đơn không tồn tại' });
            }
            for( let item of bill.products) {
                const product = await Product.findById(item.productId).session(session);
                if(product) {
                    product.quantity += item.quantity;
                    await product.save({ session });
            }
        }

            await Bill.findByIdAndDelete(req.params.id).session(session);
            await sessiom.commitTransaction();
            session.endSession();
            res.status(200).json({ message: 'Xóa hóa đơn thành công' });
        } catch (error) {
            await session.abortTransaction();
            session.endSession();
            res.status(500).json({ error: 'Lỗi khi xóa hóa đơn' })
        }
    },
    getBillsByStaffId: async (req, res) => {
        try {
            const {staffId}  = req.params;
            const bills = await Bill.find({ staff: staffId })
            .populate('userId')
            .populate('products.productId');

            if(!bills || bills.length === 0) {
                return res.status(404).json({ error: 'Không tìm thấy hóa đơn nào cho nhân viên này' });
            }

            res.json(bills);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin hóa đơn của nhân viên' });
        }
    }
}

module.exports = billController;