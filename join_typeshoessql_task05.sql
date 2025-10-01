
CREATE TABLE Shoes_Inventory (
    shoe_sku VARCHAR(15) PRIMARY KEY,
    shoe_name VARCHAR(100) NOT NULL,
    price DECIMAL(8, 2)
);


INSERT INTO Shoes_Inventory VALUES
('RUN-001-BL', 'Lightweight Runner', 99.99),
('CSL-002-WH', 'Classic Leather Sneaker', 75.00),
('BOS-003-BK', 'Black Business Oxford', 120.00),
('SND-004-RD', 'Sport Sandals', 45.50),
('HTK-005-GR', 'Waterproof Hiking Boot', 149.99),
('PMP-006-NU', 'Nude Stiletto Pump', 85.00);    

SELECT * FROM Shoes_Inventory;


CREATE TABLE Suppliers (
    supplier_id CHAR(5) PRIMARY KEY,
    supplier_name VARCHAR(100) NOT NULL,
    shoe_sku VARCHAR(15) -- Foreign Key reference to the inventory
);


INSERT INTO Suppliers VALUES
('SUPA', 'Athletic Gear Corp', 'RUN-001-BL'),
('SUPB', 'Urban Footwear LLC', 'CSL-002-WH'),
('SUPC', 'Outdoor Adventures', 'HTK-005-GR'),
('SUPD', 'Beach Comfort Inc', 'SND-004-RD'),
('SUPE', 'Luxury Footwear Co', 'CSL-002-WH'), 
('SUPF', 'Dropped Line Inc', 'XXX-999-XX'), 
('SUPG', 'New Vendor', NULL);                

SELECT * FROM Suppliers;


-- INNER JOIN
SELECT
    i.shoe_name,
    s.supplier_name
FROM Shoes_Inventory AS i
INNER JOIN Suppliers AS s
ON i.shoe_sku = s.shoe_sku;

-- LEFT JOIN
SELECT
    i.shoe_name,
    i.price,
    s.supplier_name
FROM Shoes_Inventory AS i
LEFT JOIN Suppliers AS s
ON i.shoe_sku = s.shoe_sku;

-- RIGHT JOIN
SELECT
    i.shoe_name,
    s.supplier_name,
    s.supplier_id
FROM Shoes_Inventory AS i
RIGHT JOIN Suppliers AS s
ON i.shoe_sku = s.shoe_sku;

-- FULL JOIN
SELECT
    i.shoe_name,
    s.supplier_name,
    s.shoe_sku
FROM Shoes_Inventory AS i
FULL JOIN Suppliers AS s
ON i.shoe_sku = s.shoe_sku;