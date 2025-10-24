USE creditcarddb;
DESCRIBE marketing_campaign;


CREATE OR REPLACE VIEW customer_features AS
SELECT
    ID AS customer_id,
    Income,
    Recency,
    (MntWines + MntFruits + MntMeatProducts + MntFishProducts + MntSweetProducts + MntGoldProds) AS TotalSpend,
    (NumWebPurchases + NumCatalogPurchases + NumStorePurchases) AS TotalPurchases,
    NumWebPurchases / NULLIF((NumWebPurchases + NumCatalogPurchases + NumStorePurchases),0) AS WebPurchaseShare,
    NumCatalogPurchases / NULLIF((NumWebPurchases + NumCatalogPurchases + NumStorePurchases),0) AS CatalogPurchaseShare,
    NumStorePurchases / NULLIF((NumWebPurchases + NumCatalogPurchases + NumStorePurchases),0) AS StorePurchaseShare,
    NumDealsPurchases,
    NumWebVisitsMonth,
    (Kidhome + Teenhome) AS Children,
    Year_Birth,
    Education,
    Marital_Status
FROM marketing_campaign;
SELECT * FROM customer_features LIMIT 10;
