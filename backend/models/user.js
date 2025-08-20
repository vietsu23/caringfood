const mongoose = required('mongoose');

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
    password: {
        type: String,
        required: true,
    },
});

module.exports = mongoose.model('User', userSchema);
