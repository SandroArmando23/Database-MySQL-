SELECT o.order_num AS 'numero ordine',
		 o.order_date AS 'data ordine',
		 o.cust_id AS 'cliente'
FROM orders o # alias di tabella
WHERE cust_id IS NULL; #nel comando va inserito il nome originale della colonna e non l'alias

SELECT e.ENAME,e.SAL
FROM emp e
order BY sal; #ordine predefinito dal piu piccolo al piu grande 

SELECT e.ENAME,e.SAL
FROM emp e
order BY sal DESC; # ordine inverso

SELECT *
FROM ORDERITEMS AS oi
ORDER BY oi.ORDER_NUM, oi.PROD_ID DESC; #ordinamento multiplo

ALTER TABLE emp ORDER BY ename; # forza l'ordinamento dei dati nella tabella per evitare di dover fare sempre un order by

SELECT * FROM emp;

SELECT distinct job # distinct filtra i duplicati cosi da non vedere le ripetizioni
FROM emp;

SELECT *
FROM emp
LIMIT 0,5;  #con limit decidiamo quante righr vogliamo visualizzare(in questo caso 5) il punto di partenza non è incluso

SELECT * FROM emp
LIMIT 5,10;  # in questo caso parte da 6 e poi ne mostra 10

# visualizzare solo impiegato con salario maggiore fra tutti

SELECT * FROM emp
ORDER BY sal DESC
LIMIT 1; # lo 0 è implicito si puo omettere


SELECT *, (SELECT ename FROM emp WHERE empno= 100) AS 'impiegato 100'
FROM dept;


SELECT ename, job
FROM (SELECT * FROM emp) AS tabellavirtuale; # in questo caso alias singolo obbligatorio  select su tabella virtuale 


#impiegati che guadagnano + di 90k euro all'anno
SELECT * FROM
	(SELECT *, sal*12 AS salario_annuo # devo per forza rinominare con alias se c'è un calcolo
FROM emp) X #<-- tabella virtuale con colonna aggiunta
WHERE salario_annuo>90000; #<-- filtro su colonna creata da me nella select virtuale 

# concatenazione
SELECT CONCAT('prodotto: ',prod_name) AS nome_prodotto,
		 CONCAT('costo: ',prod_price) AS prezzo
FROM products;

SELECT CONCAT(prod_name, ' - ', prod_desc) AS descrizione
FROM products;


SELECT *         # colonne da visualizzare
FROM emp
WHERE sal>10000; #<-- filtro sulle righe


SELECT *         
FROM emp
WHERE deptno IN(10,20); #<-- come fosse un OR

SELECT *
from emp
WHERE ename LIKE 's%'    # % vuol dire tutti i caratteri, quindi inizia per s se vogliamo il secondo carattere bisogna mettere underscore 
AND deptno=10;

SELECT *
from emp
WHERE ename LIKE '_s%'    # %  se vogliamo il secondo carattere s bisogna mettere underscore 
AND deptno=10;

SELECT *
FROM emp
WHERE sal BETWEEN 10000 AND 15000;

# trovare le righe per cui in nome è lex e guadagna piu di 10000 o il nome è David 

SELECT *
FROM emp
WHERE ename='lex' AND sal>10000
OR ename='david';


#nome david o lex che guadagnano piu 10000
SELECT *
FROM emp
WHERE ename IN('lex','david') 
AND sal > 10000;

#trovare i programmatori che guadagnano piu di 6000 euro, il loro nome inizia per n e il loro capo è neena.

SELECT *, (SELECT mgr FROM emp WHERE ename= 'neena') AS nome_capo
FROM emp
WHERE job='prog' AND sal>6000 AND ename LIKE'n%'
AND ename != 'neena'; #diverso per escludere il manager stesso dalla lista

#trovare dalla tabella products i prodotti venduti con iol codice BRs01, e i prodotti che costano meno di 4 € e che contengono la parola rabbit nella descrizione

SELECT*
FROM products p
WHERE p.vend_id='brs01' 
OR prod_price < 4 AND p.prod_desc  LIKE 'rabbit';

#trovare dalla tabella customers solo i clienti che abitano in arizona, e i clienti che abitano a columbus ma non hanno email

SELECT *
FROM customers
WHERE cust_city='columbus' AND cust_email IS NULL
OR cust_state='az';

#trovarte i dipendenti che hanno un manager , il suo stipendio è maggiore dello stipendio di tutti i dipendenti del suo dipartimento

SELECT *
FROM emp e1
WHERE e1.mgr IS NOT NULL
AND e1.empno NOT IN(SELECT empno FROM emp e2 WHERE e2.sal>e1.sal AND e1.deptno=e2.deptno AND e1.ename != e2.ename);











