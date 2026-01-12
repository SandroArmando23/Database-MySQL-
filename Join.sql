### join
SELECT *
FROM emp;

SELECT * FROM dept;

# senza join si chiama prodotto cartesiano
# va evitato in ogni modo perche senza la join ogni riga della tabella emp viene moltiplicata per le 4 righe della tabella dept

# dialetto Oracle
SELECT *
FROM emp e, dept d
WHERE d.DEPTNO=e.DEPTNO
AND sal>2000;

# sintassi standard sql, evidenzia la join
SELECT * FROM emp e     
JOIN dept d             # join sostituisce la virgola 
ON d.deptno=e.DEPTNO   # on sostituisce where e lo lascia libero per altre operazioni
WHERE sal>2000;

SELECT *
FROM customers c, orders o
WHERE c.cust_id=o.cust_id;

SELECT *
FROM customers c
JOIN orders o
ON c.cust_id=o.cust_id;

SELECT *
FROM vendors v, products p
WHERE v.vend_id=p.vend_id;

SELECT *
FROM vendors v
JOIN products p
ON v.vend_id=p.vend_id;

# due chiavi nella stessa tabella, la stess tabella si richiama due volte ma dandogli due alias diversi
# relazione ciclica sulla stessa tabella 
# Self join
SELECT *
FROM emp i, emp m              #i per identificare gli impiegati(fk), m per i manager(pk)
WHERE m.EMPNO=i.MGR;

SELECT i.ENAME AS impiegato, 'lavora per', m.ENAME AS manager
FROM emp i, emp m
WHERE m.EMPNO=i.MGR
ORDER BY m.EMPNO;

#se ho n tabelle in join ho bisogno minimo di n -1 codizioni di join 
# es se ho 3 tabelle mi servono 2 join
#a,b,c
#se a=b e b=C --> non serve specificare che a=c

SELECT *
FROM customers c, orders o, orderitems oi
WHERE c.cust_id=o.cust_id
AND o.order_num=oi.ORDER_NUM;

SELECT *
FROM customers c         # in caso di piu tabelle si mettono prima 2 e poi una alla volta
JOIN orders o
ON c.cust_id=o.cust_id
JOIN orderitems oi
ON o.order_num=oi.ORDER_NUM;

# in che città lavorano i dipendenti che fanno i clerk
SELECT *
FROM dept d, emp e
WHERE d.DEPTNO=e.DEPTNO
AND job='clerk';

# chi ha ordinato il prodotto RGAN01?

SELECT *
FROM customers c 
JOIN orders o
ON c.cust_id=o.cust_id
JOIN orderitems oi ON o.order_num=oi.ORDER_NUM
JOIN products p ON p.prod_id=oi.PROD_ID
WHERE p.prod_id='RGAN01';

# scritta meglio
SELECT *
FROM customers c, orders o, orderitems oi, products p
WHERE p.prod_id='RGAN01'
AND c.cust_id=o.cust_id
AND o.order_num=oi.ORDER_NUM
AND p.prod_id=oi.PROD_ID;

# visualizzare il nome del dipartimento dove ci sono almeno sei lavoratori
SELECT d.dname AS "nome dipartimento", COUNT(*) AS "numero dipendenti"
FROM emp e
JOIN dept d ON d.DEPTNO=e.DEPTNO
GROUP BY d.DEPTNO, d.DNAME
HAVING COUNT(*) >= 6
ORDER BY COUNT(*) DESC;

# visualizzare il dipartimento 40 anche se non viene mostrato perchè non ci sono emp nel dept 40
# Outer join
# Left
SELECT *
FROM dept d LEFT OUTER JOIN emp e
on d.DEPTNO=e.DEPTNO;

# Right
SELECT *
FROM emp e RIGHT OUTER JOIN dept d
on d.DEPTNO=e.DEPTNO;

# Venditori che non vendono prodotti
SELECT * 
FROM vendors v LEFT OUTER JOIN products p
ON v.vend_id=p.vend_id
WHERE p.prod_id IS null;