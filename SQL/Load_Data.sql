use creditcarddb;

LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/marketing_campaign.csv'
INTO TABLE marketing_campaign
FIELDS TERMINATED BY '\t'
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(ID, Year_Birth, Education, Marital_Status, @Income, Kidhome, Teenhome, @Dt_Customer,
Recency, MntWines, MntFruits, MntMeatProducts, MntFishProducts, MntSweetProducts, MntGoldProds,
NumDealsPurchases, NumWebPurchases, NumCatalogPurchases, NumStorePurchases, NumWebVisitsMonth,
AcceptedCmp3, AcceptedCmp4, AcceptedCmp5, AcceptedCmp1, AcceptedCmp2, Complain,
Z_CostContact, Z_Revenue, Response)
SET
  Income = NULLIF(@Income, ''),
  Dt_Customer = STR_TO_DATE(@Dt_Customer, '%d-%m-%Y');
  
