# chi guadagna piu di Daniel
# quanto guadagna Daniel?

SELECT sal
FROM emp
WHERE ename='daniel';

SELECT *
FROM emp 
WHERE sal >9000;

-- oppure con una subquery
SELECT *
FROM emp 
WHERE sal >(SELECT sal             # DEVE RITORNARE UNA RIGA
				FROM emp
				WHERE ename='daniel');

# una subquery è una query dentro l'altra
# LA SUBQUERY DEVE RITORNARE UN VALORE SOLO!
# LA SUBQUERY DEVE RITORNARE UNA COLONNA

# le subquery si possono usare in tutti i tipi di select
DELETE 
FROM emp 
WHERE DEPTNO = (SELECT DEPTNO FROM dept WHERE DNAME='GGG');

SELECT e.*,(SELECT ename FROM emp WHERE empno=100)
FROM emp e;

#subquery usate per creare tabella
SELECT *
FROM (SELECT * # inline view -> vista in linea
		FROM emp 
		WHERE sal >(SELECT sal             
						FROM emp
						WHERE ename='daniel')) AS salario_piudi_daniel
		WHERE job='prog';
		
# subquery nella from
				
SELECT *
FROM (
		SELECT empno, ename, sal, sal*12 AS salario_annuo
		FROM emp
	) AS impiegato_sal_annuo
	WHERE salario_annuo > 90000;
	
# subquery all'interno di una if
SELECT ename, sal, AVG(sal) OVER(),  # media su tutta la tabella
if(sal>(SELECT AVG(sal) FROM emp),'più della media','meno della media')
FROM emp;


# cerca chi fa lo stesso lavoro di steven e qual'è il salario piu alto di tutti

SELECT *, MAX(sal) OVER()
FROM emp 
WHERE job=(SELECT job FROM emp WHERE ename='steven')
AND ename !='steven'
OR sal =(SELECT MAX(sal) FROM emp WHERE job=(SELECT job FROM emp WHERE ename='steven'));

# chi è l'impiegato che guadagna piu di tutti -> con subquery

SELECT *
FROM emp
WHERE sal=(SELECT MAX(sal)FROM emp);

SELECT *
FROM emp 
WHERE job=(SELECT job FROM emp WHERE ename='daniel')
or sal >=(SELECT sal           
				FROM emp
				WHERE ename='daniel');
				
				
# quali impiegati del dip. 20 che guadagnano almeno quanto quelli del dip.10
#visualizzare anche il salario totale tra questi
#visualizzare gli impiegati col numero progressivo

SELECT *, ROW_NUMBER() OVER(ORDER BY sal desc), SUM(sal) OVER()
FROM emp 
WHERE deptno= 20 and sal>=(SELECT MIN(sal) FROM emp WHERE deptno=10);

#trova l'ordine che contiene il prodotto che costa di meno
#subquery correlata

SELECT *,(SELECT p.prod_price FROM products p WHERE p.prod_id= o.PROD_ID)
FROM orderitems o
WHERE o.PROD_ID IN (SELECT prod_id
							FROM products p
							WHERE p.prod_price=(SELECT MIN(prod_price)FROM products));
							
# quali sono i prodotti ordinati dal cliente che ha questa mail:
#sales@villagetoys.com

SELECT *, SUM(p.prod_price) OVER()
FROM products p WHERE p.prod_id IN(
												SELECT prod_id FROM orderitems oi WHERE oi.ORDER_NUM =(
												SELECT order_num FROM orders o WHERE o.cust_id IN (
												SELECT cust_id FROM customers c WHERE c.cust_email='sales@villagetoys.com')
												));

#subquery multi-colonna												
SELECT *
FROM emp
WHERE(sal, job)=(9000, 'prog');

# impiegati che fanno stesso lavoro di daniel e sono nello stesso dipartimento

SELECT * FROM emp
WHERE(job, deptno) =(SELECT job, deptno FROM emp WHERE ename='daniel');

####
SELECT * FROM emp
WHERE sal IN (SELECT MIN(sal) FROM emp GROUP BY deptno);


