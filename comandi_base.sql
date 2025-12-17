CREATE TABLE libro(id INT, titolo VARCHAR(100), prezzo FLOAT, data_pubblicazione DATE);
-- volendo aggiungi if not exists
-- solo caratteri a-z e 0-9. i nomi devono esssere univoci
DROP TABLE libro;
-- volendo aggiungi if exists
CREATE TABLE copia_libro LIKE libro;
-- duplica una tabella senza i dati
DROP TABLE libro, copia_libro;
-- elimina più tabelle contemporaneamente
CREATE TABLE animale(id INT, nome VARCHAR(100),peso FLOAT,specie VARCHAR(100),razza VARCHAR(100), eta INT);

CREATE TABLE copia_animale AS SELECT * FROM animale;
-- copia perfetta, struttura + dati

CREATE TABLE persona(id INT, nome VARCHAR(100));
-- con alter modifichi tabella 
ALTER TABLE persona ADD indirizzo VARCHAR(100), ADD eta INT;
-- add per aggiungere una o + colonne
ALTER TABLE persona MODIFY eta FLOAT;
-- modify cambia il tipo di dato
ALTER TABLE persona CHANGE eta anni FLOAT;
-- change cambia il nome di una colonna. è obbligatorio specificare il tipo di dato(in questo caso float)
ALTER TABLE persona DROP indirizzo, DROP anni;

RENAME TABLE persona TO persona2;

ALTER TABLE persona2 CHANGE nome nominativo VARCHAR(100), add sesso CHAR(1);

CREATE TABLE utente(id INT, nome VARCHAR(50), eta INT, sesso ENUM('m','f'), maggiorenne ENUM ('si', 'no'));
-- con enum imposto fra le parentesi gli unici valori consentiti

CREATE TABLE maglia(id INT, taglia ENUM ('s','m','l','xl'), colore VARCHAR(50), marca VARCHAR(50), modello VARCHAR(50), prezzo FLOAT);

CREATE TABLE impiegato(id INT, nome VARCHAR(50), data_assunzione DATETIME, stipendio_in_lire INT, stipendio_in_euro INT, num_reparto INT, livello INT, sesso ENUM('m','f'));

ALTER TABLE impiegato CHANGE id id_impiegato INT;

RENAME TABLE impiegato TO impiegati;

ALTER TABLE impiegati DROP stipendio_in_lire, ADD cognome VARCHAR(50);

ALTER TABLE impiegati MODIFY livello VARCHAR(10);

ALTER TABLE impiegati CHANGE stipendio_in_euro stipendio VARCHAR(50);