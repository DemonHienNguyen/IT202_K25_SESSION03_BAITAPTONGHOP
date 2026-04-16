CREATE DATABASE `BAITAPTONGHOP`;
USE `BAITAPTONGHOP`;

CREATE TABLE `Product`(
	`Product_Id`  CHAR(3) PRIMARY KEY,
    `Product_Name` VARCHAR(100) NOT NULL,
    `Product_Size` ENUM('M','L','XL'),
    `Product_Price` DECIMAL(10,2)
);

INSERT INTO `Product`
VALUES
	('P01', 'Áo sơ mi trắng', 'L', 250000),
    ('P02', 'Quần Jean xanh', 'M', 450000),
    ('P03', 'Áo thun Basic', 'XL', 150000),
    ('P04', 'Áo hoodie', NULL, -200000);
    
-- DELETE FROM `Product`;

UPDATE `product`
SET `Product_Price` = 400000
WHERE `Product_Id` = 'P02';

UPDATE `product`
SET `Product_Price` = `Product_Price` * 1.1;

-- UPDATE `product`
-- SET 
-- 	`Product_Price` = CASE
-- 		WHEN `Product_Id` <> 'P02' THEN `Product_Price` * 0.9
-- END;

DELETE FROM `product`
WHERE `Product_Id` = 'P03';

SELECT * FROM `product`;

SELECT `Product_Name`, `Product_Size` FROM `product`;

SELECT * FROM `product`
WHERE `Product_Price` > 300000;
 


