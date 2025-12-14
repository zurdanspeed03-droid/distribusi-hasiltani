const bcrypt = require('bcryptjs');
const jwt = require('jsonwebtoken');
const dotenv = require('dotenv');
dotenv.config();
const User = require('../models/petaniModel');

exports.signup = (req, res) => {
    const { nama, email, password, role } = req.body;
    if (!nama || !email || !password || !role) {
        return res.status(400).json({ message: "Semua field wajib diisi" });
    }

    User.findByEmail(email, async (err, user) => {
        if (user) return res.status(400).json({ message: "Email sudah terdaftar" });

        const hashedPassword = await bcrypt.hash(password, 10);

        User.create({ nama, email, password: hashedPassword, role }, (err) => {
            if (err) return res.status(500).json({ message: err.message });
            res.json({ message: "Signup berhasil" });
        });
    });
};

exports.login = (req, res) => {
    const { email, password } = req.body;
    if (!email || !password) return res.status(400).json({ message: "Email & password wajib diisi" });

    User.findByEmail(email, async (err, user) => {
        if (!user) return res.status(400).json({ message: "Email belum terdaftar" });

        const isMatch = await bcrypt.compare(password, user.password);
        if (!isMatch) return res.status(400).json({ message: "Password salah" });

        const token = jwt.sign({ id: user.id, role: user.role }, process.env.JWT_SECRET, { expiresIn: '1d' });
        res.json({ message: "Login berhasil", token, user: { id: user.id, nama: user.nama, role: user.role } });
    });
};
