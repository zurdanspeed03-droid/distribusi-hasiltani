const db = require('../config/db');

module.exports = {
    create: (data, callback) => {
        const { nama, email, password, role } = data;
        db.run(`INSERT INTO users (nama,email,password,role) VALUES (?,?,?,?)`, 
            [nama,email,password,role], callback);
    },
    findByEmail: (email, callback) => {
        db.get(`SELECT * FROM users WHERE email=?`, [email], callback);
    },
    findById: (id, callback) => {
        db.get(`SELECT * FROM users WHERE id=?`, [id], callback);
    }
};
