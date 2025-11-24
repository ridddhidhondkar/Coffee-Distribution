SELECT f.country, SUM(l.weight_kg) AS total_kg
FROM Lots l JOIN Farms f ON l.farm_id = f.farm_id
GROUP BY f.country;

SELECT l.lot_id, f.farm_name, e.exporter, i.importer, r.roaster, rb.batch_id, o.customer_name, o.qty_kg
FROM Lots l
JOIN Farms f ON l.farm_id=f.farm_id
LEFT JOIN ExportShipments e ON l.lot_id=e.lot_id
LEFT JOIN ImportShipments i ON e.export_id = i.export_id
LEFT JOIN RoasterPurchases rcp ON i.import_id = rcp.import_id
LEFT JOIN RoastedBatches rb ON rcp.purchase_id = rb.purchase_id
LEFT JOIN Orders o ON rb.batch_id = o.batch_id
WHERE l.lot_id = 1002;

SELECT exporter, AVG(DATEDIFF(arrival_date, departure_date)) AS avg_transit_days
FROM ExportShipments
GROUP BY exporter;

SELECT lot_id, cupping_score, certification, weight_kg
FROM Lots
WHERE cupping_score >= 87
ORDER BY cupping_score DESC;
