USE AgroMarketDB;

-- Verify all six tables
SHOW TABLES;

-- Verify sample record counts
SELECT 'Farm' AS TableName, COUNT(*) AS TotalRows FROM Farm
UNION ALL
SELECT 'Buyer', COUNT(*) FROM Buyer
UNION ALL
SELECT 'Produce', COUNT(*) FROM Produce
UNION ALL
SELECT 'Order', COUNT(*) FROM `Order`
UNION ALL
SELECT 'OrderItem', COUNT(*) FROM OrderItem
UNION ALL
SELECT 'DeliveryRoute', COUNT(*) FROM DeliveryRoute;

-- CONSTRAINT TESTING

-- Test 1: Primary Key Constraint
-- Expected Error: 1062 - Duplicate entry
-- Result: PASSED

-- INSERT INTO Farm (FarmID, FarmName)
-- VALUES (1, 'Test Farm');


-- Test 2: Foreign Key Constraint
-- Expected Error: 1452 - Foreign key violation
-- Result: PASSED

-- INSERT INTO Produce (FarmID, CropName, QuantityKg)
-- VALUES (999, 'Tomato', 100);


-- Test 3: CHECK Constraint
-- Expected Error: 3819 - Check constraint violated
-- Result: PASSED

-- INSERT INTO OrderItem (OrderID, ProduceID, QuantityKg)
-- VALUES (1, 1, -10);