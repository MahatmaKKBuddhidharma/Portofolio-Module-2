-- Hitung Null --

SELECT
  COUNTIF(`Item` IS NULL) AS null_item,
  COUNTIF(`Price Per Unit` IS NULL) AS null_price,
  COUNTIF(`Quantity` IS NULL) AS null_quantity,
  COUNTIF(`Total Spent` IS NULL) AS null_total,
  COUNTIF(`Discount Applied` IS NULL) AS null_discount
FROM `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale`;

-- Filter Null --

SELECT *
FROM `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale`
WHERE Item IS NOT NULL
  AND "Price Per Unit" IS NOT NULL
  AND Quantity IS NOT NULL
  AND "Total Spent" IS NOT NULL
  AND "Discount Applied" IS NOT NULL;

-- Save Filter (Replace) -- 
CREATE OR REPLACE TABLE `my-project-40118-468109.demo_for_data_cleaning.demo_data_cleaning` AS
SELECT *
FROM `my-project-40118-468109.demo_for_data_cleaning.demo_data_cleaning`
WHERE Item IS NOT NULL
  AND "Price Per Unit" IS NOT NULL
  AND Quantity IS NOT NULL
  AND "Total Spent" IS NOT NULL
  AND "Discount Applied" IS NOT NULL;

-- Imputasi --
SELECT
  COALESCE(`Price Per Unit`, AVG(`Price Per Unit`) OVER()) AS `Price Per Unit`
FROM `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale`;

-- Cek Duplikat --
SELECT COUNT(*) total_rows,
       COUNT(DISTINCT `Transaction ID`) unique_transaction_ids,
       COUNT(*) - COUNT(DISTINCT `Transaction ID`) duplicate_transaction_ids
FROM `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale`;

-- Menggganti Tipe Data--
CREATE OR REPLACE TABLE `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale` AS
SELECT
  `Transaction ID`,
  `Customer ID`,
  `Category`,
  `Item`,
  CAST(`Quantity` AS INT64) AS `Quantity`,
  INITCAP(TRIM(`Payment Method`)) AS `Payment Method`,
  INITCAP(TRIM(`Location`)) AS `Location`,
  CAST(`Transaction Date` AS DATE) AS `Transaction Date`,
FROM `my-project-40118-468109.demo_for_data_cleaning.retail_customer_sale`;