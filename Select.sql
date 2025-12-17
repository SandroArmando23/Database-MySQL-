
SELECT nome, peso, specie #qui identifichiamo le colonne che vogliamo vedere
FROM animale;

SELECT * FROM animale; #* si riferisce alle colonne

SELECT 'ciao a tutti';

SELECT 1+1;

SELECT 1+1 AS 'somma'; # do un alias relativo alle colonne con AS

SELECT nome, eta, 1+1 as somma, 'ciao a truzzi'
from animale;

SELECT a.nome, a.peso
FROM animale AS a;    #alias per la tabella
