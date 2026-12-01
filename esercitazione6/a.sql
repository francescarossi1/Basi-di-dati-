USE scuola_musica;

-- 1. Mostra nome, cognome ed email degli insegnanti con email del dominio @scuolamusica.it.
select nome, cognome, email
from insegnante
where email like '%@scuolamusica.it';

-- 2. Mostra nome, cognome e data di nascita degli allievi nati negli anni 2010-2019.
select nome, cognome, data_nascita
from allievo
where data_nascita between '2010-01-01' and '2019-12-31';

-- 3. Mostra id, data_ora e durata_min delle lezioni non pagate di durata tra 45 e 60 minuti, estremi
-- inclusi.
select id, data_ora,durata_min 
from lezione 
where pagata=false
and durata_min between 45 and 60;

-- 4. Mostra nome, cognome e data di nascita degli allievi con cognome che inizia per R o per S e nati dopo
-- il 2010-12-31.
select nome, cognome, data_nascita
from allievo 
where (cognome like 'R%' or  cognome like 'S%')
and data_nascita > '2010-12-31';

-- 5. Mostra nome e cognome degli allievi con almeno una lezione a marzo 2026.
select nome, cognome 
from allievo a
join lezione l 
on a.id=l.id_allievo
where l.data_ora >= '2026-03-01 00:00:00'
and l.data_ora < '2026-04-01 00:00:00';
