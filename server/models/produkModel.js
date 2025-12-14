const db = require('../config/db');

const Produk = {
    create: (data, callback) => {
        db.query('INSERT INTO produk (nama, harga, stok, petani_id) VALUES (?, ?, ?, ?)',
            [data.nama, data.harga, data.stok, data.petani_id], callback);
    },
    findAll: (callback) => {
        db.query('SELECT * FROM produk', callback);
    }
};

module.exports = Produk;
