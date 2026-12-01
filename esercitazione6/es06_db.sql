DROP DATABASE IF EXISTS scuola_musica;
CREATE DATABASE scuola_musica;
USE scuola_musica;

-- Schema

CREATE TABLE insegnante (
  id      INT          PRIMARY KEY,
  nome    VARCHAR(30),
  cognome VARCHAR(30),
  email   VARCHAR(100)
);

CREATE TABLE strumento (
  id      INT         PRIMARY KEY,
  nome    VARCHAR(30),
  famiglia VARCHAR(30)
);

-- Competenze: uno strumento che l'insegnante sa insegnare (0..n per insegnante).
CREATE TABLE insegnante_strumento (
  id_insegnante INT,
  id_strumento  INT,
  PRIMARY KEY (id_insegnante, id_strumento),
  FOREIGN KEY (id_insegnante) REFERENCES insegnante(id),
  FOREIGN KEY (id_strumento)  REFERENCES strumento(id)
);

CREATE TABLE allievo (
  id           INT         PRIMARY KEY,
  nome         VARCHAR(30),
  cognome      VARCHAR(30),
  data_nascita DATE
);

CREATE TABLE lezione (
  id            INT      PRIMARY KEY,
  id_insegnante INT      NOT NULL,
  id_allievo    INT      NOT NULL,
  id_strumento  INT      NOT NULL,
  data_ora      DATETIME NOT NULL,
  durata_min    INT      NOT NULL CHECK (durata_min IN (30, 45, 60, 90)),
  pagata        BOOLEAN  NOT NULL DEFAULT FALSE,
  FOREIGN KEY (id_insegnante) REFERENCES insegnante(id),
  FOREIGN KEY (id_allievo)    REFERENCES allievo(id),
  FOREIGN KEY (id_strumento)  REFERENCES strumento(id)
);

-- Dati

INSERT INTO insegnante VALUES
 (1,'Mario','Rossi','mario.rossi@scuolamusica.it'),
 (2,'Laura','Bianchi','laura.bianchi@scuolamusica.it'),
 (3,'Giovanni','Verdi','giovanni.verdi@scuolamusica.it'),
 (4,'Marco','Neri','marco.neri@scuolamusica.it'),
 (5,'Silvia','Grasso','silvia.grasso@scuolamusica.it'),
 (6,'Sara','Giri','sara.giri@gmail.com'),
 (7,'Eli','Rossi','eli.rossi@scuolamusica.it');

INSERT INTO strumento VALUES
 (1,'Pianoforte','Tastiere'),(2,'Chitarra','Corde'),(3,'Violino','Corde'),
 (4,'Batteria','Percussioni'),(5,'Canto','Voce'),(6,'Arpa','Corde');

INSERT INTO insegnante_strumento VALUES
 (1,1),(1,2),(2,3),(2,5),(3,1),(4,2),(4,4),(5,5);

INSERT INTO allievo VALUES
 (1,'Marco','Rossi','2010-05-10'),(2,'Laura','Bianchi','1985-11-23'),
 (3,'Giovanni','Verdi','2012-07-15'),(4,'Silvia','Grasso','2000-02-18'),
 (5,'Marco','Neri','1982-09-01'),(6,'Pietro','Sala','2015-03-03');

INSERT INTO lezione VALUES
 (1, 1,1,1,'2026-03-02 15:00:00',60,TRUE),
 (2, 2,2,3,'2026-03-03 17:00:00',45,TRUE),
 (3, 3,3,1,'2026-03-03 16:00:00',60,FALSE),
 (4, 4,4,4,'2026-04-04 18:00:00',30,TRUE),
 (5, 5,5,5,'2026-05-18 10:00:00',60,TRUE),
 (6, 1,5,1,'2026-05-18 11:00:00',60,TRUE),
 (7, 2,5,5,'2026-05-17 12:00:00',45,TRUE),
 (8, 2,5,5,'2026-05-18 12:00:00',45,TRUE),
 (9, 2,1,3,'2026-05-18 15:00:00',45,FALSE),
 (10,4,1,2,'2026-05-18 16:00:00',60,FALSE),
 (11,5,5,5,'2026-05-19 10:00:00',60,FALSE),
 (12,3,4,3,'2026-03-31 23:30:00',60,TRUE),
 (13,4,5,4,'2026-05-20 18:00:00',30,TRUE),
 (14,5,5,5,'2026-05-21 10:00:00',90,TRUE);
