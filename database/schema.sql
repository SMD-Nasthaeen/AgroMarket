CREATE DATABASE IF NOT EXISTS AgroMarketDB;

USE AgroMarketDB;

CREATE TABLE Farm (
    FarmID INT AUTO_INCREMENT PRIMARY KEY,
    FarmName VARCHAR(100),
    Region VARCHAR(50),
    OwnerName VARCHAR(100)
);

CREATE TABLE Buyer (
    BuyerID INT AUTO_INCREMENT PRIMARY KEY,
    BusinessName VARCHAR(100),
    ContactEmail VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Produce (
    ProduceID INT AUTO_INCREMENT PRIMARY KEY,
    FarmID INT NOT NULL,
    CropName VARCHAR(80),
    QuantityKg DECIMAL(10,2) CHECK (QuantityKg >= 0),
    PricePerKg DECIMAL(10,2),
    HarvestDate DATE,
    BestBeforeDate DATE,
    FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

CREATE TABLE `Order` (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    BuyerID INT NOT NULL,
    OrderDate DATE,
    Status VARCHAR(20) DEFAULT 'Placed',
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID)
);

CREATE TABLE OrderItem (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    ProduceID INT NOT NULL,
    QuantityKg DECIMAL(10,2) CHECK (QuantityKg > 0),
    FOREIGN KEY (OrderID) REFERENCES `Order`(OrderID),
    FOREIGN KEY (ProduceID) REFERENCES Produce(ProduceID)
);

CREATE TABLE DeliveryRoute (
    RouteID INT AUTO_INCREMENT PRIMARY KEY,
    FarmID INT NOT NULL,
    BuyerID INT NOT NULL,
    DistanceKm DECIMAL(8,2),
    EstimatedHours DECIMAL(5,2),
    FOREIGN KEY (FarmID) REFERENCES Farm(FarmID),
    FOREIGN KEY (BuyerID) REFERENCES Buyer(BuyerID)
);