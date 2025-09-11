const Product = require('../models/product');
const cloudinary = require('../config/Cloudinary');
const productController = {
    getAllProducts: async (req, res) => {
        try {
            const products = await Product.find();
            res.json(products);
        } catch (error) {
            res.status(404).json({messeage: 'Không thể lấy thông tin sản phẩm'})
        }
    },

    getProductById: async (req, res) => {
        try {
            const product = await Product.findById(req.params.id);
            if (!product) {
                return res.status(404).json({ error: 'Sản phẩm không tồn tại' })
            };
            res.json(products);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi lấy thông tin sản phẩm' });
        }
    },

    addProduct: async (req, res) => {
        try {
            const { name, price, quantity, description, code, importedPrice, barcode} = req.body;
            if (!name || !price || !quantity || !code || !importedPrice) {
                return res.status(400).json({ error: 'Vui lòng cung cấp đầy đủ thông tin sản phẩm' });
            }
            if (!req.file) {
                return res.status(400).json({ error: "Chưa chọn file ảnh sản phẩm" });
            }

            const imgAddProduct = await cloudinary.uploader.upload(req.file.path, {
                folder: "Caringfood/productimg",
                public_id: `${Date.now()}_product`,
                overwrite: true,
            });
            const newProduct = new Product({
                importedPrice,
                code,
                name,
                price,
                quantity,
                description,
                imageUrl: imgAddProduct.secure_url,
                barcode,
                
            });
            const savedProduct = await newProduct.save();
            res.status(201).json(savedProduct);
        } catch (error) {
             console.error("AddProduct error:", error);
            res.status(500).json({ error: 'Lỗi khi thêm sản phẩm mới' });
        }
    },

    updateProduct: async (req, res) => {
        try {
            const id = req.params.id;

            // Tìm sản phẩm hiện có
            const existingProduct = await Product.findById(id);
            if (!existingProduct) {
                return res.status(404).json({ error: 'Sản phẩm không tồn tại' });
            }

            // Copy dữ liệu từ body
            let updateData = { ...req.body };

            // Nếu có gửi kèm file ảnh mới
            if (req.file) {
                // Nếu sản phẩm đã có ảnh cũ thì xóa trên Cloudinary
                if (existingProduct.imageUrl) {
                    const publicId = existingProduct.imageUrl
                        .split('/')
                        .pop()
                        .split('.')[0]; // lấy public_id từ url cũ

                    await cloudinary.uploader.destroy(`Caringfood/productimg/${publicId}`);
                }

                // Upload ảnh mới
                const uploadResult = await cloudinary.uploader.upload(req.file.path, {
                    folder: "Caringfood/productimg",
                    public_id: `${id}_product`,
                    overwrite: true,
                });

                updateData.imageUrl = uploadResult.secure_url;
            }

            // Cập nhật sản phẩm
            const updatedProduct = await Product.findByIdAndUpdate(
                id,
                updateData,
                { new: true }
            );

            res.json(updatedProduct);

        } catch (error) {
            console.error("UpdateProduct error:", error);
            res.status(500).json({ error: 'Lỗi khi cập nhật thông tin sản phẩm' });
        }
    },

    deleteProduct: async (req, res) => {
        try {
            const deleteProduct = await Product.findById(req.params.id);
            if (!deleteProduct) return res.status(404).json({ error: 'Sản phẩm không tồn tại' });
            const imageUrl = deleteProduct.imageUrl;
            const publicId = imageUrl
                .split('/')
                .slice(-3)
                .join('/')
                .replace(/\.(jpg|jpeg|png|webp)$/i, "");
            await cloudinary.uploader.destroy(publicId);   
            await Product.findByIdAndDelete(req.params.id);
            res.status(200).json({ message: 'Xóa sản phẩm thành công' }); 
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi xóa sản phẩm' })
        }
    },

    importProducts: async (req, res) => {
        try {
            const product = await Product.findById(req.params.id);
            if (!product) return res.status(404).json({ error: 'Sản phẩm không tồn tại' });
            const quantityToAdd = req.body.quantity;
            if (quantityToAdd <= 0) {
                return res.status(400).json({ error: 'Số lượng nhập vào phải lớn hơn 0' });
            };
            product.quantity += quantityToAdd;
            await product.save();
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi nhập sản phẩm' })
        }
    },
}

module.exports = productController;