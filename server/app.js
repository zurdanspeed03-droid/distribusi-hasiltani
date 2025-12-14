// app.js
const express = require('express');
const bodyParser = require('body-parser');
const cors = require('cors');
const dotenv = require('dotenv');
dotenv.config();

const authRoutes = require('./routes/authRoutes');
const produkRoutes = require('./routes/produkRoutes');
const orderRoutes = require('./routes/orderRoutes');
const errorHandler = require('./middleware/errorHandler');

const app = express();

// Middleware
app.use(cors({
  origin: '*', // biar semua origin bisa akses, untuk testing
  methods: ['GET','POST','PUT','DELETE','OPTIONS'],
  allowedHeaders: ['Content-Type','Authorization']
}));

app.use(express.json());

// --- Tambahan: log setiap request ---
app.use((req, res, next) => {
  console.log(`Incoming request: ${req.method} ${req.url}`);
  next();
});
// -----------------------------

// Routes
app.use('/api/auth', authRoutes);
app.use('/api/produk', produkRoutes);
app.use('/api/orders', orderRoutes);

// Error handler
app.use(errorHandler);

// Server listening
const PORT = process.env.PORT || 3000;
const HOST = '0.0.0.0'; // supaya bisa diakses dari jaringan lokal

app.listen(PORT, HOST, () => {
  console.log(`Server running on http://${HOST}:${PORT}`);
});
