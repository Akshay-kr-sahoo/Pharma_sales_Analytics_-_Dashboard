SELECT COUNT(*) AS total_records
FROM pharma_sales_product_2015;

SELECT *
FROM pharma_sales_product_2015
LIMIT 10;

SELECT
    MIN(InvoiceDate) AS first_date,
    MAX(InvoiceDate) AS last_date
FROM pharma_sales_product_2015;

SELECT
    InvoiceNo,
    InvoiceDate,
    ProductNo,
    Quantity,
    Unit,
    ProductName,
    PackSize,
    ChemicalName,
    COUNT(*) AS duplicate_count
FROM pharma_sales_product_2015
GROUP BY
    InvoiceNo,
    InvoiceDate,
    ProductNo,
    Quantity,
    Unit,
    ProductName,
    PackSize,
    ChemicalName
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC;

SELECT SUM(duplicate_count - 1) AS duplicate_occurrences
FROM (
    SELECT COUNT(*) AS duplicate_count
    FROM pharma_sales_product_2015
    GROUP BY
        InvoiceNo, InvoiceDate, ProductNo, Quantity,
        Unit, ProductName, PackSize, ChemicalName
    HAVING COUNT(*) > 1
) AS duplicates;

DELETE FROM pharma_sales_product_2015
WHERE (InvoiceNo, InvoiceDate, ProductNo, Quantity,
       Unit, ProductName, PackSize, ChemicalName)
IN (
    SELECT InvoiceNo, InvoiceDate, ProductNo, Quantity,
           Unit, ProductName, PackSize, ChemicalName
    FROM (
        SELECT *,
               ROW_NUMBER() OVER (
                   PARTITION BY
                       InvoiceNo, InvoiceDate, ProductNo, Quantity,
                       Unit, ProductName, PackSize, ChemicalName
                   ORDER BY InvoiceNo
               ) AS rn
        FROM pharma_sales_product_2015
    ) AS ranked
    WHERE rn > 1
);

SELECT COUNT(*) AS remaining_records
FROM pharma_sales_product_2015;

SELECT *
FROM pharma_sales_product_2015
WHERE InvoiceNo IS NULL
   OR InvoiceDate IS NULL
   OR ProductNo IS NULL
   OR Quantity IS NULL;
   
   
SELECT *
FROM pharma_sales_product_2015
WHERE ProductName LIKE '%?%';

SELECT COUNT(*) AS unwanted_records
FROM pharma_sales_product_2015
WHERE ProductName LIKE '%?%';

DELETE FROM pharma_sales_product_2015
WHERE ProductName LIKE '%?%';

SELECT COUNT(*) AS total_records
FROM pharma_sales_product_2015;

SELECT COUNT(*) AS unwanted_records
FROM pharma_sales_product_2015
WHERE ProductName LIKE '%?%';

SELECT COUNT(*) AS missing_records
FROM pharma_sales_product_2015
WHERE ProductName IS NULL
   OR ChemicalName IS NULL
   OR InvoiceDate IS NULL;
   
SELECT
    SUM(Quantity) AS total_quantity_sold
FROM pharma_sales_product_2015;

SELECT
    COUNT(DISTINCT ProductNo) AS total_unique_products
FROM pharma_sales_product_2015;

SELECT
    COUNT(DISTINCT InvoiceNo) AS total_invoices
FROM pharma_sales_product_2015;

SELECT
    ProductNo,
    ProductName,
    ChemicalName,
    SUM(Quantity) AS total_quantity_sold
FROM pharma_sales_product_2015
GROUP BY
    ProductNo,
    ProductName,
    ChemicalName
ORDER BY total_quantity_sold DESC
LIMIT 10;

SELECT
    MONTH(InvoiceDate) AS month_number,
    MONTHNAME(InvoiceDate) AS month_name,
    SUM(Quantity) AS total_quantity_sold,
    COUNT(DISTINCT InvoiceNo) AS total_invoices
FROM pharma_sales_product_2015
GROUP BY
    MONTH(InvoiceDate),
    MONTHNAME(InvoiceDate)
ORDER BY month_number;

SELECT
    MONTHNAME(InvoiceDate) AS month_name,
    SUM(Quantity) AS total_quantity_sold
FROM pharma_sales_product_2015
GROUP BY MONTHNAME(InvoiceDate), MONTH(InvoiceDate)
ORDER BY total_quantity_sold DESC
LIMIT 1;