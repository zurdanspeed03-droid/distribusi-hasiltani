const sqlite3 = require('sqlite3').verbose();
const path = require('path');
const dotenv = require('dotenv');
dotenv.config();

const dbPath = path.resolve(__dirname, process.env.DB_FILE || 'database.sqlite');

const db = new sqlite3.Database(dbPath, (err) => {
    if (err) console.error("Database connection error:", err.message);
    else console.log("Connected to SQLite database");
});

// Create tables if not exist
db.serialize(() => {
    db.run(`CREATE TABLE IF NOT EXISTS users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        email TEXT UNIQUE NOT NULL,
        password TEXT NOT NULL,
        role TEXT NOT NULL
    )`);

    db.run(`CREATE TABLE IF NOT EXISTS produk (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama_produk TEXT NOT NULL,
        harga REAL NOT NULL,
        stok INTEGER NOT NULL,
        petani_id INTEGER,
        FOREIGN KEY(petani_id) REFERENCES users(id)
    )`);

    db.run(`CREATE TABLE IF NOT EXISTS orders (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        produk_id INTEGER,
        pembeli_id INTEGER,
        jumlah INTEGER,
        status TEXT DEFAULT 'pending',
        FOREIGN KEY(produk_id) REFERENCES produk(id),
        FOREIGN KEY(pembeli_id) REFERENCES users(id)
    )`);
});

module.exports = db;
