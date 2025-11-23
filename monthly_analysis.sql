SELECT
    -- Use STRFTIME (SQLite equivalent of EXTRACT) to get Year and Month (YYYY-MM).
    STRFTIME('%Y-%m', "InvoiceDate") AS month_year,

    -- Calculate total revenue (SUM of Quantity * UnitPrice).
    SUM(Quantity * UnitPrice) AS TotalRevenue,

    -- Calculate order volume (COUNT of distinct InvoiceNo).
    COUNT(DISTINCT InvoiceNo) AS OrderVolume
FROM
    retail_data
GROUP BY
    month_year
ORDER BY
    month_year;