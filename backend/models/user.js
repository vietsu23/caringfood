const mongoose = require('mongoose');

const userSchema = new mongoose.Schema({
    username: {
        type: String,
        reuired: true,
    },
    phone: {
        type: String,
        required: true,
        unique: true,
    },
    point: {
        type: Number,
        default: 0,
    },
    address: {
        type: String,
    }
});

module.exports = mongoose.model('User', userSchema);
