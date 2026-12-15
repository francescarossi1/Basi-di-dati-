-- livello 0
SHOW TABLES;

-- tabella senza chiavi esterne: registro_chiamate
-- tabelle indipendenti rapporto_scena_crimine e verifica

-- livello 1 
SELECT * 
FROM rapporto_scena_crimine 
WHERE data = '2026-01-15' 
  AND tipo = 'Omicidio' 
  AND citta = 'SQLate';

-- omicidio del 15/01/2026: id 123--> Ernesto Borromeo

-- livello 2 
-- primo testimone (chiamata al 112 tra le 23:14:00 e le 23:14:59 del 15/01/2026)
SELECT p.id, p.nome, p.telefono, r.ora
FROM persona p
JOIN registro_chiamate r ON p.telefono = r.numero_chiamante
WHERE r.data = '2026-01-15'
  AND r.numero_chiamato = '112'
  AND r.ora BETWEEN '23:14:00' AND '23:14:59';

-- secondo testimone (civico più basso in Via Manzoni)
SELECT id, nome, via, civico
FROM persona
WHERE via = 'Via Manzoni'
  AND civico = (SELECT MIN(civico) FROM persona WHERE via = 'Via Manzoni');

-- interrogatori dei i testimoni con ID 11113 e 11118
SELECT p.id, p.nome, i.trascrizione
FROM persona p
JOIN interrogatorio i ON p.id = i.id_persona
WHERE p.id IN (11113, 11118);

-- livello 3 
--  uomo, targa SQ%7, socio Oro del circolo, presente il 09/01/2026
SELECT p.id, p.nome
FROM persona p
JOIN patente pat ON p.id_patente = pat.id
JOIN circolo_socio cs ON p.id = cs.id_persona
JOIN circolo_presenza cp ON cs.id = cp.id_socio
WHERE pat.sesso = 'M'
  AND pat.targa LIKE 'SQ%7'
  AND cs.livello = 'Oro'
  AND cp.data = '2026-01-09';

-- assassino Ettore Vismara con ID 11121
SELECT IF(SHA2(LOWER('Ettore Vismara'), 256) = hash_soluzione,
          'CASO RISOLTO', 'Pista sbagliata') AS esito
FROM verifica 
WHERE livello = 1;

-- livello 4 
-- interrogatorio dell'assassino Ettore Vismara con ID 11121
SELECT trascrizione 
FROM interrogatorio 
WHERE id_persona = 11121;

-- mandante 
-- donna, alta tra 165 e 170 con capelli rossi, guida Fiat 500 ed è andata 3 volte al concerto d'Inverno del Conservatorio nel mese di dicembre 2025
SELECT p.id, p.nome, COUNT(*) AS numero_concerti
FROM persona p
JOIN patente pat ON p.id_patente = pat.id
JOIN evento_checkin ec ON p.id = ec.id_persona
WHERE pat.sesso = 'F'
  AND pat.altezza_cm BETWEEN 165 AND 170
  AND pat.colore_capelli = 'Rossi'
  AND pat.marca_auto = 'Fiat'
  AND pat.modello_auto = '500e'
  AND ec.nome_evento = 'Concerto d''Inverno del Conservatorio'
  AND ec.data BETWEEN '2025-12-01' AND '2025-12-31'
GROUP BY p.id, p.nome
HAVING COUNT(*) = 3;

-- mandante Ludovica Sforzini con ID 11139
SELECT IF(SHA2(LOWER('Ludovica Sforzini'), 256) = hash_soluzione,
          'CASO RISOLTO', 'Pista sbagliata') AS esito
FROM verifica 
WHERE livello = 2;


-- 1. Servono tutte le tabelle, ma dentro ci sono tanti dati che non c'entrano nulla (il "rumore") 
-- e che vanno scartati con le clausole come where

-- 2. Se non ci sono i filtri giusti si rischia di sbagliare sospettato.

-- 3. SHA-256 serve a nascondere il nome del colpevole 