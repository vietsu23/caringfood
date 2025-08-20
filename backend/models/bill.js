const mongoose = required('mongoose');

const billSchema = new mongoose.Schema({
    userId: {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'User',
        required: true,
    },
    products: [{
        productId: {
            type: mongoose.Schema.Types.ObjectId,
            ref: 'Product',
            required: true,
        },
        quantity: {
            type: Number,
            required: true,
        },
    }],
    totalAmount: {
        type: Number,
        required: true,
    },
    perdiscount: {
        type: Number,
        default: 0,
    },
    sellDate: {
        type: Date,
        default: Date.now,
    },
    staff : {
        type: mongoose.Schema.Types.ObjectId,
        ref: 'Staff',
        required: true,
    }
});

module.exports = mongoose.model('Bill', billSchema);