// server.js - Express API for the Arcana Lite journal (CRUD)
require('dotenv').config();
const express = require('express');
const cors = require('cors');
const { pool, initDb } = require('./db');

const app = express();
app.use(cors());          // allow requests from other origins (the Flutter app)
app.use(express.json());  // read JSON sent in the request body

// Make sure the table exists before handling any request.
const ready = initDb().catch((err) => console.error('DB init failed:', err.message));
app.use(async (req, res, next) => { await ready; next(); });

// Check that the server is running.
app.get('/', (req, res) => res.send('Arcana Lite API is running'));

// READ all entries (newest first)
app.get('/api/journal', async (req, res) => {
  try {
    const [rows] = await pool.query(
      'SELECT id, title, card_name, reflection, date FROM journal_entries ORDER BY id DESC'
    );
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to load entries' });
  }
});

// CREATE a new entry
app.post('/api/journal', async (req, res) => {
  const { title, card_name, reflection, date } = req.body;
  if (!title || !card_name || !reflection || !date) {
    return res.status(400).json({ error: 'title, card_name, reflection and date are required' });
  }
  try {
    const [result] = await pool.query(
      'INSERT INTO journal_entries (title, card_name, reflection, date) VALUES (?, ?, ?, ?)',
      [title, card_name, reflection, date]
    );
    res.status(201).json({ id: result.insertId, title, card_name, reflection, date });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to create entry' });
  }
});

// UPDATE an entry by id
app.put('/api/journal/:id', async (req, res) => {
  const { title, card_name, reflection, date } = req.body;
  const id = Number(req.params.id);
  try {
    const [result] = await pool.query(
      'UPDATE journal_entries SET title = ?, card_name = ?, reflection = ?, date = ? WHERE id = ?',
      [title, card_name, reflection, date, id]
    );
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Entry not found' });
    res.json({ id, title, card_name, reflection, date });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to update entry' });
  }
});

// DELETE an entry by id
app.delete('/api/journal/:id', async (req, res) => {
  try {
    const [result] = await pool.query('DELETE FROM journal_entries WHERE id = ?', [Number(req.params.id)]);
    if (result.affectedRows === 0) return res.status(404).json({ error: 'Entry not found' });
    res.json({ message: 'Deleted' });
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'Failed to delete entry' });
  }
});

// Start the server only when run directly (Vercel imports the app instead).
if (require.main === module) {
  const port = process.env.PORT || 3000;
  app.listen(port, () => console.log(`Arcana Lite API listening on port ${port}`));
}

module.exports = app;
