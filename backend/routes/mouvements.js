const express = require('express');
const router = express.Router();
const pool = require('../db');

router.get('/', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT m.*, u.nom, u.prenom, p.nom_produit, l.num_lot
       FROM mouvement_stock m
       JOIN utilisateur u ON u.id_utilisateur = m.id_utilisateur
       JOIN lot l ON l.id_lot = m.id_lot
       JOIN produit p ON p.id_produit = l.id_produit
       ORDER BY m.date_mouvement DESC LIMIT 20`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;