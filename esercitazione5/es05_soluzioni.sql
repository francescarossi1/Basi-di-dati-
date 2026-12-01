-- Soluzioni Esercitazione 5
-- Le soluzioni proposte contengono solo istruzioni
-- viste a inizio esercitazione, altre soluzioni che utilizzano altre istruzioni
-- sono comunque corrette (con il presupposto che restituiscano le stesse tuple)

USE ecommerce;

-- a. Per ogni ordine: importo totale (prezzo del prodotto x quantita' ordinata), numero di pezzi e numero di prodotti diversi. Spiega la differenza tra pezzi e prodotti diversi.
SELECT c.codice,
       SUM(p.prezzo * c.quantita) AS importo,
       SUM(c.quantita)            AS pezzi,
       COUNT(*)                   AS prodotti_diversi
FROM   composto c, prodotto p
WHERE  c.nome = p.nome
GROUP BY c.codice;

-- i prodotti diversi contano le righe (COMPOSTO ha una riga per ogni coppia ordine-prodotto).

-- b. Mostra gli ordini con importo totale superiore a 500 euro.
SELECT c.codice, SUM(p.prezzo * c.quantita) AS importo
FROM   composto c, prodotto p
WHERE  c.nome = p.nome
GROUP BY c.codice
HAVING SUM(p.prezzo * c.quantita) > 500;


-- c. Questa query ha un difetto: spiegala e correggi.
-- "Categorie con prezzo medio superiore a 100"
-- La query e' commentata per non interrompere lo script.
-- SELECT cp.categoria, AVG(p.prezzo)
-- FROM   categoria_prod cp, prodotto p
-- WHERE  cp.nome = p.nome AND AVG(p.prezzo) > 100
-- GROUP BY cp.categoria;

-- corretta
SELECT cp.categoria, AVG(p.prezzo) AS prezzo_medio
FROM   categoria_prod cp, prodotto p
WHERE  cp.nome = p.nome
GROUP BY cp.categoria
HAVING AVG(p.prezzo) > 100;

-- Difetto: un aggregato nel WHERE. Il WHERE filtra le righe prima del raggruppamento, quando la media
-- non esiste ancora: MySQL risponde "Invalid use of group function". Correzione: HAVING.

-- d. Per ogni utente, il numero di ordini, anche per chi non ne ha fatti.
SELECT u.username, COUNT(o.codice) AS ordini
FROM   utente u LEFT JOIN ordine o ON o.username_utente = u.username
GROUP BY u.username;

-- e. Per ogni prodotto, i pezzi venduti, anche per i prodotti mai venduti. Cosa compare per questi ultimi, 0 o NULL? Come ottieni 0?
SELECT p.nome, COALESCE(SUM(c.quantita), 0) AS venduti
FROM   prodotto p LEFT JOIN composto c ON c.nome = p.nome
GROUP BY p.nome;

-- COALESCE sostituisce SUM(c.quantita) con 0 se il risultato della somma è NULL.

-- f. Mostra nome e pezzi venduti del prodotto più venduto (o dei prodotti, in caso di parità).
SELECT c.nome, SUM(c.quantita) AS venduti
FROM   composto c
GROUP BY c.nome
HAVING SUM(c.quantita) >= ALL (SELECT SUM(quantita)
                               FROM   composto
                               GROUP BY nome);

-- g. Mostra il valore medio di un ordine non annullato, in una sola colonna.
SELECT AVG(t.importo) AS valore_medio_ordine
FROM  (SELECT c.codice, SUM(p.prezzo * c.quantita) AS importo
       FROM   composto c, prodotto p, ordine o
       WHERE  c.nome = p.nome AND c.codice = o.codice
         AND  o.status <> 'Annullato'
       GROUP BY c.codice) AS t;

-- h. Mostra username e spesa totale dell'utente che ha speso di più, usando WITH.
WITH spesa AS (
  SELECT o.username_utente AS utente, SUM(p.prezzo * c.quantita) AS totale
  FROM   ordine o, composto c, prodotto p
  WHERE  c.codice = o.codice AND c.nome = p.nome
  GROUP BY o.username_utente)
SELECT utente, totale
FROM   spesa
WHERE  totale = (SELECT MAX(totale) FROM spesa);

-- i. Mostra categoria, nome e prezzo dei prodotti con prezzo sopra la media della loro categoria.
SELECT cp.categoria, p.nome, p.prezzo
FROM   categoria_prod cp, prodotto p
WHERE  cp.nome = p.nome
  AND  p.prezzo > (SELECT AVG(p2.prezzo)
                   FROM   categoria_prod cp2, prodotto p2
                   WHERE  cp2.nome = p2.nome
                     AND  cp2.categoria = cp.categoria);

-- j. Mostra nome, giacenza e quantità totale ordinata dei prodotti ordinati oltre la giacenza.
SELECT p.nome, p.quantita AS giacenza, SUM(c.quantita) AS ordinati
FROM   prodotto p, composto c
WHERE  c.nome = p.nome
GROUP BY p.nome, p.quantita
HAVING SUM(c.quantita) > p.quantita;
