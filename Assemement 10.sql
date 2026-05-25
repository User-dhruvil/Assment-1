use dhruvil;
select * from mehta 
limit 20

select `Order ID`,`Order Date`,`Sales` as total_sales,`Profit` from mehta ;

select * from mehta
where Sales > 5000

select * from mehta
order by Profit desc 
limit 10

-- Section C: Mini Project
SELECT
    `Product Name`,
    `Category`,
    `Region`,
    `Sales`,
    `Discount`,
    `Profit`
FROM mehta
WHERE Discount > 0.30
AND Profit < 0;

SELECT *
FROM mehta 
WHERE Category='Furniture'
AND Discount >0.20
AND Profit <0;

SELECT
`Product Name`,
`Sales`,
`Profit`
FROM mehta
WHERE Sales >500
AND Profit <50;

SELECT
    `Region`,
    ROUND(SUM(Sales),2) AS Total_Sales,
    ROUND(SUM(Profit),2) AS Total_Profit,

    ROUND(AVG(Discount)*100,2)
    AS Avg_Discount_Percentage,

    ROUND(
    (SUM(Profit)/SUM(Sales))*100,
    2)
    AS Profit_Margin_Percentage

FROM mehta
GROUP BY Region
ORDER BY Profit_Margin_Percentage ASC;

SELECT
    `Category`,
    `Sub-Category`,
    COUNT(*) AS Loss_Transactions,
    ROUND(SUM(Profit),2) AS Total_Loss
FROM mehta
WHERE Profit <0
GROUP BY `Category`,`Sub-Category`
ORDER BY Total_Loss;

SELECT
CASE
    WHEN Discount=0 THEN 'No Discount'
    WHEN Discount<=0.2 THEN 'Low Discount'
    WHEN Discount<=0.5 THEN 'Medium Discount'
    ELSE 'High Discount'
END AS Discount_Category,

COUNT(*) Total_Orders,
ROUND(AVG(Profit),2)
AS Avg_Profit

FROM mehta
GROUP BY Discount_Category
ORDER BY Avg_Profit;



