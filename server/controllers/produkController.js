const db = require('../config/db');

exports.getProduk = (req, res) => {
    db.all(`SELECT * FROM produk`, [], (err, rows) => {
        if (err) return res.status(500).json({ message: err.message });
        res.json(rows);
    });
};

exports.addProduk = (req, res) => {
    const { nama_produk, harga, stok } = req.body;
    const petani_id = req.user.id;

    if (!nama_produk || !harga || !stok) return res.status(400).json({ message: "Semua field wajib diisi" });

    db.run(`INSERT INTO produk (nama_produk,harga,stok,petani_id) VALUES (?,?,?,?)`,
        [nama_produk, harga, stok, petani_id],
        function(err) {
            if (err) return res.status(500).json({ message: err.message });
            res.json({ message: "Produk berhasil ditambahkan", id: this.lastID });
        });
};

exports.updateProduk = (req, res) => {
    const { id } = req.params;
    const { nama_produk, harga, stok } = req.body;
    db.run(`UPDATE produk SET nama_produk=?, harga=?, stok=? WHERE id=?`,
        [nama_produk, harga, stok, id],
        function(err) {
            if (err) return res.status(500).json({ message: err.message });
            res.json({ message: "Produk berhasil diupdate" });
        });
};

exports.deleteProduk = (req, res) => {
    const { id } = req.params;
    db.run(`DELETE FROM produk WHERE id=?`, [id], function(err) {
        if (err) return res.status(500).json({ message: err.message });
        res.json({ message: "Produk berhasil dihapus" });
    });
};
