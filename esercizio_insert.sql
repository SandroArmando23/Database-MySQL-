CREATE TABLE emp(empno INT, ename VARCHAR(20), job VARCHAR(10), hire_date DATE, sal INT, deptno INT, sex ENUM('m', 'f'), email VARCHAR(20));
CREATE TABLE dept(deptno INT, dname VARCHAR(30), city VARCHAR(30));

ALTER TABLE dept MODIFY deptno INT NOT NULL;
ALTER TABLE emp MODIFY empno INT NOT NULL;
ALTER TABLE emp MODIFY ename VARCHAR(20) NOT NULL;

ALTER TABLE dept ADD CONSTRAINT uq_dname UNIQUE(dname);
ALTER TABLE emp ADD CONSTRAINT uq_email UNIQUE(email);

ALTER TABLE dept ADD CONSTRAINT PRIMARY KEY(deptno);
ALTER TABLE emp ADD CONSTRAINT fk_deptno FOREIGN KEY(deptno) REFERENCES dept(deptno) ON DELETE SET NULL;

ALTER TABLE emp ADD CONSTRAINT sal_ck CHECK(sal>1000);

-- prima va inserito il deptno del padre altrimenti quando andiamo ad aggiungere il deptno del figlio(emp) ci da errore
INSERT INTO dept(deptno)
VALUES(10),(20),(30);

INSERT INTO emp(empno, ename, job, hire_date, sal, deptno, sex, email)
VALUES(1,'Steven','account','1987-06-17',24000,10,'m','s@gmail.com');

INSERT INTO emp(empno, ename, job, hire_date, sal, deptno, sex, email)
VALUES(2,'Jose Manuel','account','1998-03-07',7800,10,'m','J@gmail.com'),(3,'Guyy','clerk','1998-11-15',2600,30,'f','G@gmail'),(4,'Diana', 'prog','1999-02-07',4200,20,'f','D@gmail.com'),(5,'Luis','account','1999-12-07',6900,10,'m','L@gmail.com');

-- ora con set si identificano le colone da modificare, con where si identificcano le righe da modificare
UPDATE animale SET nome='gandalf' WHERE id=1;

UPDATE animale SET nome='frodo', peso=20 WHERE id=2;

-- impostare eta = 10 a tutti quelli che non hanno la razza

UPDATE animale SET eta=10 WHERE razza IS NULL; #usiamo is e non = perchè null è indefinito perciò nulla puo essere uguale a null.

-- cambiare la specie in ameba per quelli che hanno peso= 15 oppure eta= 7
UPDATE animale SET specie='ameba' where peso=15 OR eta=7;

-- cambiare razza a quelli copon peso 15 ed età 7
UPDATE animale SET razza='cavallo' WHERE peso=15 AND eta=10;

INSERT INTO animale(nome, peso)
VALUES('pipino',12);

UPDATE emp SET job='Sales' WHERE deptno=10;

UPDATE emp SET sal= sal + (sal * 0.1) WHERE job= 'Sales' and hire_date < '1998-01-01';

UPDATE emp SET job= 'Developer' WHERE deptno=20 AND sal > 4000 OR hire_date > '1997-01-01';

-- DELETE

DELETE FROM animale WHERE nome='pina';

DELETE FROM animale WHERE nome IS NULL;

DELETE FROM animale WHERE peso=12 AND eta IS NULL;

DELETE FROM emp WHERE sal < 7000 AND deptno=20;

DELETE FROM emp WHERE job='Sales' AND sal > 8000 OR hire_date BETWEEN '1999-01-01' AND '1999-12-31';


START TRANSACTION; # disabilita l'autocommit solo per questa istruzione
DELETE FROM emp WHERE deptno IN(10,30) AND sal>3000 AND hire_date > '1994-12-31' OR sal>10000;


SELECT ROW_COUNT(); #funziona selezionato insieme al comando sopra e indica il numero di righe modificate dal comando

# è obbligatorio confermare o annullare altrimenti la tabella rimane impegnata e nessuno la puo usare
COMMIT; #conferma
ROLLBACK; # annulla

CREATE TABLE test(id INT);
START TRANSACTION; # inizio transazione

INSERT INTO test VALUES(1);

SAVEPOINT transazione2; # salvo lo stato temporaneo

INSERT INTO test VALUES(2);

-- per cancellare solo il secondo il rollback è riferito al savepoint

ROLLBACK TO transazione2;

# per rendere tuuto definitivo commit
COMMIT;








 


