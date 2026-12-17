-- ─── MIGRAZIONE 0019: pubblicazione «Risonanza magnetica» (dicembre 2026) ────
-- Data: 2026-12-17
-- Contenuto:
--   1. Nuova pubblicazione (Media & Pubblicazioni): «Riconoscere la sindrome ReNU
--      attraverso la risonanza magnetica cerebrale», commento della dott.ssa
--      Claudia Gravaghi (Comitato Scientifico) a due studi (testo fornito dall'associazione)
--   2. Pagina Ricerca: 2 nuovi studi (metadati verificati su PubMed il 2026-12-17)
--      - PMID 43077768 (Eur J Paediatr Neurol, 2026 Nov 19;66:6-14)
--      - PMID 42990561 (medRxiv, preprint, 2026 Aug 21)
-- Idempotente: ogni INSERT è protetto da WHERE NOT EXISTS; nessun DROP/DELETE;
-- nessuna modifica a tabelle con dati personali.

-- ─── 1. PUBBLICAZIONE ─────────────────────────────────────────────────────────

INSERT INTO brochure (file_name, thumb_id, img_url, category, titolo_it, titolo_en, titolo_fr, titolo_es, titolo_de, desc_it, desc_en, desc_fr, desc_es, desc_de, ordine, attiva)
SELECT
  '/static/pubblicazione-risonanza-magnetica-dicembre-2026.pdf',
  NULL,
  '/images/thumb_pub_risonanza_magnetica.jpg',
  'pubblicazione',
  'Riconoscere la sindrome ReNU attraverso la risonanza magnetica cerebrale',
  'Recognising ReNU syndrome through brain magnetic resonance imaging',
  'Reconnaître le syndrome ReNU grâce à l''IRM cérébrale',
  'Reconocer el síndrome ReNU mediante resonancia magnética cerebral',
  'Erkennung des ReNU-Syndroms mittels zerebraler Magnetresonanztomographie',
  'Due nuove pubblicazioni scientifiche commentate dalla dott.ssa Claudia Gravaghi (Comitato Scientifico). Uno studio, pubblicato il 19 novembre sull''European Journal of Paediatric Neurology, ha analizzato 65 risonanze magnetiche cerebrali di 46 persone con sindrome ReNU, descrivendo caratteristiche ricorrenti come la riduzione del volume della sostanza bianca, la dilatazione dei ventricoli e alterazioni del corpo calloso e del cervelletto. Una seconda ricerca, condotta da Harvard, Broad Institute del MIT e Boston Children''s Hospital e ancora in fase di preprint, ha usato una tecnologia di lettura delle sequenze di RNA per identificare alterazioni nel sangue di una persona con sindrome ReNU.',
  'Two new scientific publications commented on by Dr. Claudia Gravaghi (Scientific Committee). One study, published on 19 November in the European Journal of Paediatric Neurology, analysed 65 brain MRIs from 46 people with ReNU syndrome and described recurring features such as reduced white matter volume, dilated ventricles and abnormalities of the corpus callosum and cerebellum. A second study, carried out by Harvard, the MIT Broad Institute and Boston Children''s Hospital and still a preprint, used long-read RNA sequencing to identify alterations in the blood of a person with ReNU syndrome.',
  'Deux nouvelles publications scientifiques commentées par la Dr Claudia Gravaghi (Comité scientifique). Une première étude, publiée le 19 novembre dans l''European Journal of Paediatric Neurology, a analysé 65 IRM cérébrales de 46 personnes atteintes du syndrome ReNU, décrivant des caractéristiques récurrentes telles qu''une réduction du volume de la substance blanche, une dilatation des ventricules et des anomalies du corps calleux et du cervelet. Une seconde recherche, menée par Harvard, le Broad Institute du MIT et Boston Children''s Hospital et encore en préprint, a utilisé une technologie de lecture des séquences d''ARN pour identifier des altérations dans le sang d''une personne atteinte du syndrome ReNU.',
  'Dos nuevas publicaciones científicas comentadas por la Dra. Claudia Gravaghi (Comité Científico). Un primer estudio, publicado el 19 de noviembre en el European Journal of Paediatric Neurology, analizó 65 resonancias magnéticas cerebrales de 46 personas con síndrome ReNU, describiendo características recurrentes como la reducción del volumen de la sustancia blanca, la dilatación de los ventrículos y alteraciones del cuerpo calloso y del cerebelo. Una segunda investigación, realizada por Harvard, el Broad Institute del MIT y Boston Children''s Hospital y aún en fase de preprint, utilizó una tecnología de lectura de secuencias de ARN para identificar alteraciones en la sangre de una persona con síndrome ReNU.',
  'Zwei neue wissenschaftliche Publikationen, kommentiert von Dr. Claudia Gravaghi (Wissenschaftlicher Beirat). Eine erste Studie, veröffentlicht am 19. November im European Journal of Paediatric Neurology, analysierte 65 zerebrale MRT-Untersuchungen von 46 Menschen mit ReNU-Syndrom und beschrieb wiederkehrende Merkmale wie eine Volumenminderung der weißen Substanz, erweiterte Ventrikel sowie Auffälligkeiten des Corpus callosum und des Kleinhirns. Eine zweite Untersuchung, durchgeführt von Harvard, dem Broad Institute des MIT und dem Boston Children''s Hospital und noch im Preprint-Stadium, nutzte eine Technologie zur Analyse langer RNA-Sequenzen, um Veränderungen im Blut einer Person mit ReNU-Syndrom zu identifizieren.',
  (SELECT COALESCE(MAX(ordine),0)+10 FROM brochure WHERE category='pubblicazione'),
  1
WHERE NOT EXISTS (SELECT 1 FROM brochure WHERE file_name = '/static/pubblicazione-risonanza-magnetica-dicembre-2026.pdf');

-- ─── 2. PAGINA RICERCA (metadati verificati su PubMed, 2026-12-17) ────────────

INSERT INTO pubblicazioni (autori, anno, titolo, rivista, pmid, doi, sintesi_it, sintesi_en, badge, ordine)
SELECT 'Baer S, Chammas A, Leitão E, et al.', 2026, 'Recognizing ReNU syndrome on MRI: a periventricular leukomalacia sequelae mimic', 'European Journal of Paediatric Neurology. 2026 Nov 19; 66: 6-14.', '43077768', 'https://pubmed.ncbi.nlm.nih.gov/43077768/',
  'Studio su 65 risonanze magnetiche cerebrali di 46 persone con sindrome ReNU: riduzione del volume della sostanza bianca, dilatazione dei ventricoli, alterazioni del corpo calloso e del cervelletto. In alcuni pazienti sono state osservate modificazioni della sostanza bianca durante la crescita. Queste caratteristiche possono essere confuse con gli esiti di un danno cerebrale avvenuto intorno alla nascita, soprattutto nei bambini prematuri: riconoscerle può aiutare i medici a sospettare prima la sindrome.',
  'Study of 65 brain MRIs from 46 people with ReNU syndrome: reduced white matter volume, dilated ventricles, abnormalities of the corpus callosum and cerebellum. In some patients, white matter changes were observed over time as children grew. These features can be confused with the consequences of brain injury around birth, especially in preterm infants: recognising them may help doctors suspect the syndrome earlier.',
  'NUOVO 2026', (SELECT COALESCE(MAX(ordine),0)+10 FROM pubblicazioni)
WHERE NOT EXISTS (SELECT 1 FROM pubblicazioni WHERE pmid = '43077768');

INSERT INTO pubblicazioni (autori, anno, titolo, rivista, pmid, doi, sintesi_it, sintesi_en, badge, ordine)
SELECT 'Ma J, Weisburd B, DiTroia S, et al.', 2026, 'Long-read RNA sequencing improves isoform and splicing outlier detection in whole blood from rare disease trios', 'medRxiv (preprint). 2026 Aug 21.', '42990561', 'https://pubmed.ncbi.nlm.nih.gov/42990561/',
  'PREPRINT, non ancora sottoposto a revisione scientifica. Ricerca condotta da Harvard, Broad Institute del MIT e Boston Children''s Hospital: leggendo sequenze di RNA molto più lunghe rispetto alle tecniche tradizionali, i ricercatori hanno analizzato il sangue di una persona con sindrome ReNU e identificato alterazioni nel modo in cui le cellule elaborano le informazioni genetiche. La tecnologia potrebbe in futuro diventare uno strumento prezioso per valutare eventuali trattamenti.',
  'PREPRINT, not yet peer reviewed. Research by Harvard, the MIT Broad Institute and Boston Children''s Hospital: by reading RNA sequences much longer than traditional techniques, researchers analysed the blood of a person with ReNU syndrome and identified alterations in how cells process genetic information. This technology could in future become a valuable tool for assessing potential treatments.',
  'Preprint', (SELECT COALESCE(MAX(ordine),0)+10 FROM pubblicazioni)
WHERE NOT EXISTS (SELECT 1 FROM pubblicazioni WHERE pmid = '42990561');
