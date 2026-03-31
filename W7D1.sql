-- CONSEGNA 1


/*SELECT COUNT(*) AS 'RigheTotali'
   , COUNT(DISTINCT P.ProductKeY) AS 'ValoriUnici'
FROM adventureworksdw2020.dimproduct AS P*/
-- La PK deve essere un valore unico in tutte le rige e non contenere null


-- CONSEGNA 2

/*SELECT COUNT(*) AS 'RigheTotali'
   ,COUNT(DISTINCT F.SalesOrderLineNumber,F.SalesOrderNumber) AS 'ValoriUnici'
FROM adventureworksdw2020.factresellersales AS F*/

-- CONSEGNA 3

/*SELECT 
    F.OrderDate,
      COUNT(F.SalesOrderLineNumber) AS Tranzazione
FROM adventureworksdw2020.factresellersales AS F
WHERE F.OrderDate >= '2020-01-01'
GROUP BY F.OrderDate*/

-- CONSEGNA 4

/*SELECT P.EnglishProductName AS 'NomeProdotto'
,SUM(F.SalesAmount) AS 'Fatturato'
,SUM(F.OrderQuantity) AS 'QuantitàVenduta'
,AVG(F.UnitPrice) AS 'PrezzoMedio'
FROM adventureworksdw2020.factresellersales AS F 
    JOIN adventureworksdw2020.dimproduct AS P
        ON P.ProductKey = F.ProductKey
WHERE F.OrderDate >= '2020-01-01'
GROUP BY P.EnglishProductName*/

-- SUBQUERY 

/*SELECT 
(SELECT P.EnglishProductName
   FROM adventureworksdw2020.dimproduct AS P
     WHERE P.ProductKey = X.ProductKey) AS 'NomeProdotto'
,X.fatturato
,X.QuantitàVenduta
,X.PrezzoMedio
FROM (SELECT F.ProductKey AS 'ProductKey'
        ,SUM(F.SalesAmount) AS 'Fatturato'
          ,SUM(F.OrderQuantity) AS 'QuantitàVenduta'
            ,AVG(F.UnitPrice) AS 'PrezzoMedio'
              FROM adventureworksdw2020.factresellersales AS F 
                WHERE F.OrderDate >= '2020-01-01'
                  GROUP BY ProductKey ) AS X*/


-- CONSEGNA 5

/*SELECT C.EnglishProductCategoryName AS 'CategoriaProdotto'
,SUM(F.SalesAmount) AS 'Fatturato'
,SUM(F.OrderQuantity) AS 'QuantitàVenduta'
FROM adventureworksdw2020.factresellersales AS F 
 JOIN adventureworksdw2020.dimproduct AS P
   ON P.ProductKey = F.ProductKey
   JOIN adventureworksdw2020.dimproductsubcategory AS S
     ON P.ProductSubcategoryKey = S.ProductSubcategoryKey
      JOIN adventureworksdw2020.dimproductcategory AS C
        ON S.ProductCategoryKey = C.ProductCategoryKey
GROUP BY C.EnglishProductCategoryName*/

-- SUBQUERY

/*SELECT
X.CategoriaProdotto
,SUM(X.Fatturato) AS Fatturato
,SUM(X.QuantitàVenduta) AS Quantita
 FROM ( 
    SELECT 
    F.ProductKey AS 'ProductKey'
      ,SUM(F.SalesAmount) AS 'Fatturato'
        ,SUM(F.OrderQuantity) AS 'QuantitàVenduta'
        ,(SELECT C.EnglishProductCategoryName
FROM adventureworksdw2020.dimproductcategory AS C
  WHERE C.ProductCategoryKey = 
  (SELECT S.ProductcategoryKey
    FROM adventureworksdw2020.dimproductsubcategory AS S 
      WHERE S.ProductSubcategoryKey =
       (SELECT P.ProductSubcategoryKey
         FROM adventureworksdw2020.dimproduct AS P
           WHERE P.ProductKey = F.ProductKey))) AS 'CategoriaProdotto'
        FROM adventureworksdw2020.factresellersales AS F 
    GROUP BY  ProductKey
     ) AS X 
     GROUP BY X.CategoriaProdotto*/



-- CONSEGNA 6


/*SELECT G.City AS 'Città'
,SUM(F.SalesAmount) AS 'Fatturato'
FROM adventureworksdw2020.factresellersales AS F
  JOIN adventureworksdw2020.dimreseller AS R
	ON F.ResellerKey= R.ResellerKey
     JOIN adventureworksdw2020.dimgeography AS G
       ON R.GeographyKey = G.GeographyKey
WHERE F.OrderDate >= '2020-01-01'
GROUP BY G.City
HAVING SUM(F.SalesAmount) > 60000*/

-- SUBQUERY 

/*SELECT X.Città, 
SUM(X.Fatturato) AS 'Fatturato'
FROM (SELECT 
(SELECT G.City
   FROM adventureworksdw2020.dimgeography AS G
    WHERE G.GeographyKey = 
     (SELECT R.GeographyKey
       FROM adventureworksdw2020.dimreseller AS R
       WHERE R.ResellerKey = F.ResellerKey)) AS 'Città'
         ,SUM(F.SalesAmount) AS 'Fatturato'
FROM adventureworksdw2020.factresellersales AS F
WHERE F.OrderDate >= '2020-01-01'
GROUP BY F.ResellerKey) AS X
GROUP BY X.Città
HAVING SUM(X.Fatturato) > 60000*/