INSERT INTO Farms VALUES
(1,'Finca El Verde','Colombia','Huila',1650),
(2,'Santa Rosa','Ethiopia','Yirgacheffe',1900),
(3,'Valle Dulce','Guatemala','Antigua',1450);

INSERT INTO Lots VALUES
(1001,1,'2025-07-15','Washed',1200.00,11.5,86.50,'Organic'),
(1002,2,'2025-08-05','Natural',800.00,12.0,88.00,'Rainforest Alliance'),
(1003,3,'2025-07-30','Honey',600.00,11.0,84.00,NULL);

INSERT INTO ExportShipments VALUES
(2001,1001,'Andes Exporters','2025-08-01','2025-08-20','CNLU1234567',5.50),
(2002,1002,'Addis Trade Co','2025-08-10','2025-08-28','MSKU9876543',6.20),
(2003,1003,'Guate Exports','2025-08-05','2025-08-24','OOLU5555555',4.80);

INSERT INTO ImportShipments VALUES
(3001,2001,'Global Imports Ltd','2025-08-22',21,7.50),
(3002,2002,'Bean Brokers','2025-08-30',20,8.30),
(3003,2003,'Pacific Importers','2025-08-26',21,6.50);

INSERT INTO RoasterPurchases VALUES
(4001,3001,'Sunrise Roasters','2025-08-25',1000.00,7.80),
(4002,3002,'Craft Roast Co','2025-09-01',700.00,8.60),
(4003,3003,'Happy Bean Roasters','2025-08-28',550.00,6.80);

INSERT INTO RoastedBatches VALUES
(5001,4001,'2025-08-28',920.00,'Medium City'),
(5002,4002,'2025-09-03',640.00,'Light'),
(5003,4003,'2025-08-31',510.00,'Full City');

INSERT INTO Orders VALUES
(6001,5001,'Cafe Mocha','2025-09-05',50.00,18.00,'Delivered'),
(6002,5002,'Retailer X','2025-09-07',200.00,20.00,'Shipped'),
(6003,5003,'Online Store','2025-09-06',100.00,16.00,'Processing');

INSERT INTO QualityTests VALUES
(7001,1001,'2025-07-20',0.50,'Good quality'),
(7002,1002,'2025-08-08',0.20,'Excellent aroma');
