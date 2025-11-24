CREATE DATABASE CoffeeDistribution;
USE CoffeeDistribution;

-- Producers / Farms
CREATE TABLE Farms (
  farm_id INT PRIMARY KEY,
  farm_name VARCHAR(100),
  country VARCHAR(50),
  region VARCHAR(50),
  altitude_m INT
);

-- Lots: processed green coffee lots from farms
CREATE TABLE Lots (
  lot_id INT PRIMARY KEY,
  farm_id INT,
  harvest_date DATE,
  process_method VARCHAR(20),
  weight_kg DECIMAL(10,2),
  moisture_pct DECIMAL(4,2),
  cupping_score DECIMAL(4,2),
  certification VARCHAR(50),
  FOREIGN KEY (farm_id) REFERENCES Farms(farm_id)
);

-- Export shipments (from origin)
CREATE TABLE ExportShipments (
  export_id INT PRIMARY KEY,
  lot_id INT,
  exporter VARCHAR(100),
  departure_date DATE,
  arrival_date DATE,
  container_no VARCHAR(30),
  fob_price_per_kg DECIMAL(10,2),
  FOREIGN KEY (lot_id) REFERENCES Lots(lot_id)
);

-- Import shipments (into destination country)
CREATE TABLE ImportShipments (
  import_id INT PRIMARY KEY,
  export_id INT,
  importer VARCHAR(100),
  clearance_date DATE,
  transit_days INT,
  landed_cost_per_kg DECIMAL(10,2),
  FOREIGN KEY (export_id) REFERENCES ExportShipments(export_id)
);

-- Roaster purchases / inventory
CREATE TABLE RoasterPurchases (
  purchase_id INT PRIMARY KEY,
  import_id INT,
  roaster VARCHAR(100),
  purchase_date DATE,
  qty_kg DECIMAL(10,2),
  price_per_kg DECIMAL(10,2),
  FOREIGN KEY (import_id) REFERENCES ImportShipments(import_id)
);

-- Roasted batches (from green lots)
CREATE TABLE RoastedBatches (
  batch_id INT PRIMARY KEY,
  purchase_id INT,
  roast_date DATE,
  roasted_weight_kg DECIMAL(10,2),
  roast_profile VARCHAR(100),
  FOREIGN KEY (purchase_id) REFERENCES RoasterPurchases(purchase_id)
);

-- Distributor orders (roasted coffee to retailers)
CREATE TABLE Orders (
  order_id INT PRIMARY KEY,
  batch_id INT,
  customer_name VARCHAR(100),
  order_date DATE,
  qty_kg DECIMAL(10,2),
  unit_price_per_kg DECIMAL(10,2),
  status VARCHAR(20),
  FOREIGN KEY (batch_id) REFERENCES RoastedBatches(batch_id)
);

-- Quality tests (for traceability / recalls)
CREATE TABLE QualityTests (
  test_id INT PRIMARY KEY,
  lot_id INT,
  test_date DATE,
  defect_pct DECIMAL(5,2),
  notes TEXT,
  FOREIGN KEY (lot_id) REFERENCES Lots(lot_id)
);



