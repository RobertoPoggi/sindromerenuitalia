-- ─── MIGRAZIONE 0018: tabella testimonianze (sezione «Dare voce a ReNU») ──────
-- Data: 2026-12-17
-- La tabella esiste già in produzione (creata manualmente, 3 video YouTube).
-- Qui viene formalizzata nel repo per gli altri ambienti; IF NOT EXISTS non
-- tocca i dati esistenti. Nessun INSERT: i video sono già presenti in D1.

CREATE TABLE IF NOT EXISTS testimonianze (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  created_at  DATETIME DEFAULT CURRENT_TIMESTAMP,
  nome_it     TEXT NOT NULL,
  nome_en     TEXT NOT NULL DEFAULT '',
  sottotitolo_it TEXT DEFAULT '',
  sottotitolo_en TEXT DEFAULT '',
  data_it     TEXT DEFAULT '',
  data_en     TEXT DEFAULT '',
  video_url   TEXT NOT NULL,
  thumb_url   TEXT DEFAULT '',
  durata      TEXT DEFAULT '',
  intro_it    TEXT DEFAULT '',
  intro_en    TEXT DEFAULT '',
  tags_it     TEXT DEFAULT '',
  tags_en     TEXT DEFAULT '',
  ordine      INTEGER DEFAULT 0,
  attiva      INTEGER DEFAULT 1
);
CREATE INDEX IF NOT EXISTS idx_testimonianze_ordine ON testimonianze(ordine, attiva);
