const multer = require('multer');
const cloudinary = require('../config/Cloudinary');
const { CloudinaryStorage } = require('multer-storage-cloudinary');

const storage = new CloudinaryStorage({
    cloudinary: cloudinary,
    params: async (req, file) => {
        const folderName = req.body.folderName || 'productimg';
        const fileName = path.parse(file.originalname).name
        .replace(/\s+/g, '-')
        .replace(/[^a-zA-Z0-9-]/g, '');

        return {
            folder: folderName,
            alowed_formats: ['jpg', 'png', 'jpeg'],
            public_id: `${folderName}-$Date.now()}`,
            resource_type: 'image',
        };
    },       
});

const upload = multer({storage: storage});
module. exports = upload;