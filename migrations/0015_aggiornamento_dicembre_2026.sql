-- ─── MIGRAZIONE 0015: Aggiornamento contenuti dicembre 2026 ─────────────────
-- Data: 2026-12-17
-- Contenuto:
--   1. Nuova pubblicazione (Media & Pubblicazioni): «Ampliamento del fenotipo biochimico della sindrome ReNU»
--   2. 5 nuovi materiali informativi (brochure): volantino pediatri, biglietti pacchi, flyer IT/EN/bilingue
--   3. FAQ & Diritti: aggiornamento «Pass Auto» (CUDE) + nuove voci «Trasporto pubblico agevolato» e «ADI»
--   4. Pagina Ricerca: 2 nuovi studi (metadati verificati su PubMed il 2026-12-17)
-- Idempotente: ogni INSERT è protetto da WHERE NOT EXISTS; nessun DROP/DELETE;
-- nessuna modifica a tabelle con dati personali.

-- ─── 1. PUBBLICAZIONE ─────────────────────────────────────────────────────────

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  '/static/pubblicazione-fenotipo-biochimico-dicembre-2026.pdf',
  NULL,
  '/images/thumb_pub_fenotipo_biochimico.jpg',
  'pubblicazione',
  'Ampliamento del fenotipo biochimico della sindrome ReNU: un caso clinico',
  'Expanding the biochemical phenotype of ReNU syndrome: a case report',
  'Élargissement du phénotype biochimique du syndrome ReNU : un cas clinique',
  'Ampliación del fenotipo bioquímico del síndrome ReNU: un caso clínico',
  'Erweiterung des biochemischen Phänotyps des ReNU-Syndroms: ein Fallbericht',
  'Due nuove pubblicazioni scientifiche commentate dalla dott.ssa Claudia Gravaghi (Comitato Scientifico). Un primo studio, pubblicato su Clinical Genetics, descrive in una bambina di 3 anni alterazioni nel funzionamento dei mitocondri e livelli molto bassi di plasmalogeni. Un secondo studio, ancora in fase di preprint, su campioni di 30 persone identifica una firma dell''RNA come possibile biomarcatore della sindrome.',
  'Two new scientific publications commented on by Dr. Claudia Gravaghi (Scientific Committee). A first study, published in Clinical Genetics, describes in a 3-year-old girl alterations in mitochondrial function and very low levels of plasmalogens. A second study, still a preprint, analysing samples from 30 people identifies an RNA signature as a possible biomarker of the syndrome.',
  'Deux nouvelles publications scientifiques commentées par la Dr Claudia Gravaghi (Comité scientifique). Une première étude, publiée dans Clinical Genetics, décrit chez une fillette de 3 ans des altérations du fonctionnement des mitochondries et des taux très bas de plasmalogènes. Une seconde étude, encore en préprint, portant sur des échantillons de 30 personnes, identifie une signature de l''ARN comme biomarqueur possible du syndrome.',
  'Dos nuevas publicaciones científicas comentadas por la Dra. Claudia Gravaghi (Comité Científico). Un primer estudio, publicado en Clinical Genetics, describe en una niña de 3 años alteraciones en el funcionamiento de las mitocondrias y niveles muy bajos de plasmalógenos. Un segundo estudio, aún en preprint, con muestras de 30 personas, identifica una firma del ARN como posible biomarcador del síndrome.',
  'Zwei neue wissenschaftliche Veröffentlichungen, kommentiert von Dr. Claudia Gravaghi (Wissenschaftliches Komitee). Eine erste Studie, erschienen in Clinical Genetics, beschreibt bei einem 3-jährigen Mädchen Veränderungen der Mitochondrienfunktion und sehr niedrige Plasmalogen-Spiegel. Eine zweite Studie, noch als Preprint, mit Proben von 30 Personen, identifiziert eine RNA-Signatur als möglichen Biomarker des Syndroms.',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='pubblicazione'),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = '/static/pubblicazione-fenotipo-biochimico-dicembre-2026.pdf');

-- ─── 2. MATERIALE INFORMATIVO ─────────────────────────────────────────────────

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  'volantino-renu-pediatri.pdf',
  'Pd7kQ2mV',
  NULL,
  'brochure',
  'Volantino ReNU per pediatri',
  'ReNU flyer for paediatricians',
  'Dépliant ReNU pour les pédiatres',
  'Folleto ReNU para pediatras',
  'ReNU-Flyer für Kinderärzte',
  'Scheda clinica breve per pediatri e medici: sviluppo e motricità, condizioni associate, profilo cognitivo-comportamentale e caratteristiche del viso nella sindrome ReNU.',
  'Short clinical summary for paediatricians and doctors: development and motor skills, associated conditions, cognitive-behavioural profile and facial features in ReNU syndrome.',
  'Fiche clinique succincte pour pédiatres et médecins : développement et motricité, affections associées, profil cognitivo-comportemental et traits du visage dans le syndrome ReNU.',
  'Ficha clínica breve para pediatras y médicos: desarrollo y motricidad, condiciones asociadas, perfil cognitivo-conductual y rasgos faciales en el síndrome ReNU.',
  'Kurzes klinisches Merkblatt für Kinderärzte und Ärzte: Entwicklung und Motorik, Begleiterkrankungen, kognitiv-verhaltensbezogenes Profil und Gesichtszüge beim ReNU-Syndrom.',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='brochure' OR category IS NULL),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = 'volantino-renu-pediatri.pdf');

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  'biglietti-pacchi-renu.pdf',
  'Bg4nXr9T',
  NULL,
  'brochure',
  'Biglietti da inserire nei pacchi ReNU',
  'ReNU package cards',
  'Cartes à insérer dans les colis ReNU',
  'Tarjetas para insertar en los paquetes ReNU',
  'Karten für die ReNU-Pakete',
  'Stampare al 100% e ritagliare seguendo i segni agli angoli.',
  'Print at 100% and cut out following the corner marks.',
  'Imprimer à 100 % et découper en suivant les repères aux angles.',
  'Imprimir al 100 % y recortar siguiendo las marcas de las esquinas.',
  'Zu 100 % drucken und entlang der Eckmarkierungen ausschneiden.',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='brochure' OR category IS NULL),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = 'biglietti-pacchi-renu.pdf');

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  'flyer-renu-italiano.pdf',
  'FlIt8wYc',
  NULL,
  'brochure',
  'Flyer Sindrome ReNU Italia APS (italiano)',
  'ReNU Syndrome Italy flyer (Italian)',
  'Flyer Sindrome ReNU Italia APS (italien)',
  'Flyer Sindrome ReNU Italia APS (italiano)',
  'Flyer Sindrome ReNU Italia APS (Italienisch)',
  'Flyer dell''associazione: mission, vision e progetti di Sindrome ReNU Italia APS (versione italiana).',
  'Association flyer: mission, vision and projects of Sindrome ReNU Italia APS (Italian version).',
  'Flyer de l''association : mission, vision et projets de Sindrome ReNU Italia APS (version italienne).',
  'Flyer de la asociación: misión, visión y proyectos de Sindrome ReNU Italia APS (versión italiana).',
  'Flyer des Vereins: Mission, Vision und Projekte von Sindrome ReNU Italia APS (italienische Version).',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='brochure' OR category IS NULL),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = 'flyer-renu-italiano.pdf');

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  'flyer-renu-english.pdf',
  'FlEn3zHs',
  NULL,
  'brochure',
  'Flyer Sindrome ReNU Italia APS (inglese)',
  'ReNU Syndrome Italy flyer (English)',
  'Flyer Sindrome ReNU Italia APS (anglais)',
  'Flyer Sindrome ReNU Italia APS (inglés)',
  'Flyer Sindrome ReNU Italia APS (Englisch)',
  'Flyer dell''associazione: mission, vision e progetti di Sindrome ReNU Italia APS (versione inglese).',
  'Association flyer: mission, vision and projects of Sindrome ReNU Italia APS (English version).',
  'Flyer de l''association : mission, vision et projets de Sindrome ReNU Italia APS (version anglaise).',
  'Flyer de la asociación: misión, visión y proyectos de Sindrome ReNU Italia APS (versión en inglés).',
  'Flyer des Vereins: Mission, Vision und Projekte von Sindrome ReNU Italia APS (englische Version).',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='brochure' OR category IS NULL),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = 'flyer-renu-english.pdf');

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  'flyer-renu-bilingue.pdf',
  'FlBi6qLd',
  NULL,
  'brochure',
  'Flyer Sindrome ReNU Italia APS (bilingue)',
  'ReNU Syndrome Italy flyer (bilingual)',
  'Flyer Sindrome ReNU Italia APS (bilingue)',
  'Flyer Sindrome ReNU Italia APS (bilingüe)',
  'Flyer Sindrome ReNU Italia APS (zweisprachig)',
  'Flyer dell''associazione: mission, vision e progetti di Sindrome ReNU Italia APS (versione bilingue italiano-inglese).',
  'Association flyer: mission, vision and projects of Sindrome ReNU Italia APS (bilingual Italian-English version).',
  'Flyer de l''association : mission, vision et projets de Sindrome ReNU Italia APS (version bilingue italien-anglais).',
  'Flyer de la asociación: misión, visión y proyectos de Sindrome ReNU Italia APS (versión bilingüe italiano-inglés).',
  'Flyer des Vereins: Mission, Vision und Projekte von Sindrome ReNU Italia APS (zweisprachige Version Italienisch-Englisch).',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='brochure' OR category IS NULL),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = 'flyer-renu-bilingue.pdf');

-- ─── 3. FAQ & DIRITTI ─────────────────────────────────────────────────────────

-- a) Pass Auto: UPDATE della voce esistente (non duplicare)
UPDATE faq SET
  domanda_it = 'Come richiedere il Pass Auto (Contrassegno Disabile – CUDE)?',
  domanda_en = 'How to get the Disabled Car Badge (CUDE)?',
  risposta_it = 'Il pass auto disabili è il <strong>CUDE (Contrassegno Unico Disabili Europeo)</strong>: il contrassegno azzurro da esporre sul parabrezza per utilizzare i posti auto riservati alle persone con disabilità. È intestato alla persona che ne ha diritto e si può usare anche quando viaggia come passeggera (www.comune.milano.it).<br><br><strong>Dove fare domanda.</strong> Rivolgetevi all''ufficio che si occupa dei permessi per la mobilità del Comune di residenza. Sul sito del Comune, cercate «Pass disabili» o «Contrassegno disabili». Per un figlio minorenne, la richiesta può essere presentata da un genitore (aci.it).<br><br><strong>Cosa preparare per il primo rilascio:</strong><br>• documento d''identità e fototessera recente a colori della persona a cui sarà intestato il pass;<br>• verbale di invalidità civile o Legge 104 che attesti il requisito per il contrassegno (art. 381 del D.P.R. 495/1992), oppure la certificazione specifica della Medicina legale. Se avete già un verbale, verificate che riporti il requisito per il pass;<br>• documento d''identità del genitore o di chi presenta la domanda per un''altra persona. Se applicabile, allegate la delega o l''atto di nomina del rappresentante legale (servizicrm.comune.milano.it).<br><br><strong>A Milano</strong> la domanda si presenta online con SPID o CIE. Se allegate il verbale, caricate tutte le pagine della versione omissis in un unico PDF. Per registrare la targa dell''auto usata abitualmente per il trasporto, tenete a disposizione il libretto di circolazione.',
  risposta_en = 'The disabled car pass is the <strong>CUDE (Contrassegno Unico Disabili Europeo – European Unified Disability Badge)</strong>: the light-blue badge displayed on the windscreen to use parking spaces reserved for people with disabilities. It is issued to the person entitled to it and can also be used when they travel as a passenger (www.comune.milano.it).<br><br><strong>Where to apply.</strong> Contact the office that handles mobility permits in your municipality of residence. On the municipality''s website, search for "Pass disabili" or "Contrassegno disabili". For a minor child, the application can be submitted by a parent (aci.it).<br><br><strong>What to prepare for the first issue:</strong><br>• identity document and a recent colour passport photo of the person the pass will be issued to;<br>• civil disability certificate or Law 104 certificate stating the requirement for the badge (art. 381 of D.P.R. 495/1992), or the specific certification from the Medico-Legal service. If you already have a certificate, check that it states the requirement for the pass;<br>• identity document of the parent or of the person applying on behalf of someone else. If applicable, attach the proxy or the appointment deed of the legal representative (servizicrm.comune.milano.it).<br><br><strong>In Milan</strong> the application is submitted online with SPID or CIE. If you attach the certificate, upload all pages of the "omissis" version in a single PDF. To register the licence plate of the car usually used for transport, keep the vehicle registration document at hand.'
WHERE categoria = 'diritti' AND domanda_it LIKE '%Pass Auto%';

-- fallback: inserisce la voce solo se non esiste nessun Pass Auto

INSERT INTO faq (categoria, domanda_it, domanda_en, risposta_it, risposta_en, ordine, attiva)
SELECT 'diritti', 'Come richiedere il Pass Auto (Contrassegno Disabile – CUDE)?', 'How to get the Disabled Car Badge (CUDE)?',
  'Il pass auto disabili è il <strong>CUDE (Contrassegno Unico Disabili Europeo)</strong>: il contrassegno azzurro da esporre sul parabrezza per utilizzare i posti auto riservati alle persone con disabilità. È intestato alla persona che ne ha diritto e si può usare anche quando viaggia come passeggera (www.comune.milano.it).<br><br><strong>Dove fare domanda.</strong> Rivolgetevi all''ufficio che si occupa dei permessi per la mobilità del Comune di residenza. Sul sito del Comune, cercate «Pass disabili» o «Contrassegno disabili». Per un figlio minorenne, la richiesta può essere presentata da un genitore (aci.it).<br><br><strong>Cosa preparare per il primo rilascio:</strong><br>• documento d''identità e fototessera recente a colori della persona a cui sarà intestato il pass;<br>• verbale di invalidità civile o Legge 104 che attesti il requisito per il contrassegno (art. 381 del D.P.R. 495/1992), oppure la certificazione specifica della Medicina legale. Se avete già un verbale, verificate che riporti il requisito per il pass;<br>• documento d''identità del genitore o di chi presenta la domanda per un''altra persona. Se applicabile, allegate la delega o l''atto di nomina del rappresentante legale (servizicrm.comune.milano.it).<br><br><strong>A Milano</strong> la domanda si presenta online con SPID o CIE. Se allegate il verbale, caricate tutte le pagine della versione omissis in un unico PDF. Per registrare la targa dell''auto usata abitualmente per il trasporto, tenete a disposizione il libretto di circolazione.',
  'The disabled car pass is the <strong>CUDE (Contrassegno Unico Disabili Europeo – European Unified Disability Badge)</strong>: the light-blue badge displayed on the windscreen to use parking spaces reserved for people with disabilities. It is issued to the person entitled to it and can also be used when they travel as a passenger (www.comune.milano.it).<br><br><strong>Where to apply.</strong> Contact the office that handles mobility permits in your municipality of residence. On the municipality''s website, search for "Pass disabili" or "Contrassegno disabili". For a minor child, the application can be submitted by a parent (aci.it).<br><br><strong>What to prepare for the first issue:</strong><br>• identity document and a recent colour passport photo of the person the pass will be issued to;<br>• civil disability certificate or Law 104 certificate stating the requirement for the badge (art. 381 of D.P.R. 495/1992), or the specific certification from the Medico-Legal service. If you already have a certificate, check that it states the requirement for the pass;<br>• identity document of the parent or of the person applying on behalf of someone else. If applicable, attach the proxy or the appointment deed of the legal representative (servizicrm.comune.milano.it).<br><br><strong>In Milan</strong> the application is submitted online with SPID or CIE. If you attach the certificate, upload all pages of the "omissis" version in a single PDF. To register the licence plate of the car usually used for transport, keep the vehicle registration document at hand.',
  80, 1
WHERE NOT EXISTS (SELECT 1 FROM faq WHERE domanda_it LIKE '%Pass Auto%');


-- b) Trasporto pubblico agevolato

INSERT INTO faq (categoria, domanda_it, domanda_en, risposta_it, risposta_en, ordine, attiva)
SELECT 'diritti', 'Trasporto pubblico agevolato a Milano e in Lombardia', 'Reduced-fare public transport in Milan and Lombardy',
  '<strong>Io viaggio ovunque in Lombardia Agevolata (IVOLA)</strong> è l''abbonamento annuale regionale che ha sostituito la Carta Regionale dei Trasporti. È valido su autobus, tram e metropolitana a Milano e sui mezzi pubblici della Lombardia, compresi i treni regionali e suburbani in seconda classe.<br><br>Per i <strong>minori con invalidità riconosciuta, residenti in Lombardia</strong>, l''abbonamento costa <strong>10 € all''anno</strong>. Quando viaggiano con la tessera, un accompagnatore viaggia gratuitamente.<br><br><strong>Come fare domanda.</strong> Un genitore può presentare la prima richiesta sul portale di Regione Lombardia (regione.lombardia.it). Tenete a portata di mano il verbale di invalidità e i documenti d''identità del minore e del genitore che presenta la domanda.<br><br><strong>In altre regioni – come informarsi.</strong> Cercate «agevolazioni trasporto pubblico disabilità» sul sito della vostra Regione di residenza o dell''azienda di trasporto locale. Prima di fare domanda, verificate quale verbale serve, se è richiesto l''ISEE, dove presentare la richiesta e su quali mezzi vale l''agevolazione. Per i minori, controllate anche se chi li accompagna può viaggiare gratuitamente.<br><br><strong>Due esempi:</strong><br>• Piemonte – La tessera BIP di libera circolazione prevede il viaggio gratuito anche per chi accompagna un minore con invalidità riconosciuta.<br>• Emilia-Romagna – «Mi Muovo Insieme» è un abbonamento annuale a tariffa agevolata. La domanda si presenta all''azienda di trasporto locale.',
  '<strong>Io viaggio ovunque in Lombardia Agevolata (IVOLA – "I travel anywhere in Lombardy, reduced fare")</strong> is the annual regional pass that replaced the Regional Transport Card. It is valid on buses, trams and the metro in Milan and on public transport across Lombardy, including regional and suburban trains in second class.<br><br>For <strong>minors with a recognised disability who live in Lombardy</strong>, the pass costs <strong>€10 per year</strong>. When they travel with the card, one companion travels for free.<br><br><strong>How to apply.</strong> A parent can submit the first request on the Regione Lombardia portal (regione.lombardia.it). Keep at hand the disability certificate and the identity documents of the minor and of the parent submitting the application.<br><br><strong>In other regions – how to find out.</strong> Search for "agevolazioni trasporto pubblico disabilità" (reduced-fare public transport for disability) on the website of your Region of residence or of the local transport company. Before applying, check which certificate is needed, whether an ISEE is required, where to submit the request and on which services the concession applies. For minors, also check whether the person accompanying them can travel for free.<br><br><strong>Two examples:</strong><br>• Piedmont – The BIP free-circulation card provides free travel also for the person accompanying a minor with a recognised disability.<br>• Emilia-Romagna – "Mi Muovo Insieme" is an annual reduced-fare pass. The application is submitted to the local transport company.',
  95, 1
WHERE NOT EXISTS (SELECT 1 FROM faq WHERE domanda_it LIKE 'Trasporto pubblico agevolato%');


-- c) Assistenza Domiciliare Integrata

INSERT INTO faq (categoria, domanda_it, domanda_en, risposta_it, risposta_en, ordine, attiva)
SELECT 'diritti', 'Assistenza Domiciliare Integrata (ADI) – Come richiederla', 'Integrated Home Care (ADI) – How to request it',
  'L''<strong>Assistenza Domiciliare Integrata (ADI)</strong> è un servizio del Servizio sanitario nazionale previsto in tutta Italia. Permette di ricevere a casa cure mediche, infermieristiche o riabilitative, in base ai bisogni della persona.<br><br>Se tuo figlio ha bisogno di cure a domicilio, parlane con il <strong>pediatra di libera scelta o con il medico di base</strong>, che può valutare se proporre l''attivazione del servizio.<br><br>Per sapere dove presentare la richiesta e quali documenti servono, contatta il <strong>Distretto sanitario di competenza</strong> e chiedi dell''<strong>ufficio Cure domiciliari (ADI)</strong> o del <strong>Punto Unico di Accesso (PUA)</strong>, dove presente. Il servizio territoriale valuta i bisogni di tuo figlio e, se l''ADI viene attivata, definisce un <strong>piano di assistenza personalizzato</strong>.',
  '<strong>Integrated Home Care (ADI – Assistenza Domiciliare Integrata)</strong> is a National Health Service provided throughout Italy. It allows people to receive medical, nursing or rehabilitation care at home, according to their needs.<br><br>If your child needs care at home, talk to the <strong>family paediatrician or general practitioner</strong>, who can assess whether to propose activating the service.<br><br>To find out where to submit the request and which documents are needed, contact the <strong>local Health District</strong> and ask for the <strong>Home Care (ADI) office</strong> or the <strong>Single Access Point (PUA – Punto Unico di Accesso)</strong>, where available. The local service assesses your child''s needs and, if ADI is activated, defines a <strong>personalised care plan</strong>.',
  96, 1
WHERE NOT EXISTS (SELECT 1 FROM faq WHERE domanda_it LIKE 'Assistenza Domiciliare Integrata%');


-- ─── 4. PAGINA RICERCA (metadati verificati su PubMed, 2026-12-17) ────────────

INSERT INTO pubblicazioni (autori, anno, titolo, rivista, pmid, doi, sintesi_it, sintesi_en, badge, ordine)
SELECT 'De Biase I, Johnson M, Mao Q, et al.', 2026, 'Expanding the Biochemical Phenotype of ReNU Syndrome: A Case Report', 'Clinical Genetics. 2026 Oct 28.', '42950431', 'https://pubmed.ncbi.nlm.nih.gov/42950431/',
  'Caso di una bambina di 3 anni con sindrome ReNU: alterazioni nel funzionamento dei mitocondri e livelli molto bassi di plasmalogeni. Si tratta di un solo caso: servono ulteriori ricerche per capire se le alterazioni siano presenti in altri bambini.',
  'Case of a 3-year-old girl with ReNU syndrome: alterations in mitochondrial function and very low levels of plasmalogens. This is a single case: further research is needed to understand whether these alterations are present in other children.',
  'NUOVO 2026', (SELECT COALESCE(MAX(ordine),0)+10 FROM pubblicazioni)
WHERE NOT EXISTS (SELECT 1 FROM pubblicazioni WHERE pmid = '42950431');

INSERT INTO pubblicazioni (autori, anno, titolo, rivista, pmid, doi, sintesi_it, sintesi_en, badge, ordine)
SELECT 'Dawes R, Blakes A, Markati T, Griffiths M, et al.', 2026, 'A cross-tissue splicing signature as a quantitative biomarker for ReNU syndrome', 'medRxiv (preprint). 2026 Sep 29.', '42856368', 'https://doi.org/10.64898/2026.09.26.26364077',
  'PREPRINT, non ancora sottoposto a revisione scientifica. Analisi di campioni di 30 persone con sindrome ReNU: identificata una firma biologica (alterazioni dell''RNA) che potrebbe in futuro permettere di misurare l''effetto di terapie sperimentali.',
  'PREPRINT, not yet peer reviewed. Analysis of samples from 30 people with ReNU syndrome: a biological signature (RNA alterations) was identified that may in the future allow the effect of experimental therapies to be measured.',
  'Preprint', (SELECT COALESCE(MAX(ordine),0)+10 FROM pubblicazioni)
WHERE NOT EXISTS (SELECT 1 FROM pubblicazioni WHERE pmid = '42856368');

-- ─── 5. CONFIG: casi in Italia (mappa 16-12-2026) ─────────────────────────────
-- Il valore in tabella config ha la precedenza sul fallback nel codice (t.casi_italia||'17').
-- 17 casi in Italia + 2 ragazzi italiani all'estero = 19 totali. Si tocca solo questa chiave.
INSERT OR IGNORE INTO config (chiave, valore, descrizione)
VALUES ('casi_italia', '17', 'Numero di casi/famiglie ReNU in Italia (aggiornabile da admin)');
UPDATE config SET valore = '17', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'casi_italia';

-- ─── 6. TESTI_UI: override casi_italia (ha precedenza su config nel rendering) ─
-- Le righe testi_ui (5 lingue) sovrascrivono i valori hardcoded del codice:
-- senza questo UPDATE la home avrebbe continuato a mostrare 18 casi.
UPDATE testi_ui SET valore = '17', updated_at = CURRENT_TIMESTAMP WHERE chiave = 'casi_italia';
