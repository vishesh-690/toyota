use toyoto;
show tables;
describe cars;
select *from cars;
-- Total cost per vehicle
SELECT VehicleID, SUM(Cost) AS TotalServiceCost
FROM Service
GROUP BY VehicleID;

-- Low inventory parts
SELECT PartName, Quantity
FROM Inventory
WHERE Quantity < 10;

-- Customer service history
SELECT c.Name, s.ServiceDate, s.ServiceType
FROM Customer c
JOIN Service s ON c.car_id = s.car_id;