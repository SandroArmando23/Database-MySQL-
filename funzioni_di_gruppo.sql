## FUNZIONI DI GRUPPO
# funzioni che lavorano su un gruppo di righe e non su righe singole
# count -> conta tutti i valori 
# max -> ritorna il massimo per un gruppo di valori
# min -> ritorna il minimo per un gruppo di valori
# avg -> media dei valori 

# -> produconoun singolo valore a partire da un nsieme di valori 
# -> si possono applicare su tutta la tabella o solo su alcune colonne 

SELECT SUM(sal)
FROM emp;

SELECT MAX(sal)
FROM emp;

SELECT MIN(sal)
FROM emp;

SELECT AVG(sal)
FROM emp;

SELECT COUNT(*)
FROM emp;
# -> le funzioni di gruppo non considerano i valori nulli

select count(mgr), COUNT(*)
FROM emp;

# quanti dipendenti per ogni dipartimento?

SELECT deptno, COUNT(*)  #<-- funzione di gruppo 
FROM emp
GROUP BY deptno  #<-- raggruppamento
ORDER BY COUNT(*); # ordino per la colonna con la funzione di gruppo

SELECT deptno, max(sal)
FROM emp
GROUP BY deptno;

# funzione di gruppo su due raggruppamenti
SELECT deptno, job, SUM(sal)
FROM emp
GROUP BY deptno, job;

# conteggio dei prodotti per ciascun venditore 
SELECT p.vend_id, count(p.prod_id) #<-- conto quanti prodotti ci sono
FROM products p
GROUP BY p.vend_id; #<_ raggruppo per venditore 

#media del salario per ciascun dipartimento e visualizzo quelli che hanno salario > 8000
SELECT deptno,AVG(sal)
FROM emp 
GROUP BY deptno
HAVING avg(sal)>8000; -- non si puo usare where dopo il raggruppamento perche funziona per righe e non su gruppi di dati

# stessa cosa ma qui usiamo where PRIMA del raggruppamento
SELECT deptno,AVG(sal)
FROM emp 
WHERE job='prog'
GROUP BY deptno
HAVING avg(sal)>8000;

# quanti hanno lo stesso nome 
SELECT ename, COUNT(*)
FROM emp e
GROUP BY ename
HAVING COUNT(*)>1;

########
# somma, media, max, min salario per ciascun lavoro
# visualizzare solo se la media del salario è maggiore di 2000

SELECT job, SUM(sal), AVG(sal), MAX(sal), MIN(sal)
FROM emp
GROUP BY job
HAVING AVG(sal)>2000;

# quanti sono e che lavoro fanno gli impiegati la cui media del salario è maggiore di 10000 e sono stati assunti dopo il 1997

SELECT job, COUNT(*), AVG(sal)
FROM emp
WHERE hire_date>'1997-12-31'
group by job
HAVING AVG(sal)>2000;

# trovare i numeri di ordine e il numero di prodotti ordinati 
# per gli ordini che contengono 3 o + oggetti o piu prodotti che costano piu di 2,5 euro

SELECT o.ORDER_NUM AS ordine, COUNT(*) AS prodotti
FROM orderitems o
WHERE o.ITEM_PRICE>2.5
GROUP BY o.ORDER_NUM
HAVING COUNT(*)>=3;

# trovare i venditori che hanno 2 o piu prodotti che costano almeno 4 euro
SELECT p.vend_id, COUNT(*)
FROM products p
WHERE p.prod_price>=4
GROUP BY p.vend_id
HAVING COUNT(*)>=2;

# trovare il prodotto che è stato ordinato di piu
SELECT o.PROD_ID, COUNT(*)
FROM orderitems o
GROUP BY o.PROD_ID
order by COUNT(*) DESC
LIMIT 1;

# qual'è l'ordine piu costoso tra gli ordini che contengono piu di 3 prodotti
SELECT o.ORDER_NUM, SUM(o.ITEM_PRICE* o.QUANTITY) AS totale_ordine
FROM orderitems o
GROUP BY o.ORDER_NUM
HAVING COUNT(*)>3
ORDER BY totale_ordine DESC
LIMIT 1;


SELECT deptno, SUM(sal)
FROM emp
GROUP BY deptno;

SELECT ename, job, sal, deptno,SUM(sal) OVER(PARTITION BY deptno)   # usando over(partition by ) posso visualizzare anche il dettaglio riga x riga a differenza di group by 
FROM emp;   

SELECT ename, job, sal, deptno,SUM(sal) OVER()  #se non si specifica partition, la funzione di gruppo viene eseguita su tutta la tabella
FROM emp;

SELECT *,
		 ROW_NUMBER() OVER() AS n_riga,
		 ROW_NUMBER() OVER(PARTITION BY deptno) AS n_riga_x_dip, 
		 SUM(sal) OVER(PARTITION BY deptno) AS sal_tot_x_dip,
		 SUM(sal) OVER(PARTITION BY job) AS sal_tot_x_job,
		 MAX(sal) OVER(PARTITION BY deptno) AS sal_max_x_dip,
		 MAX(sal) OVER(PARTITION BY job) AS sal_tot_x_job,
		 COUNT(*) OVER(PARTITION BY deptno) AS dipendenti_x_dip,
		 COUNT(*) OVER() AS tot_dipendenti
FROM emp
ORDER BY n_riga;

#ripasso
SELECT MAX(sal), MIN(sal), AVG(sal), COUNT(*), COUNT(mgr)
FROM emp;

SELECT deptno, MAX(sal)
from emp
GROUP BY deptno;

SELECT vend_id, MAX(p.prod_price), COUNT(*)
FROM products p
GROUP BY p.vend_id;

SELECT vend_id, COUNT(*)
FROM products p
WHERE p.prod_price>=4
GROUP BY p.vend_id
HAVING COUNT(*)>=3;

SELECT deptno, COUNT(*)
FROM emp
GROUP BY deptno;

SELECT ROW_NUMBER() OVER(PARTITION BY deptno) AS numero,
ename, job, sal, deptno, COUNT(*) OVER(PARTITION BY deptno) AS conteggio_per_dipartimento,
MAX(sal) OVER(PARTITION BY job) AS salario_per_job,
sum(sal) OVER() AS salario_totale
FROM emp;
