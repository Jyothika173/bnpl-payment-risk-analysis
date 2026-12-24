CREATE DATABASE bnpl_project;
USE bnpl_project;

CREATE TABLE bnpl_transactions (
  Transaction_ID VARCHAR(10) PRIMARY KEY,
  Customer_ID VARCHAR(10),
  Purchase_Date DATE,
  Age INT,
  Gender VARCHAR(10),
  City VARCHAR(30),
  Employment VARCHAR(20),
  Income_Range VARCHAR(10),
  Monthly_Income DECIMAL(10,2),
  Purchase_Amount DECIMAL(10,2),
  Installments INT,
  Monthly_Installment DECIMAL(10,2),
  Remaining_Installments INT,
  Total_Remaining_Balance DECIMAL(10,2),
  Store_Name VARCHAR(50),
  Channel VARCHAR(10),
  Active_Contracts INT,
  DTI_Ratio DECIMAL(8,3),
  Delay_Days INT,
  Status VARCHAR(20),
  SIMAH_Status VARCHAR(30),
  Age_group VARCHAR(10)
) CHARACTER SET utf8mb4;

SELECT COUNT(*) AS total_rows FROM bnpl_transactions;

SELECT Status, COUNT(*) AS total
FROM bnpl_transactions
GROUP BY Status;

-- Q1a.What is the overall bad rate?
SELECT ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions;

-- Q1b. Did the bad rate change over time?
SELECT DATE_FORMAT(Purchase_Date, '%Y-%m') AS purchase_month,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY purchase_month
ORDER BY purchase_month;

-- Q2a. Does having more active contracts increase the risk?
SELECT Active_Contracts,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Active_Contracts
ORDER BY Active_Contracts;

-- Q2b. Does the contract effect differ by employment group?
SELECT Employment, Active_Contracts,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Employment, Active_Contracts
ORDER BY Employment, Active_Contracts;

-- Q3. Which employment group has the highest risk?
SELECT Employment,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Employment
ORDER BY bad_rate DESC;

-- Q4. Does income affect risk?
SELECT Income_Range,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Income_Range
ORDER BY bad_rate DESC;

-- Q5. Does age affect risk?
SELECT Age_group,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Age_group
ORDER BY Age_group;

-- Q6. Do Late or Missed rows still have money left to pay?
SELECT Status,
       COUNT(*) AS transactions,
       SUM(Total_Remaining_Balance > 0) AS with_balance,
       SUM(Total_Remaining_Balance) AS total_balance
FROM bnpl_transactions
GROUP BY Status;

-- Q7. Which stores have a higher bad rate (30+ transactions)?
SELECT Store_Name,
       COUNT(*) AS transactions,
       ROUND(AVG(Status <> 'Paid on time') * 100, 1) AS bad_rate
FROM bnpl_transactions
GROUP BY Store_Name
HAVING COUNT(*) >= 30
ORDER BY bad_rate DESC;
