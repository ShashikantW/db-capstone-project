-- =====================================================================
-- Little Lemon Database Capstone Project (LittleLemonDB)
-- Generated directly from LittleLemon_data.xlsx columns
-- =====================================================================

DROP DATABASE IF EXISTS `LittleLemonDB`;
CREATE DATABASE `LittleLemonDB` DEFAULT CHARACTER SET utf8mb4;
USE `LittleLemonDB`;

-- ---------------------------------------------------------------------
-- Table: Customers
-- ---------------------------------------------------------------------
CREATE TABLE `Customers` (
  `CustomerID` VARCHAR(20) NOT NULL,
  `CustomerName` VARCHAR(100) NOT NULL,
  `City` VARCHAR(100) NULL,
  `Country` VARCHAR(100) NULL,
  `PostalCode` VARCHAR(20) NULL,
  `CountryCode` VARCHAR(10) NULL,
  PRIMARY KEY (`CustomerID`)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table: MenuItems
-- ---------------------------------------------------------------------
CREATE TABLE `MenuItems` (
  `MenuItemsID` INT NOT NULL AUTO_INCREMENT,
  `CourseName` VARCHAR(100) NULL,
  `StarterName` VARCHAR(100) NULL,
  `DesertName` VARCHAR(100) NULL,
  `Drink` VARCHAR(100) NULL,
  `Sides` VARCHAR(100) NULL,
  PRIMARY KEY (`MenuItemsID`)
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table: Menus
-- ---------------------------------------------------------------------
CREATE TABLE `Menus` (
  `MenuID` INT NOT NULL AUTO_INCREMENT,
  `CuisineName` VARCHAR(100) NOT NULL,
  `MenuItemsID` INT NOT NULL,
  PRIMARY KEY (`MenuID`),
  CONSTRAINT `fk_Menus_MenuItems` FOREIGN KEY (`MenuItemsID`)
    REFERENCES `MenuItems` (`MenuItemsID`) ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table: Bookings
-- ---------------------------------------------------------------------
CREATE TABLE `Bookings` (
  `BookingID` INT NOT NULL AUTO_INCREMENT,
  `BookingDate` DATE NOT NULL,
  `TableNumber` INT NOT NULL,
  `CustomerID` VARCHAR(20) NOT NULL,
  PRIMARY KEY (`BookingID`),
  CONSTRAINT `fk_Bookings_Customers` FOREIGN KEY (`CustomerID`)
    REFERENCES `Customers` (`CustomerID`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Table: Orders
-- ---------------------------------------------------------------------
CREATE TABLE `Orders` (
  `RowNumber` INT NOT NULL,
  `OrderID` VARCHAR(20) NOT NULL,
  `OrderDate` DATE NOT NULL,
  `DeliveryDate` DATE NULL,
  `CustomerID` VARCHAR(20) NOT NULL,
  `MenuID` INT NOT NULL,
  `Cost` DECIMAL(10,2) NOT NULL,
  `Sales` DECIMAL(10,2) NOT NULL,
  `Quantity` INT NOT NULL,
  `Discount` DECIMAL(6,2) NOT NULL DEFAULT 0.00,
  `DeliveryCost` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`RowNumber`),
  CONSTRAINT `fk_Orders_Customers` FOREIGN KEY (`CustomerID`)
    REFERENCES `Customers` (`CustomerID`) ON UPDATE CASCADE,
  CONSTRAINT `fk_Orders_Menus` FOREIGN KEY (`MenuID`)
    REFERENCES `Menus` (`MenuID`) ON UPDATE CASCADE
) ENGINE=InnoDB;

-- ---------------------------------------------------------------------
-- Sample Data (first 5 rows from LittleLemon_data.xlsx)
-- ---------------------------------------------------------------------
INSERT IGNORE INTO `Customers` VALUES ('72-055-7985', 'Laney Fadden', 'Daruoyan', 'China', '993-0031', 'CN');
INSERT IGNORE INTO `Customers` VALUES ('65-353-0657', 'Giacopo Bramich', 'Ongjin', 'North Korea', '216282', 'KP');
INSERT IGNORE INTO `Customers` VALUES ('90-876-6799', 'Lia Bonar', 'Quince Mil', 'Peru', '663246', 'PE');
INSERT IGNORE INTO `Customers` VALUES ('73-873-4827', 'Merrill Baudon', 'Susaki', 'Japan', '987-0352', 'JP');
INSERT IGNORE INTO `Customers` VALUES ('80-927-5246', 'Tasia Fautly', 'Tobruk', 'Libya', '351 01', 'LY');
INSERT INTO `MenuItems` VALUES (1, 'Greek salad', 'Olives', 'Greek yoghurt', 'Athens White wine', 'Tapas');
INSERT INTO `Menus` VALUES (1, 'Greek', 1);
INSERT INTO `MenuItems` VALUES (2, 'Bean soup', 'Flatbread', 'Ice cream', 'Corfu Red Wine', 'Potato salad');
INSERT INTO `Menus` VALUES (2, 'Italian', 2);
INSERT INTO `MenuItems` VALUES (3, 'Pizza', 'Minestrone', 'Cheesecake', 'Italian Coffee', 'Bruschetta');
INSERT INTO `Menus` VALUES (3, 'Italian', 3);
INSERT INTO `MenuItems` VALUES (4, 'Carbonara', 'Tomato bread', 'Affogato', 'Roma Red wine', 'Focaccia');
INSERT INTO `Menus` VALUES (4, 'Turkish', 4);
INSERT INTO `MenuItems` VALUES (5, 'Kabasa', 'Falafel', 'Turkish yoghurt', 'Ankara White Wine', 'Meatballs');
INSERT INTO `Menus` VALUES (5, 'Greek', 5);

INSERT INTO `Bookings` (`BookingID`, `BookingDate`, `TableNumber`, `CustomerID`) VALUES
  (1, '2022-10-10', 5, '72-055-7985'),
  (2, '2022-11-12', 3, '65-353-0657'),
  (3, '2022-10-11', 2, '90-876-6799'),
  (4, '2022-10-13', 2, '73-873-4827');

INSERT INTO `Orders` VALUES (1, '54-366-6861', '2020-06-15', '2020-03-26', '72-055-7985', 1, 125.00, 187.50, 2, 20.00, 60.51);
INSERT INTO `Orders` VALUES (2, '63-761-3686', '2020-08-25', '2020-07-17', '65-353-0657', 2, 235.00, 352.50, 1, 15.00, 96.75);
INSERT INTO `Orders` VALUES (3, '65-351-6434', '2021-08-17', '2020-04-24', '90-876-6799', 3, 75.00, 112.50, 3, 10.52, 36.37);
INSERT INTO `Orders` VALUES (4, '36-917-2834', '2021-08-14', '2020-04-13', '73-873-4827', 4, 220.00, 330.00, 3, 11.23, 5.49);
INSERT INTO `Orders` VALUES (5, '86-114-9232', '2020-12-20', '2021-02-02', '80-927-5246', 5, 320.00, 480.00, 2, 51.05, 63.64);

-- ---------------------------------------------------------------------
-- Stored Procedures (All 5 Required Capstone Procedures)
-- ---------------------------------------------------------------------
DELIMITER //

-- 1. GetMaxQuantity()
DROP PROCEDURE IF EXISTS `GetMaxQuantity` //
CREATE PROCEDURE `GetMaxQuantity`()
BEGIN
    SELECT MAX(Quantity) AS `Max Quantity in Order` FROM `Orders`;
END //

-- 2. ManageBooking() (Check booking availability / transaction)
DROP PROCEDURE IF EXISTS `ManageBooking` //
CREATE PROCEDURE `ManageBooking`(IN booking_date DATE, IN table_no INT)
BEGIN
    DECLARE table_status VARCHAR(50);
    START TRANSACTION;
    IF EXISTS (
        SELECT 1 FROM `Bookings`
        WHERE `BookingDate` = booking_date AND `TableNumber` = table_no
    ) THEN
        SET table_status = CONCAT('Table ', table_no, ' is already booked on ', booking_date);
        ROLLBACK;
    ELSE
        SET table_status = CONCAT('Table ', table_no, ' is available on ', booking_date);
        COMMIT;
    END IF;
    SELECT table_status AS `Booking Status`;
END //

-- 3. AddBooking()
DROP PROCEDURE IF EXISTS `AddBooking` //
CREATE PROCEDURE `AddBooking`(
    IN booking_id INT,
    IN customer_id VARCHAR(20),
    IN booking_date DATE,
    IN table_no INT
)
BEGIN
    INSERT INTO `Bookings` (`BookingID`, `CustomerID`, `BookingDate`, `TableNumber`)
    VALUES (booking_id, customer_id, booking_date, table_no);
    SELECT 'New booking added' AS `Confirmation`;
END //

-- 4. UpdateBooking()
DROP PROCEDURE IF EXISTS `UpdateBooking` //
CREATE PROCEDURE `UpdateBooking`(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE `Bookings`
    SET `BookingDate` = booking_date
    WHERE `BookingID` = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' updated') AS `Confirmation`;
END //

-- 5. CancelBooking()
DROP PROCEDURE IF EXISTS `CancelBooking` //
CREATE PROCEDURE `CancelBooking`(IN booking_id INT)
BEGIN
    DELETE FROM `Bookings` WHERE `BookingID` = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS `Confirmation`;
END //

DELIMITER ;