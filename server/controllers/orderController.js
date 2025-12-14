const db = require('../config/db');

exports.getOrders = (req, res) => {
    const userId = req.user.id;
    const role = req.user.role;

    let query = role === 'pembeli'
        ? `SELECT o.*, p.nama_produk, p.harga FROM orders o JOIN produk p ON o.produk_id=p.id WHERE o.pembeli_id=?`
        : `SELECT o.*, p.nama_produk, p.harga, u.nama as pembeli_nama FROM orders o JOIN produk p ON o.produk_id=p.id JOIN users u ON o.pembeli_id=u.id`;

    db.all(query, [userId], (err, rows) => {
        if (err) return res.status(500).json({ message: err.message });
        res.json(rows);
    });
};

exports.addOrder = (req, res) => {
    const { produk_id, jumlah } = req.body;
    const pembeli_id = req.user.id;
    if (!produk_id || !jumlah) return res.status(400).json({ message: "Produk & jumlah wajib diisi" });

    db.run(`INSERT INTO orders (produk_id,pembeli_id,jumlah) VALUES (?,?,?)`,
        [produk_id, pembeli_id, jumlah],
        function(err) {
            if (err) return res.status(500).json({ message: err.message });
            res.json({ message: "Order berhasil dibuat", id: this.lastID });
        });
};
