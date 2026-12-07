CREATE TABLE IF NOT EXISTS journal_entries (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(255) NOT NULL,
  card_name VARCHAR(255) NOT NULL,
  reflection TEXT NOT NULL,
  date VARCHAR(20) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO journal_entries (title, card_name, reflection, date) VALUES
('My first reading', 'The Fool', 'I drew The Fool today. I feel ready for a new beginning.', '2026-12-01');
