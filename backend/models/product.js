const mongoose = require('mongoose');


const productSchema = new mongoose.Schema({
    code: {
        type: String,
        required: true,
        unique: true,
    },
    name:{
        type: String,
        required: true,
    },
    price : {
        type: Number,
        required: true,
    },
    quantity: {
        type: Number,
        required: true,
    },
    description : {
        type: String,
        // required: true,
    },
    imageUrl : {
        type: String,
        default: 'https://via.placeholder.com/150',
    },
    category : {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'Category',
        // required: true,
    },
    sale : {
        type: Number,
        default: 0,
    },
    importedDate: {
        type: Date,
        default: Date.now,
    },
    importedPrice: {
        type: Number,
        required: true,
    },
    barcode: {
        type: String,
        unique: true,
    }
});

module.exports = mongoose.model('Product', productSchema);