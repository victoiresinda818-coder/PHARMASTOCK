const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');

dotenv.config();

const app = express();
app.use(cors());
app.use(express.json());

// Routes
const produits = require('./routes/produits');
const mouvements = require('./routes/mouvements');
const auth = require('./routes/auth');

app.use('/api/produits', produits);
app.use('/api/mouvements', mouvements);
app.use('/api/auth', auth);

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(` Serveur PharmaStock démarré sur le port ${PORT}`);
});