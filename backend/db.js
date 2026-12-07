// db.js - connects Node.js to the MySQL (TiDB Cloud) database
require('dotenv').config();
const mysql = require('mysql2/promise');

// A "pool" keeps several connections open and reuses them for every request.
const pool = mysql.createPool(process.env.DATABASE_URL);

// Creates the table automatically if it does not exist yet.
async function initDb() {
  await pool.query(`
    CREATE TABLE IF NOT EXISTS journal_entries (
      id INT PRIMARY KEY AUTO_INCREMENT,
      title VARCHAR(255) NOT NULL,
      card_name VARCHAR(255) NOT NULL,
      reflection TEXT NOT NULL,
      date VARCHAR(20) NOT NULL,
      created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4
  `);
}

module.exports = { pool, initDb };
