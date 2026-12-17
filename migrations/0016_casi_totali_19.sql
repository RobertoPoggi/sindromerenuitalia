-- ─── MIGRAZIONE 0016: caso totale 19 famiglie (banner home) ──────────────────
-- Data: 2026-12-17
-- Contenuto: il banner statistiche della home mostra 19 famiglie (17 casi in
-- Italia + 2 ragazzi italiani all'estero), allineato alla mappa del 16-12-2026.
--   - testi_ui.casi_italia = '19' (tutte le lingue: override del numero in home)
--   - testi_ui.stat_cases_italy (it) = '19 famiglie in Italia e all''estero'
--   - config.casi_italia = '19' (coerenza con il valore mostrato dal sito)
-- Idempotente: UPDATE su chiavi esistenti, INSERT OR IGNORE come fallback.

UPDATE testi_ui SET valore = '19', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'casi_italia';

INSERT OR IGNORE INTO testi_ui (chiave, lang, valore) VALUES ('stat_cases_italy', 'it', '19 famiglie in Italia e all''estero');
UPDATE testi_ui SET valore = '19 famiglie in Italia e all''estero', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'stat_cases_italy' AND lang = 'it';

UPDATE config SET valore = '19', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'casi_italia';
