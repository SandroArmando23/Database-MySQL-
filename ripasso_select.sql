SELECT * FROM customers;

SELECT cust_name, cust_email  -- colonne da visualizzare
FROM customers  -- tabella
WHERE cust_name='fun4all'; -- righe che voglio filtrare

SELECT * FROM products AS p
WHERE p.prod_price>3;

SELECT * FROM emp AS e WHERE e.DEPTNO IN(10,20); 

SELECT * FROM emp WHERE mgr IS NULL;

SELECT * FROM emp WHERE ename LIKE 's%';

SELECT * FROM emp WHERE ename LIKE '_s%'; -- la s è la seconda lettera

SELECT * FROM emp WHERE sal BETWEEN 9000 AND 24000;

SELECT * FROM emp WHERE job='prog' AND sal>7000;

SELECT * FROM emp WHERE job='prog' AND sal>7000 OR deptno=30;  -- and viene fatto prima

SELECT * FROM emp WHERE (job='prog' OR deptno=30) AND sal>7000; -- la parentesi cambia l'ordine di esecuzione 

SELECT if (1<2, 'si', 'no');

SELECT ename, if (sal>=9000,job,'meno di 9000') FROM emp;

select IFNULL(1,0);  -- funzione di sanificazxione per pulire i valori dal null

SELECT ename, mgr, IFNULL(mgr, 'è il capo') FROM emp;

SELECT NULLIF('a', 'a'); -- ritorna null se due valori sono uguali, altrimenti riporta il primo valore 

select IFNULL(NULLIF('a', 'a'), 'sono uguali');

SELECT COALESCE(NULL, 'x', 'b'); -- ritorna il primo valore non nullo della lista

# gestione if else in sql
SELECT job,if(job='prog', 'programmatore', 
					if (job= 'clerk', 'impiegato',   -- else if
					if (job='account', 'contabile',  -- else if
							''))) -- '' sarebbe else 
							AS esempio		
FROM emp;  

####
# visualizzare tutte le colonne della tabella emp ma nascondere per motivi di privacy lo stipendio e la data di assunzione degli impiegati del dipartimento 10

SELECT empno, ename, job, mgr, deptno
FROM emp WHERE deptno=10;

# soluzione
SELECT empno, ename, sal, job, deptno, if(deptno=10, '', sal), if(deptno=10, '', hire_date) FROM emp; -- se deptno=10, sostituisci con vuoto '', altrimenti mostra sal/hire_date

###
# visualizzare il numero di ordine, il codice dei prodotti e la quantità 
# se la quantità è piu piccola di 10 visualizzare in una nuova colonna 'ordine piccolo', altrimenti niente

SELECT order_num, prod_id, quantity, if(quantity<10,'ordine piccolo', '') from orderitems;

#####
# alternativa ad if è case 
SELECT job, 
case job when 'prog' then 'programmatore'
			when 'clerk' then 'impiegato'
			when 'account' then 'contabile'
			ELSE job
END AS lavoro
FROM emp;


SELECT c.cust_name, c.cust_city, c.cust_state,
case c.cust_state when 'mi' then 'michigan'
						when 'oh' then 'ohio'
						when 'in' then 'indiana'
						when 'az' then 'arizona'
						when 'il' then 'illinois'
END AS stato,
IFNULL(c.cust_email, 'senza email') AS email
FROM customers c;


####
# visualizzare il nome, il lavoro e lo stipendio degli impiegati in un altra collonna visualizare: 'stipendio basso' se sal<4000, 'stipendio medio' se sal tra 4000 e 11000, 'stipendio alto' sal>11000

SELECT e.ENAME, e.JOB, e.SAL,
case 		  when e.sal<4000 then 'stipendio basso'                        -- non funzionava se dopo case metti sal. se lo si toglie funziona(forse perche non c'è uguaglianza ma un altro tipodi richiesta)
			  when e.sal BETWEEN 4000 AND 11000 then 'stipendio medio'
			  ELSE 'stipendio alto'
END AS stipendio
FROM emp e;





