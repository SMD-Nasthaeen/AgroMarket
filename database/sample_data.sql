USE AgroMarketDB;

START TRANSACTION;

INSERT INTO Farm (FarmID, FarmName, Region, OwnerName)
VALUES
(1, 'Green Valley Farm', 'Coimbatore', 'Ramesh'),
(2, 'Sunrise Farm', 'Erode', 'Suresh'),
(3, 'Golden Harvest', 'Salem', 'Kumar'),
(4, 'Fresh Fields', 'Madurai', 'Arun'),
(5, 'Organic Acres', 'Thanjavur', 'Ravi'),
(6, 'Nature Farm', 'Trichy', 'Karthik'),
(7, 'Happy Harvest', 'Dindigul', 'Mani'),
(8, 'Agro Green', 'Tirunelveli', 'Rahman'),
(9, 'Royal Farm', 'Namakkal', 'Prakash'),
(10, 'Eco Fields', 'Theni', 'Bala');

INSERT INTO Buyer (BuyerID, BusinessName, ContactEmail, City)
VALUES
(1, 'Fresh Mart', 'buyer1@example.com', 'Chennai'),
(2, 'Agro Traders', 'buyer2@example.com', 'Coimbatore'),
(3, 'Green Basket', 'buyer3@example.com', 'Madurai'),
(4, 'Daily Fresh', 'buyer4@example.com', 'Salem'),
(5, 'Farm Direct', 'buyer5@example.com', 'Erode'),
(6, 'City Wholesale', 'buyer6@example.com', 'Trichy'),
(7, 'Organic Hub', 'buyer7@example.com', 'Theni'),
(8, 'Fresh Choice', 'buyer8@example.com', 'Dindigul'),
(9, 'Food Connect', 'buyer9@example.com', 'Namakkal'),
(10, 'Agro Supply', 'buyer10@example.com', 'Chennai');

INSERT INTO Produce
(ProduceID, FarmID, CropName, QuantityKg,
 PricePerKg, HarvestDate, BestBeforeDate)
SELECT
    (f.FarmID - 1) * 5 + c.CropID,
    f.FarmID,
    c.CropName,
    500 + f.FarmID * 10,
    c.Price,
    CURDATE() - INTERVAL 2 DAY,
    DATE_ADD(CURDATE(), INTERVAL c.ExpiryDays DAY)
FROM Farm f
CROSS JOIN (
    SELECT 1 AS CropID, 'Tomato' AS CropName,
           30 AS Price, 3 AS ExpiryDays
    UNION ALL SELECT 2, 'Potato', 40, 20
    UNION ALL SELECT 3, 'Onion', 35, 30
    UNION ALL SELECT 4, 'Carrot', 50, 7
    UNION ALL SELECT 5, 'Rice', 60, 180
) c;

INSERT INTO `Order`
(OrderID, BuyerID, OrderDate, Status, TotalAmount)
SELECT
    (b.BuyerID - 1) * 5 + n.Num,
    b.BuyerID,
    CURDATE(),
    'Placed',
    0
FROM Buyer b
CROSS JOIN (
    SELECT 1 AS Num
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
    UNION ALL SELECT 5
) n;

INSERT INTO OrderItem
(OrderID, ProduceID, QuantityKg)
SELECT
    o.OrderID,
    MOD(o.OrderID - 1 + n.Num, 50) + 1,
    10 + n.Num * 5
FROM `Order` o
CROSS JOIN (
    SELECT 0 AS Num
    UNION ALL SELECT 1
    UNION ALL SELECT 2
    UNION ALL SELECT 3
) n;

UPDATE `Order` o
JOIN (
    SELECT oi.OrderID,
           SUM(oi.QuantityKg * p.PricePerKg) AS Total
    FROM OrderItem oi
    JOIN Produce p ON oi.ProduceID = p.ProduceID
    GROUP BY oi.OrderID
) t ON o.OrderID = t.OrderID
SET o.TotalAmount = t.Total
WHERE o.OrderID BETWEEN 1 AND 50;

INSERT INTO DeliveryRoute
(FarmID, BuyerID, DistanceKm, EstimatedHours)
VALUES
(1, 1, 500, 9),
(2, 2, 100, 2),
(3, 3, 230, 5),
(4, 4, 230, 5),
(5, 5, 220, 4.5),
(6, 6, 25, 0.5),
(7, 7, 80, 2),
(8, 8, 250, 5),
(9, 9, 20, 0.5),
(10, 10, 500, 10);

COMMIT;