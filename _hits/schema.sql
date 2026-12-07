CREATE TABLE IF NOT EXISTS hits (
  id INTEGER PRIMARY KEY,
  at TEXT NOT NULL,
  day TEXT NOT NULL,
  path TEXT NOT NULL,
  tag TEXT NOT NULL DEFAULT '',
  source TEXT NOT NULL DEFAULT '',
  event TEXT NOT NULL,
  country TEXT,
  city TEXT,
  device TEXT,
  visitor TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_hits_day ON hits (day);
