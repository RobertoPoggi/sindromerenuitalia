-- ─── MIGRAZIONE 0017: dicitura «19 casi in totale, di cui 17 in Italia» ─────
-- Data: 2026-12-17
-- Contenuto: 19 è il numero di CASI totali (17 in Italia + 2 ragazzi italiani
-- all'estero), non di famiglie. Aggiorna l'override italiano del banner home.
-- Idempotente: UPDATE su chiave esistente + INSERT OR IGNORE come fallback.

INSERT OR IGNORE INTO testi_ui (chiave, lang, valore) VALUES ('stat_cases_italy', 'it', 'casi in totale, di cui 17 in Italia');
UPDATE testi_ui SET valore = 'casi in totale, di cui 17 in Italia', updated_at = CURRENT_TIMESTAMP
WHERE chiave = 'stat_cases_italy' AND lang = 'it';
