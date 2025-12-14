const db = require('../config/db');

const Pembeli = {
    create: (data, callback) => {
        db.query('INSERT INTO users (nama, email, password, role) VALUES (?, ?, ?, ?)',
            [data.nama, data.email, data.password, 'pembeli'],
            callback
        );
    },
    findByEmail: (email, callback) => {
        db.query('SELECT * FROM users WHERE email = ? AND role = "pembeli"', [email], callback);
    }
};

module.exports = Pembeli;
