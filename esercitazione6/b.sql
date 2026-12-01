-- 6. Mostra nome, cognome e importo ancora da pagare di ogni allievo con lezioni non pagate, a 30 euro
-- l&#39;ora.
select a.nome, a.cognome, sum((l.durata_min)/60) * 30 as costo
from allievo a 
join lezione l on a.id =l.id_allievo 
where l.pagata=FALSE
group by a.id, a.nome, a.cognome;

-- 7. Mostra, per ogni giorno in cui ci sono state lezioni, la data e il numero di lezioni, in ordine di data.
select date(data_ora) as giorno, count(*) as lezioni
from lezione 
group by giorno 
order by giorno;

-- 8. Mostra nome e cognome degli allievi in una sola colonna in maiuscolo e, alla data del 2026-03-31, se
-- sono maggiorenni o minorenni.
select
	upper( concat(nome, " ", cognome) ), 
	if ( timestampdiff(year, data_nascita,"2026-12-31") >=18 , "Maggiorenni", "Minorenni" )
from allievo;

-- 9. Mostra data_ora, cognome dell&#39;allievo e cognome dell&#39;insegnante delle 5 lezioni più recenti.
select l.data_ora, a.cognome, i.cognome
from lezione l 
join allievo a on a.id = l.id_allievo
join insegnante i on i.id =l.id_insegnante
order by data_ora desc
limit 3;

-- 10. Mostra nome, numero di lezioni e ore totali (arrotondate a 1 decimale) dei 3 strumenti con più ore di
-- lezione pagate (con almeno 2 lezioni pagate) in ordine decrescente di ore.
SELECT s.nome, 
       COUNT(*) AS lezioni, 
       ROUND(SUM(l.durata_min) / 60, 1) AS durata
FROM strumento s
JOIN lezione l ON l.id_strumento = s.id
WHERE l.pagata = TRUE
GROUP BY s.id, s.nome
HAVING COUNT(*) >= 2
ORDER BY durata DESC;
