-- ─── MIGRAZIONE 0017: dicitura «19 casi in totale, di cui 17 in Italia» ─────
-- Data: 2026-12-17
-- Contenuto: 19 è il numero di CASI totali (17 in Italia + 2 ragazzi italiani
-- all'estero), non di famiglie. Aggiorna l'override italiano del banner home
-- e il valore in config (letto dal banner nelle lingue non italiane:
-- t = { ...dizionario, ...config, ...override_it }).
-- Idempotente: UPDATE su chiavi esistenti + INSERT OR IGNORE come fallback.

INSERT OR IGNORE INTO testi_ui (chiave, lang, valore) VALUES ('stat_cases_italy', 'it', 'casi in totale, di cui 17 in Italia');
UPDATE testi_ui SET valore = 'casi in totale, di cui 17 in Italia', updated_at = CURRENT_TIMESTAMP
WHERE chiave = 'stat_cases_italy' AND lang = 'it';

UPDATE config SET valore = '19', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'casi_italia';
INSERT OR IGNORE INTO config (chiave, valore, descrizione) VALUES ('casi_italia', '19', 'Numero di casi totali ReNU (17 in Italia + 2 ragazzi italiani all''estero) — banner home');
