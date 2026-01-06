DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS daily_summaries;

CREATE TABLE users (
  id TEXT PRIMARY KEY,
  email TEXT UNIQUE,
  premium_status BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE daily_summaries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id TEXT,
  date TEXT, -- ISO8601 YYYY-MM-DD
  avg_db REAL,
  max_db REAL,
  exposure_over_80db_min INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY(user_id) REFERENCES users(id),
  UNIQUE(user_id, date)
);

-- Index for faster queries on stats
CREATE INDEX idx_summaries_user_date ON daily_summaries(user_id, date);
