const Product = required ('../models/product');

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
            const { name, price, quantity, descrption, category} = req.body;
            if (!name || !price || !quantity || !category) {
                return res.status(400).json({ error: 'Vui lòng cung cấp đầy đủ thông tin sản phẩm' });
            }
            if (!req.files || !req.files.image) {
                return res.status(400).json({ error: "Chưa chọn file ảnh sản phẩm" });
            }

            const imgAddProduct = await cloudinary.uploader.upload(
                req.files.image[0].path,
                {
                    folder: "Caringfood/productimg",
                    public_id: `${Date.now()}_product`,
                    overwrite: true,
                }
            );
            const newProduct = new Product({
                name,
                price,
                quantity,
                description,
                imageUrl: imgAddProduct.secure_url,
                category: category,
            });
            const savedProduct = await newProduct.save();
            res.status(201).json(savedProduct);
        } catch (error) {
            res.status(500).json({ error: 'Lỗi khi thêm sản phẩm mới' });
        }
    },

    updateProduct: async (req, res) => {
        try {
            const existingProduct = await Product.findById(req.params.id);
            if (!existingProduct) return res.status(404).json({ error: 'Sản phẩm không tồn tại' });
            
            if (existingProduct.imageUrl) {
                const result = await clodudinary.api.resources({
                    type: "upload",
                    prefix: existingProduct.imageUrl,
                    max_results: 1,
                });

                if (result.resources.length > 0) {
                    await cloudinary.uploader.destroy(result.resources[0].public_id);
                }
            }
            let updateData = { ...req.body };
            if (req.file) {
                const uploadResult = await clodudinary.uploader.upload(req.file.path, {
                    folder: "Caringfood/productimg",
                    public_id: `${req.params.id}_product`,
                    overwrite: true,                    
                });
                updateData.imageUrl = uploadResult.secure_url;
            }

            const updateProduct = await Product.findByIdAndUpdate(
                req.params.id,
                updateData,
                { new: true}
            );
            res.json(updateProduct);
        } catch (error) {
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