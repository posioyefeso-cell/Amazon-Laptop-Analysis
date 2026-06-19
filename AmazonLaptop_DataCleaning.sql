-- Standardise brand names 
UPDATE New1.dbo.LaptopInfo
SET Brand = 'Dell'
WHERE Brand = 'DELL'
-- Standardise unknown values for accurate calculations
UPDATE New1.dbo.LaptopInfo
SET CPU = NULL
WHERE CPU = 'Unknown'