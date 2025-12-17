-- DML DATA MANIPULATION LANGUAGE
-- insert --> inserisce le righe
-- delete --> eliminare le righe
-- update --> modificare le righe

-- transazione --> ogni comando che modifica un valore 

-- auto-comit --> salva in automatico le operazioni senza conferma
-- commit --> conferma
-- rollback --> annullare l'operazione

-- integrità dei dati: eseguo 1000 operazioni e ne fallisce solo 1 --> tutto viene annullato

-- con le operazioni DDL --> create alter drop non esiste conferma

-- per disattivare autocommit:
-- SET autocommit=0;  # se no il valore predefinito è 1

-- INSERT

INSERT INTO animale(id, nome, peso, specie, razza, eta)
VALUES(1,'bobby','15', 'cane', 'alano', 5);

INSERT INTO animale(id, nome, peso, specie, razza, eta)
VALUES(2,'ugo',10,'tartaruga','ninja',7);

INSERT INTO animale(id, specie) # <-- per specificare in quali colonne si vogliono inserire le values 
VALUES(3,'gatto');

INSERT INTO animale(id, nome, peso) # volendo possiamo esplicitare tutte le colonne e poi inserire null dove non vogliamo aggiungere values 
VALUES(4, NULL, 5);

ALTER TABLE animale ADD data_nascita DATETIME;

#inserire data di oggi:
INSERT INTO animale(id, nome, data_nascita)
VALUES(5, 'Gino', NOW()); 
# data del sistema con ora 

-- oppure:
INSERT INTO animale(id, nome, data_nascita)
VALUES(6, 'Pino', SYSDATE());

INSERT INTO animale(id, nome, data_nascita)
VALUES(7, 'Lino', CURDATE());

INSERT INTO animale(id, nome, data_nascita)
VALUES(8, USER(), CURDATE()); -- user è l'utente che si è collegato

INSERT INTO animale(id, nome, data_nascita)
VALUES(9, 'Rino', '2004-08-25');

INSERT INTO animale(id, nome, data_nascita)
VALUES(10, 'Mino', '20050726');                 # anche senza separatori o separatori misti ma sempre AA-MM-GG

INSERT INTO animale(id, nome, data_nascita)
VALUES(11, 'Vino', '2008-04/29');

-- inserire piu righe
INSERT INTO animale(id, nome)
VALUES(12,'pongo'), (13, 'panco'), (14, 'pinco'), (15, 'pallino');

-- trapasso: estrarre una riga di una tabella e inserirla in un'altra: qui tabellaX è generico ci va il nome della tabella da cui vogliamo copiare i dati
INSERT INTO animale(id, nome)
SELECT id, nome FROM tabellaX;

-- non essendoci chiave il comando funziona, se ci fosse la chiave ignora la insert
INSERT IGNORE INTO animale(id, nome)
VALUES(15, 'xx');

-- se il valore c'è già lo sostituisco: in caso di duplicati sostituisce con il nuovo valore
replace INTO animale(id, nome)
VALUES(15, 'yy');


ALTER TABLE animale MODIFY nome VARCHAR(100) NOT NULL; # il comando in questo caso non funziona perche nella colonna nome abbiamo già dei null

ALTER TABLE animale MODIFY id INT NOT NULL;

ALTER TABLE animale ADD CONSTRAINT PRIMARY KEY(id);

ALTER TABLE animale MODIFY id INT AUTO_INCREMENT;
ALTER TABLE animale AUTO_INCREMENT=16;

-- a questo punto id non va più riportato nell'insert perche lo fa auto_increment
INSERT INTO animale(nome, peso)
VALUES('dobby',10);

REPLACE INTO animale(id, peso)
VALUES(16,20);

ALTER TABLE animale ADD CONSTRAINT ck_peso CHECK(peso>4);
-- ci da errore perche peso < di 4.
INSERT INTO animale(nome, peso)
VALUES('sugo',2);

ALTER TABLE animale ADD codice VARCHAR(10);

ALTER TABLE animale ADD CONSTRAINT uq_codice UNIQUE(codice);

INSERT INTO animale(nome, codice)
VALUES('gringo', '123');

-- il prossimo non va perche il codice è uguale ma su codice abbiamo unique 
INSERT INTO animale(nome, codice)
VALUES('ganf', '123');

