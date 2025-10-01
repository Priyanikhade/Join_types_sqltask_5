
CREATE TABLE Skincare_Products (
    product_id VARCHAR(10) PRIMARY KEY, 
    product_name VARCHAR(100) NOT NULL,
    product_category VARCHAR(50) 
);


INSERT INTO Skincare_Products VALUES
('CLEAN-001', 'Gentle Foaming Cleanser', 'Cleanser'),
('TONE-002', 'Hydrating Rose Toner', 'Toner'),        
('SERUM-003', 'Vitamin C Brightening Serum', 'Serum'),
('MOIST-004', 'Barrier Repair Cream', 'Moisturizer'),
('SUN-005', 'Mineral SPF 50', 'Sunscreen'),           
('MASK-006', 'Charcoal Detox Mask', 'Mask'),           
('EYE-007', 'Revitalizing Eye Gel', 'Eye Care'),
('ACID-008', 'AHA/BHA Exfoliant', 'Exfoliant');       

SELECT * FROM Skincare_Products;


CREATE TABLE Product_Reviews (
    review_id INT PRIMARY KEY,
    reviewer_name VARCHAR(50),
    product_id VARCHAR(10),
    rating INT 
);


INSERT INTO Product_Reviews VALUES
(101, 'Alex', 'CLEAN-001', 5),
(102, 'Ben', 'SERUM-003', 4),
(103, 'Cathy', 'MOIST-004', 5),
(104, 'David', 'SERUM-003', 5), 
(107, 'Gary', 'EYE-007', 5),
(109, 'Ian', 'X-DELETED', 1),
(110, 'Jess', NULL, 2);      

SELECT * FROM Product_Reviews;



-- INNER JOIN
SELECT
    p.product_name,
    r.review_id,
    r.rating
FROM Skincare_Products AS p
INNER JOIN Product_Reviews AS r
ON p.product_id = r.product_id;

-- LEFT JOIN
SELECT
    p.product_name,
    r.review_id,
    r.reviewer_name
FROM Skincare_Products AS p
LEFT JOIN Product_Reviews AS r
ON p.product_id = r.product_id;

-- RIGHT JOIN
 SELECT p.product_name,
    r.review_id,
    r.reviewer_name
FROM Skincare_Products AS p
RIGHT JOIN Product_Reviews AS r
ON p.product_id = r.product_id;

-- FULL JOIN
SELECT
    p.product_name,
    r.review_id,
    r.reviewer_name
FROM Skincare_Products AS p
FULL JOIN Product_Reviews AS r
ON p.product_id = r.product_id;