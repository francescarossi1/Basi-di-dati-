-- Esercitazione 5 - Database dell'e-commerce
-- Eseguire l'intero script: crea il database, le tabelle e carica i dati.

DROP DATABASE IF EXISTS ecommerce;
CREATE DATABASE ecommerce;
USE ecommerce;

-- Schema

CREATE TABLE utente (
  username VARCHAR(20)  PRIMARY KEY,
  nome     VARCHAR(30),
  cognome  VARCHAR(30),
  email    VARCHAR(100) UNIQUE
);

CREATE TABLE ordine (
  codice          INT         PRIMARY KEY,
  data_ordine     DATE,
  status          VARCHAR(30),
  username_utente VARCHAR(20),
  FOREIGN KEY (username_utente) REFERENCES utente(username)
    ON UPDATE CASCADE
);

-- In PRODOTTO, quantita e' la giacenza in magazzino.
CREATE TABLE prodotto (
  nome     VARCHAR(50)  PRIMARY KEY,
  prezzo   DECIMAL(8,2) CHECK (prezzo >= 0),
  quantita INT          CHECK (quantita >= 0)
);

-- Un prodotto puo' avere zero o piu' categorie.
CREATE TABLE categoria_prod (
  nome      VARCHAR(50),
  categoria VARCHAR(30),
  PRIMARY KEY (nome, categoria),
  FOREIGN KEY (nome) REFERENCES prodotto(nome)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- In COMPOSTO, quantita e' il numero di pezzi di quel prodotto nell'ordine.
CREATE TABLE composto (
  nome     VARCHAR(50),
  codice   INT,
  quantita INT CHECK (quantita > 0),
  PRIMARY KEY (nome, codice),
  FOREIGN KEY (nome) REFERENCES prodotto(nome)
    ON UPDATE CASCADE,
  FOREIGN KEY (codice) REFERENCES ordine(codice)
    ON DELETE CASCADE ON UPDATE CASCADE
);

-- Dati

INSERT INTO utente VALUES
('alice123','Alice','Rossi','alice.rossi@email.com'),
('bob456','Bob','Bianchi','bob.bianchi@email.com'),
('carla789','Carla','Verdi','carla.verdi@email.com'),
('davide10','Davide','Neri','davide.neri@email.com'),
('emma22','Emma','Gialli','emma.gialli@email.com'),
('francesco5','Francesco','Viola','francesco.viola@email.com'),
('giulia88','Giulia','Marroni','giulia.marroni@email.com'),
('hannah42','Hannah','Blu','hannah.blu@email.com'),
('igor77','Igor','Arancioni',NULL),
('jenny90','Jenny','Grigi',NULL);

INSERT INTO ordine VALUES
(1,'2025-11-28','In attesa di pagamento','alice123'),
(2,'2025-11-28','In elaborazione','bob456'),
(3,'2025-11-28','Spedito','carla789'),
(4,'2025-11-29','Consegnato','davide10'),
(5,'2025-11-29','In attesa di pagamento','emma22'),
(6,'2025-11-30','Spedito','emma22'),
(7,'2025-12-01','Annullato','giulia88');

INSERT INTO prodotto VALUES
('Maglietta',12.99,150),('Scarpe da ginnastica',79.99,50),('Lampada',24.99,3),
('Abito elegante',129.99,30),('Zaino',29.99,100),('Scrivania',500.00,20),
('Orecchini pendenti',14.99,0),('Smartwatch',149.99,40),
('Cuffie wireless',89.99,60),('Borraccia',9.99,200);

INSERT INTO categoria_prod VALUES
('Maglietta','Abbigliamento'),('Scarpe da ginnastica','Abbigliamento'),('Scarpe da ginnastica','Sport'),
('Abito elegante','Abbigliamento'),('Abito elegante','Festivo'),
('Lampada','Casa'),('Lampada','Luci'),('Lampada','Ufficio'),
('Smartwatch','Elettronica'),('Cuffie wireless','Elettronica');

INSERT INTO composto VALUES
('Maglietta',1,2),('Scarpe da ginnastica',1,1),('Abito elegante',1,2),('Lampada',1,1),
('Lampada',2,3),('Zaino',2,1),('Orecchini pendenti',2,2),
('Orecchini pendenti',3,2),('Maglietta',3,5),('Smartwatch',3,16),
('Maglietta',4,10),('Smartwatch',4,1),
('Zaino',5,1),
('Scrivania',6,1),('Cuffie wireless',6,2),
('Scarpe da ginnastica',7,1);
