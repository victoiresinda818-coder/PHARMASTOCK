const express = require('express');
const router = express.Router();
const pool = require('../db');

router.post('/login', async (req, res) => {
  const { pin } = req.body;
  try {
    const result = await pool.query(
      'SELECT * FROM utilisateur WHERE matricule = $1', [pin]
    );
    if (result.rows.length === 0) {
      return res.status(401).json({ message: 'PIN incorrect' });
    }
    res.json({ success: true, utilisateur: result.rows[0] });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;