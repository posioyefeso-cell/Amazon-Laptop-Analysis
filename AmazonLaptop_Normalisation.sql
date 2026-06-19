-- Change datatype for the colour column
SELECT *
FROM NEW1.dbo.laptops
ALTER TABLE NEW1.dbo.LaptopInfo
ALTER COLUMN Colour VARCHAR(100)
GO

-- Update LaptopInfo table to add rating using INNER JOIN
UPDATE L
Set L.Rating = la.rating 
FROM NEW1.dbo.LaptopInfo AS L
INNER JOIN New1.dbo.laptops AS la
ON L.LaptopID = la.LaptopID

SELECT *
FROM NEW1.dbo.LaptopInfo

-- Insert values from original dataset into SalesInfo
INSERT INTO NEW1.dbo.SalesInfo(LaptopID,Price,Total_Sales,Available_Stock)
SELECT DISTINCT LaptopID,Price,Total_Sales,Available_Stock
FROM New1.dbo.laptops

SELECT *
FROM New1.dbo.SalesInfo


