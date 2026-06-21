const express = require('express');
const router = express.Router();
const pool = require('../db');

router.get('/', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT p.*, l.num_lot, l.quantite, l.date_peremption, 
              l.date_fabrication, z.nom_zone, z.temperature
       FROM produit p
       LEFT JOIN lot l ON l.id_produit = p.id_produit
       LEFT JOIN zone z ON z.id_zone = l.id_zone
       ORDER BY p.id_produit`
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/search', async (req, res) => {
  const { q } = req.query;
  try {
    const result = await pool.query(
      `SELECT p.*, l.num_lot, l.quantite, l.date_peremption,
              z.nom_zone, z.temperature
       FROM produit p
       LEFT JOIN lot l ON l.id_produit = p.id_produit
       LEFT JOIN zone z ON z.id_zone = l.id_zone
       WHERE p.nom_produit ILIKE $1 OR l.num_lot ILIKE $1`,
      [`%${q}%`]
    );
    res.json(result.rows);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

router.get('/scan/:lot', async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT p.*, l.num_lot, l.quantite, l.date_peremption,
              z.nom_zone, z.temperature
       FROM produit p
       JOIN lot l ON l.id_produit = p.id_produit
       LEFT JOIN zone z ON z.id_zone = l.id_zone
       WHERE l.num_lot = $1`,
      [req.params.lot]
    );
    if (result.rows.length === 0) {
      return res.status(404).json({ message: 'Produit non trouvé' });
    }
    res.json(result.rows[0]);
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;