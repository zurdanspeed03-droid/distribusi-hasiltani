// routes/authRoutes.js
const express = require('express');
const router = express.Router();

// POST /login
router.post('/login', (req, res) => {
  // Cek apakah body request ada
  if (!req.body || Object.keys(req.body).length === 0) {
    console.log('ERROR: Body request login kosong atau tidak valid');
    return res.status(400).json({ message: "Body request login kosong atau tidak valid" });
  }

  const { email, password } = req.body;
  console.log('REQ.BODY:', req.body);
  console.log('Email:', email, 'Password:', password);

  // Cek email dan password kosong
  if (!email || !password) {
    console.log('ERROR: Email atau password kosong!');
    return res.status(400).json({ message: "Email dan password wajib diisi" });
  }

  // Dummy login
  if (email === "petani@example.com" && password === "123") {
    console.log('Login petani berhasil');
    return res.json({ token: "dummy_token", user: { role: "petani", email } });
  } else if (email === "pembeli@example.com" && password === "123") {
    console.log('Login pembeli berhasil');
    return res.json({ token: "dummy_token", user: { role: "pembeli", email } });
  } else {
    console.log('Login gagal: Email atau password salah');
    return res.status(401).json({ message: "Email atau password salah" });
  }
});

// POST /signup (contoh sederhana)
router.post('/signup', (req, res) => {
  if (!req.body || Object.keys(req.body).length === 0) {
    console.log('ERROR: Body request signup kosong atau tidak valid');
    return res.status(400).json({ message: "Body request signup kosong atau tidak valid" });
  }

  const { nama, email, password, role } = req.body;
  console.log('Signup body:', req.body);

  if (!nama || !email || !password || !role) {
    console.log('ERROR: Semua field signup wajib diisi');
    return res.status(400).json({ message: "Semua field signup wajib diisi" });
  }

  // Dummy signup, bisa diganti DB nanti
  console.log(`Signup berhasil: ${nama} sebagai ${role}`);
  return res.status(201).json({ message: "Signup berhasil", user: { nama, email, role } });
});

module.exports = router;
