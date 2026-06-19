-- Total revenue by brand
CREATE VIEW Tot_Brand_Revenue
AS
SELECT Brand,SUM(Revenue) AS Total_Revenue
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY Brand

GO 

Select * 
FROM  Tot_Brand_Revenue
ORDER BY Total_Revenue desc
GO 

-- Average rating by brand
CREATE VIEW Avg_Brand_Rating
AS 
SELECT Brand,AVG(Rating) AS Average_Rating
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY Brand

GO

Select *,
RANK() OVER(ORDER BY Average_Rating desc) AS RatingRank
FROM  dbo.Avg_Brand_Rating


GO
-- Average rating by operating system
CREATE VIEW Avg_OS_Rating
AS 
SELECT OS,AVG(Rating) AS Average_Rating
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY OS

GO

Select *, DENSE_RANK() OVER(ORDER BY Average_Rating desc) AS Dense_avgrating_rank
From Avg_OS_Rating


GO
-- Total revenue per Operating System
CREATE VIEW Tot_OS_Revenue
AS 
SELECT OS,SUM(Revenue) AS Total_Revenue
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY OS

GO

SELECT *,
NTILE(3) OVER(ORDER BY Total_Revenue desc) as buckets
FROM dbo.Tot_OS_Revenue


SELECT * FROM New1.dbo.LaptopInfo

GO
-- Total revenue per CPU type
CREATE VIEW Tot_CPU_Revenue
AS 
SELECT CPU,SUM(Revenue) AS Total_Revenue
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY CPU

GO

Select *,
FIRST_VALUE(CPU) OVER(ORDER BY Total_Revenue desc range between unbounded preceding and unbounded following) AS most_exp_CPU
FROM Tot_CPU_Revenue
ORDER BY Total_Revenue desc


GO

--Total revenue per RAM storage
CREATE VIEW Tot_RAM_Revenue
AS 
SELECT RAM,SUM(Revenue) AS Total_Revenue
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY RAM

GO
SELECT * FROM Tot_RAM_Revenue
ORDER BY Total_Revenue desc

GO

-- Total revenue by Model
CREATE VIEW Tot_Model_Revenue
AS 
SELECT Model,SUM(Revenue) AS Total_Revenue
FROM NEW1.dbo.SalesInfo S INNER JOIN NEW1.dbo.LaptopInfo L
ON S.LaptopID = L.LaptopID
GROUP BY Model

GO

SELECT *,
RANK() OVER(ORDER BY Total_Revenue desc) AS Revenue_Rank
FROM Tot_Model_Revenue

