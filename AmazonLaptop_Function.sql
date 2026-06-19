-- Calculate revenue using functions
CREATE FUNCTION CalculateRevenu(@Price MONEY,@Total_Sales FLOAT)
RETURNS FLOAT
AS 
BEGIN
RETURN(Select @Price * @Total_Sales)
END
GO

--Select function, storing it as 'Revenue'
Select LaptopID,dbo.CalculateRevenu(Price,Total_Sales) AS Revenue
FROM NEW1.dbo.SalesInfo

ORDER BY Revenue asc

GO
-- Stored revenue in the SalesInfo table
ALTER TABLE NEW1.dbo.SalesInfo
ADD Revenue float
UPDATE NEW1.dbo.SalesInfo
Set Revenue = dbo.CalculateRevenu(Price,Total_Sales)

GO

-- Check for Dell laptops with Core i7 CPU
USE New1
Select *
FROM LaptopInfo
WHERE Brand = 'Dell' AND CPU = 'Core i7'

-- Check for Hp laptops with Core i7 CPU
USE New1
Select *
FROM LaptopInfo
WHERE Brand = 'HP' AND CPU = 'Core i7'

-- Check for Hp laptops with 16GB RAM and Corei7 CPU
USE New1
Select* 
FROM LaptopInfo
WHERE Brand = 'HP' AND RAM = '16 GB' AND CPU = 'Core i7'

-- Check for Dell laptops with 16GB RAM and Corei7 CPU
USE New1
Select* 
FROM LaptopInfo
WHERE Brand = 'Dell' AND RAM = '16 GB' AND CPU = 'Core i7'
