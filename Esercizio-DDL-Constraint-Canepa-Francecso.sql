CREATE TABLE autori(id_autore INT, nome_autore VARCHAR(50) NOT NULL, email VARCHAR(50));

CREATE TABLE libri(libro_id INT, titolo VARCHAR(100) NOT NULL, anno_pub DATE);

CREATE TABLE vendite(vendita_id INT, data_vendita DATE, n_copie INT);

ALTER TABLE autori ADD CONSTRAINT id_autore_uq UNIQUE(id_autore);
ALTER TABLE autori ADD CONSTRAINT email_uq UNIQUE(email);
ALTER TABLE autori ADD CONSTRAINT PRIMARY KEY (id_autore);


ALTER TABLE libri ADD CONSTRAINT libro_id_uq UNIQUE(libro_id);
ALTER TABLE libri ADD CONSTRAINT titolo_uq UNIQUE(titolo);
ALTER TABLE libri ADD CONSTRAINT PRIMARY KEY (libro_id);
ALTER TABLE libri MODIFY anno_pub YEAR;
ALTER TABLE libri ADD CONSTRAINT anno_pub_ck CHECK(anno_pub > 0 AND anno_pub <= YEAR(CURDATE())); #year(curdate) non è accettato nel check
ALTER TABLE libri ADD id_autore INT;
ALTER TABLE libri ADD CONSTRAINT libri_autori_fk FOREIGN KEY(id_autore) REFERENCES autori(id_autore);


ALTER TABLE vendite ADD CONSTRAINT n_copie_ck CHECK(n_copie>0)
ALTER TABLE vendite ADD CONSTRAINT vendita_id_uq UNIQUE(vendita_id);
ALTER TABLE vendite ADD libro_id INT;
ALTER TABLE vendite ADD CONSTRAINT data_vendita_ck CHECK(data_vendita <= CURDATE()); #curdate non è accettato nel check
ALTER TABLE vendite ADD CONSTRAINT PRIMARY KEY (vendita_id);
ALTER TABLE vendite ADD CONSTRAINT vendite_libri_fk FOREIGN KEY(libro_id) REFERENCES libri(libro_id);



