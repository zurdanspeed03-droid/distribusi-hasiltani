const db = require('../config/db');

const Order = {
    create: (data, callback) => {
        db.query('INSERT INTO orders (produk_id, pembeli_id, quantity) VALUES (?, ?, ?)',
            [data.produk_id, data.pembeli_id, data.quantity], callback);
    },
    findAll: (callback) => {
        db.query('SELECT * FROM orders', callback);
    }
};

module.exports = Order;
