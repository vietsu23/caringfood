const billRoutes = require('./bill');
const categoryRoutes = require('./category');
const productRoutes = require('./product');
const userRoutes = require('./user');
const staffRoutes = require('./staff');
const InitRoutes = (app) => {
    app.use('/api/bills', billRoutes);
    app.use('/api/categories', categoryRoutes);
    app.use('/api/products', productRoutes);
    app.use('/api/users', userRoutes);
    app.use('/api/staffs', staffRoutes);
};
module.exports = InitRoutes;