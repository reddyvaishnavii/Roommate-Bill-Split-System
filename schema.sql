-- ============================================
-- ROOMMATE SPLIT BILL SYSTEM - DATABASE SCHEMA
-- Complete SQL File with DDL, DML, Triggers, Procedures, Functions, and Queries
-- ============================================

DROP DATABASE IF EXISTS Billdb;
CREATE DATABASE Billdb;
USE Billdb;

-- ============================================
-- DDL COMMANDS - TABLE CREATION
-- ============================================

CREATE TABLE Room (
  Room_id INT NOT NULL AUTO_INCREMENT,
  Room_no VARCHAR(10) NOT NULL,
  Capacity INT NOT NULL,
  Base_rent DECIMAL(10,2),
  Street VARCHAR(50),
  City VARCHAR(50),
  State VARCHAR(50),
  Zipcode VARCHAR(10),
  Facilities VARCHAR(100),
  PRIMARY KEY (Room_id)
);

CREATE TABLE Lease (
  Lease_id INT NOT NULL AUTO_INCREMENT,
  Start_date DATE NOT NULL,
  End_date DATE NOT NULL,
  Deposit_amount DECIMAL(10,2),
  Total_rent DECIMAL(10,2),
  Status VARCHAR(20),
  Room_id INT,
  PRIMARY KEY (Lease_id),
  FOREIGN KEY (Room_id) REFERENCES Room(Room_id)
);

CREATE TABLE Roommate (
  Roommate_id INT NOT NULL AUTO_INCREMENT,
  First_name VARCHAR(30) NOT NULL,
  Last_name VARCHAR(30),
  Email_id VARCHAR(50),
  Phone_no VARCHAR(15),
  Joined_at DATE,
  DOB DATE,
  Room_id INT,
  Lease_id INT,
  PRIMARY KEY (Roommate_id),
  FOREIGN KEY (Room_id) REFERENCES Room(Room_id)
);

CREATE TABLE Bill (
  Bill_id INT NOT NULL AUTO_INCREMENT,
  Bill_type VARCHAR(20),
  Bill_date DATE,
  Total_amount DECIMAL(10,2),
  Status VARCHAR(20),
  Room_id INT,
  PRIMARY KEY (Bill_id),
  FOREIGN KEY (Room_id) REFERENCES Room(Room_id)
);

CREATE TABLE Payment (
  Payment_id INT NOT NULL AUTO_INCREMENT,
  Amount_paid DECIMAL(10,2),
  Method_of_payment VARCHAR(20),
  Paid_at DATE,
  Roommate_id INT,
  TransactionRef VARCHAR(20),
  Bill_id INT,
  PRIMARY KEY (Payment_id),
  FOREIGN KEY (Roommate_id) REFERENCES Roommate(Roommate_id),
  FOREIGN KEY (Bill_id) REFERENCES Bill(Bill_id)
);

CREATE TABLE SplitDetail (
  Split_id INT NOT NULL AUTO_INCREMENT,
  Split_type VARCHAR(20),
  Computed_share DECIMAL(10,2),
  Share DECIMAL(10,2),
  Date_assigned DATE,
  Status VARCHAR(20),
  Bill_id INT,
  Roommate_id INT,
  PRIMARY KEY (Split_id),
  FOREIGN KEY (Bill_id) REFERENCES Bill(Bill_id),
  FOREIGN KEY (Roommate_id) REFERENCES Roommate(Roommate_id)
);

CREATE TABLE Roommate_Phone_No (
  Roommate_ID INT NOT NULL,
  Phone_No VARCHAR(15),
  PRIMARY KEY (Roommate_ID, Phone_No),
  FOREIGN KEY (Roommate_ID) REFERENCES Roommate(Roommate_ID)
);

CREATE TABLE Room_Facilities (
  Room_ID INT NOT NULL,
  Facilities VARCHAR(50),
  PRIMARY KEY (Room_ID, Facilities),
  FOREIGN KEY (Room_ID) REFERENCES Room(Room_ID)
);

CREATE TABLE Sign (
  Roommate_ID INT NOT NULL,
  Lease_ID INT NOT NULL,
  SignDate DATE,
  PRIMARY KEY (Roommate_ID, Lease_ID),
  FOREIGN KEY (Roommate_ID) REFERENCES Roommate(Roommate_ID),
  FOREIGN KEY (Lease_ID) REFERENCES Lease(Lease_ID)
);

CREATE TABLE Makes (
  Roommate_ID INT NOT NULL,
  Payment_ID INT NOT NULL,
  PRIMARY KEY (Roommate_ID, Payment_ID),
  FOREIGN KEY (Roommate_ID) REFERENCES Roommate(Roommate_ID),
  FOREIGN KEY (Payment_ID) REFERENCES Payment(Payment_ID)
);

-- ============================================
-- DML COMMANDS - SAMPLE DATA INSERTION
-- ============================================

INSERT INTO Room (Room_id, Room_no, Capacity, Base_rent, Street, City, State, Zipcode, Facilities) VALUES
(101,'A-101',2,1200.00,'12 Maple St','Boston','MA','02115','AC, WiFi'),
(102,'A-102',3,1500.00,'45 Pine Ave','Boston','MA','02115','Heater, Balcony'),
(103,'B-201',1,900.00,'78 Oak Dr','Cambridge','MA','02139','WiFi');

INSERT INTO Lease (Lease_id, Start_date, End_date, Deposit_amount, Total_rent, Status, Room_id) VALUES
(1,'2025-01-01','2025-12-31',1000.00,14400.00,'Active',101),
(2,'2025-02-01','2025-12-31',1500.00,16500.00,'Active',102),
(3,'2025-03-01','2025-09-30',900.00,6300.00,'Active',103);

INSERT INTO Roommate (Roommate_id, First_name, Last_name, Email_id, Phone_no, Joined_at, DOB, Room_id, Lease_id) VALUES
(1,'Ana','Smith','ana@example.com','9876543210','2025-01-02','2000-05-10',101,1),
(2,'Ben','Brown','ben@example.com','8765432109','2025-01-05','1999-11-22',101,1),
(3,'Cara','Jones','cara@example.com','7654321098','2025-02-05','2001-03-15',102,2),
(4,'Dan','Lee','dan@example.com','6543210987','2025-02-10','2000-07-08',102,2),
(5,'Eve','Patel','eve@example.com','5432109876','2025-03-01','2002-01-05',103,3);

INSERT INTO Roommate_Phone_No (Roommate_ID, Phone_No) VALUES
(1,'9876543210'),
(2,'8765432109'),
(3,'7654321098'),
(4,'6543210987'),
(5,'5432109876');

INSERT INTO Room_Facilities (Room_ID, Facilities) VALUES
(101,'WiFi'),(101,'AC'),
(102,'Heater'),(102,'Balcony'),
(103,'WiFi');

INSERT INTO Bill (Bill_id, Bill_type, Bill_date, Total_amount, Status, Room_id) VALUES
(1,'Electricity','2025-10-01',2000.00,'Pending',101),
(2,'Water','2025-09-25',800.00,'Paid',102),
(3,'Water','2025-10-03',300.00,'Pending',101);

INSERT INTO SplitDetail (Split_id, Split_type, Computed_share, Share, Date_assigned, Status, Bill_id, Roommate_id) VALUES
(1,'Equal',1000.00,1000.00,'2025-10-01','Pending',1,1),
(2,'Equal',1000.00,1000.00,'2025-10-01','Pending',1,2),
(3,'Equal',400.00,400.00,'2025-09-25','Paid',2,3),
(4,'Equal',400.00,400.00,'2025-09-25','Paid',2,4),
(5,'Equal',150.00,150.00,'2025-10-03','Pending',3,1),
(6,'Equal',150.00,150.00,'2025-10-03','Pending',3,2);

INSERT INTO Payment (Payment_id, Amount_paid, Method_of_payment, Paid_at, Roommate_id, TransactionRef, Bill_id) VALUES
(1,400.00,'Card','2025-09-26',3,'TXN9876',2),
(2,400.00,'UPI','2025-09-26',4,'TXN2468',2),
(3,1000.00,'UPI','2025-10-05',1,'TXN1234',1);

INSERT INTO Sign (Roommate_ID, Lease_ID, SignDate) VALUES
(1,1,'2025-01-01'),
(2,1,'2025-01-01'),
(3,2,'2025-02-01'),
(4,2,'2025-02-01'),
(5,3,'2025-03-01');

INSERT INTO Makes (Roommate_ID, Payment_ID) VALUES
(3,1),(4,2),(1,3);

-- ============================================
-- FUNCTIONS
-- ============================================

DELIMITER $$

CREATE FUNCTION CalculateEqualShare(billAmt DECIMAL(10,2), roomId INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
  DECLARE roommateCount INT;
  DECLARE share DECIMAL(10,2);
  SELECT COUNT(*) INTO roommateCount FROM Roommate WHERE Room_id = roomId;
  IF roommateCount = 0 THEN
    SET share = 0;
  ELSE
    SET share = billAmt / roommateCount;
  END IF;
  RETURN share;
END$$

DELIMITER ;

-- ============================================
-- STORED PROCEDURES
-- ============================================

DELIMITER $$

CREATE PROCEDURE AddBillAndSplit(
  IN bType VARCHAR(20),
  IN bDate DATE,
  IN total DECIMAL(10,2),
  IN roomId INT
)
BEGIN
  DECLARE bId INT;
  DECLARE share DECIMAL(10,2);
  INSERT INTO Bill (Bill_type, Bill_date, Total_amount, Status, Room_id)
  VALUES (bType, bDate, total, 'Pending', roomId);
  SET bId = LAST_INSERT_ID();
  SET share = CalculateEqualShare(total, roomId);
  INSERT INTO SplitDetail (Split_type, Computed_share, Share, Date_assigned, Status, Bill_id, Roommate_id)
  SELECT 'Equal', share, share, CURDATE(), 'Pending', bId, Roommate_id
  FROM Roommate
  WHERE Room_id = roomId;
END$$

CREATE PROCEDURE RegisterPayment(
  IN rmId INT,
  IN bId INT,
  IN amount DECIMAL(10,2),
  IN method VARCHAR(20),
  IN txnRef VARCHAR(20)
)
BEGIN
  INSERT INTO Payment (Amount_paid, Method_of_payment, Paid_at, Roommate_id, TransactionRef, Bill_id)
  VALUES (amount, method, CURDATE(), rmId, txnRef, bId);
  UPDATE SplitDetail
  SET Status = 'Paid'
  WHERE Roommate_id = rmId AND Bill_id = bId AND Share <= amount;
  IF NOT EXISTS (SELECT 1 FROM SplitDetail WHERE Bill_id = bId AND Status <> 'Paid') THEN
    UPDATE Bill SET Status = 'Paid' WHERE Bill_id = bId;
  END IF;
END$$

DELIMITER ;

-- ============================================
-- TRIGGERS
-- ============================================

DELIMITER $$

CREATE TRIGGER UpdateTotalRentAfterRoomUpdate
AFTER UPDATE ON Room
FOR EACH ROW
BEGIN
  IF OLD.Base_rent <> NEW.Base_rent OR OLD.Capacity <> NEW.Capacity THEN
    UPDATE Lease
    SET Total_rent = NEW.Base_rent * NEW.Capacity
    WHERE Room_id = NEW.Room_id;
  END IF;
END$$

CREATE TRIGGER AutoSplitForNewRoommate
AFTER INSERT ON Roommate
FOR EACH ROW
BEGIN
  INSERT INTO SplitDetail (Split_type, Computed_share, Share, Date_assigned, Status, Bill_id, Roommate_id)
  SELECT 'Equal',
         CalculateEqualShare(b.Total_amount, NEW.Room_id),
         CalculateEqualShare(b.Total_amount, NEW.Room_id),
         CURDATE(), 'Pending', b.Bill_id, NEW.Roommate_id
  FROM Bill b
  WHERE b.Room_id = NEW.Room_id AND b.Status = 'Pending';
END$$

CREATE TRIGGER UpdateBillStatusAfterSplitUpdate
AFTER UPDATE ON SplitDetail
FOR EACH ROW
BEGIN
  IF NOT EXISTS (SELECT 1 FROM SplitDetail WHERE Bill_id = NEW.Bill_id AND Status <> 'Paid') THEN
    UPDATE Bill SET Status = 'Paid' WHERE Bill_id = NEW.Bill_id;
  END IF;
END$$

DELIMITER ;

-- ============================================
-- NESTED QUERIES
-- ============================================

-- Nested Query 1: Find roommates who haven't paid any bills
SELECT Roommate_id, First_name, Last_name, Email_id
FROM Roommate
WHERE Roommate_id NOT IN (
  SELECT DISTINCT Roommate_id 
  FROM Payment
);

-- Nested Query 2: Find rooms with bills above average
SELECT Room_id, Room_no, 
       (SELECT COUNT(*) FROM Bill WHERE Bill.Room_id = Room.Room_id) AS TotalBills
FROM Room
WHERE Room_id IN (
  SELECT Room_id 
  FROM Bill 
  WHERE Total_amount > (SELECT AVG(Total_amount) FROM Bill)
);

-- Nested Query 3: Find roommates who have paid more than their total share
SELECT r.Roommate_id, r.First_name, r.Last_name,
       (SELECT SUM(Amount_paid) FROM Payment WHERE Roommate_id = r.Roommate_id) AS TotalPaid,
       (SELECT SUM(Share) FROM SplitDetail WHERE Roommate_id = r.Roommate_id) AS TotalShare
FROM Roommate r
WHERE (SELECT SUM(Amount_paid) FROM Payment WHERE Roommate_id = r.Roommate_id) > 
      (SELECT SUM(Share) FROM SplitDetail WHERE Roommate_id = r.Roommate_id);

-- ============================================
-- JOIN QUERIES
-- ============================================

-- Join Query 1: Get roommate details with their room information
SELECT r.Roommate_id, r.First_name, r.Last_name, r.Email_id,
       rm.Room_no, rm.Base_rent, rm.City, rm.State
FROM Roommate r
JOIN Room rm ON r.Room_id = rm.Room_id
ORDER BY rm.Room_no;

-- Join Query 2: Get bill details with split information for each roommate
SELECT b.Bill_id, b.Bill_type, b.Bill_date, b.Total_amount, b.Status AS BillStatus,
       r.First_name, r.Last_name, sd.Share, sd.Status AS SplitStatus
FROM Bill b
JOIN SplitDetail sd ON b.Bill_id = sd.Bill_id
JOIN Roommate r ON sd.Roommate_id = r.Roommate_id
ORDER BY b.Bill_id, r.First_name;

-- Join Query 3: Get payment history with roommate and bill details
SELECT p.Payment_id, p.Amount_paid, p.Method_of_payment, p.Paid_at, p.TransactionRef,
       r.First_name, r.Last_name, r.Email_id,
       b.Bill_type, b.Total_amount, b.Bill_date
FROM Payment p
JOIN Roommate r ON p.Roommate_id = r.Roommate_id
JOIN Bill b ON p.Bill_id = b.Bill_id
ORDER BY p.Paid_at DESC;

-- Join Query 4: Get complete roommate profile with room and lease details
SELECT r.Roommate_id, r.First_name, r.Last_name, r.Email_id, r.Phone_no,
       rm.Room_no, rm.Base_rent, rm.Facilities,
       l.Start_date, l.End_date, l.Deposit_amount, l.Status AS LeaseStatus
FROM Roommate r
JOIN Room rm ON r.Room_id = rm.Room_id
JOIN Lease l ON r.Lease_id = l.Lease_id
ORDER BY r.Roommate_id;

-- Join Query 5: Multi-table join - Complete bill breakdown
SELECT b.Bill_id, b.Bill_type, b.Bill_date, b.Total_amount,
       rm.Room_no, rm.City,
       r.First_name, r.Last_name,
       sd.Share, sd.Status AS SplitStatus,
       COALESCE(p.Amount_paid, 0) AS AmountPaid,
       p.Method_of_payment, p.TransactionRef
FROM Bill b
JOIN Room rm ON b.Room_id = rm.Room_id
JOIN SplitDetail sd ON b.Bill_id = sd.Bill_id
JOIN Roommate r ON sd.Roommate_id = r.Roommate_id
LEFT JOIN Payment p ON p.Bill_id = b.Bill_id AND p.Roommate_id = r.Roommate_id
ORDER BY b.Bill_date DESC, b.Bill_id, r.First_name;

-- ============================================
-- AGGREGATE QUERIES
-- ============================================

-- Aggregate Query 1: Total bills and amount per room
SELECT rm.Room_no, rm.City,
       COUNT(b.Bill_id) AS TotalBills, 
       COALESCE(SUM(b.Total_amount), 0) AS TotalAmount,
       COALESCE(AVG(b.Total_amount), 0) AS AvgBillAmount
FROM Room rm
LEFT JOIN Bill b ON rm.Room_id = b.Room_id
GROUP BY rm.Room_id, rm.Room_no, rm.City
ORDER BY TotalAmount DESC;

-- Aggregate Query 2: Total payments per roommate with count
SELECT r.Roommate_id, r.First_name, r.Last_name,
       COUNT(p.Payment_id) AS PaymentCount,
       COALESCE(SUM(p.Amount_paid), 0) AS TotalPaid,
       COALESCE(AVG(p.Amount_paid), 0) AS AvgPayment
FROM Roommate r
LEFT JOIN Payment p ON r.Roommate_id = p.Roommate_id
GROUP BY r.Roommate_id, r.First_name, r.Last_name
ORDER BY TotalPaid DESC;

-- Aggregate Query 3: Bill statistics by type
SELECT Bill_type, 
       COUNT(*) AS BillCount,
       SUM(Total_amount) AS TotalAmount,
       AVG(Total_amount) AS AvgAmount,
       MIN(Total_amount) AS MinAmount,
       MAX(Total_amount) AS MaxAmount
FROM Bill
GROUP BY Bill_type
ORDER BY TotalAmount DESC;

-- Aggregate Query 4: Room-wise pending and paid bills breakdown
SELECT rm.Room_no, b.Status,
       COUNT(*) AS BillCount,
       SUM(b.Total_amount) AS TotalAmount
FROM Room rm
JOIN Bill b ON rm.Room_id = b.Room_id
GROUP BY rm.Room_no, b.Status
ORDER BY rm.Room_no, b.Status;

-- Aggregate Query 5: Payment method statistics
SELECT Method_of_payment,
       COUNT(*) AS TransactionCount,
       SUM(Amount_paid) AS TotalAmount,
       AVG(Amount_paid) AS AvgAmount
FROM Payment
GROUP BY Method_of_payment
ORDER BY TotalAmount DESC;

-- Aggregate Query 6: Monthly bill summary (by year-month)
SELECT 
    DATE_FORMAT(Bill_date, '%Y-%m') AS YearMonth,
    COUNT(*) AS BillCount,
    SUM(Total_amount) AS TotalAmount,
    AVG(Total_amount) AS AvgAmount
FROM Bill
GROUP BY DATE_FORMAT(Bill_date, '%Y-%m')
ORDER BY YearMonth DESC;

-- Aggregate Query 7: Roommate balance calculation (Paid vs Owed)
SELECT r.Roommate_id,
       CONCAT(r.First_name, ' ', r.Last_name) AS Name,
       COALESCE(SUM(p.Amount_paid), 0) AS TotalPaid,
       COALESCE(SUM(sd.Share), 0) AS TotalOwed,
       COALESCE(SUM(p.Amount_paid), 0) - COALESCE(SUM(sd.Share), 0) AS Balance
FROM Roommate r
LEFT JOIN Payment p ON p.Roommate_id = r.Roommate_id
LEFT JOIN SplitDetail sd ON sd.Roommate_id = r.Roommate_id
GROUP BY r.Roommate_id, r.First_name, r.Last_name
ORDER BY Balance DESC;

-- ============================================
-- EXAMPLE INVOCATIONS WITH EXPECTED OUTPUTS
-- ============================================

-- Example 1: Call Function
-- Query:
SELECT CalculateEqualShare(2000.00, 101) AS SharePerPerson;
-- Expected Output: 1000.00 (2 roommates in room 101)

-- Example 2: Call AddBillAndSplit Procedure
-- Query:
CALL AddBillAndSplit('Internet', '2025-11-01', 1500.00, 102);
-- Check results:
SELECT * FROM Bill WHERE Bill_id = LAST_INSERT_ID();
SELECT * FROM SplitDetail WHERE Bill_id = LAST_INSERT_ID();
-- Expected: New bill created with 3 split records (room 102 has 3 roommates)

-- Example 3: Call RegisterPayment Procedure
-- Query:
CALL RegisterPayment(2, 1, 1000.00, 'Cash', 'TXN5678');
-- Check results:
SELECT * FROM Payment WHERE Payment_id = LAST_INSERT_ID();
SELECT Status FROM SplitDetail WHERE Roommate_id = 2 AND Bill_id = 1;
SELECT Status FROM Bill WHERE Bill_id = 1;
-- Expected: Payment recorded, split status updated, bill status may change to 'Paid'

-- Example 4: Trigger - AutoSplitForNewRoommate
-- Query:
INSERT INTO Roommate (First_name, Last_name, Email_id, Phone_no, Joined_at, DOB, Room_id, Lease_id)
VALUES ('Frank', 'Wilson', 'frank@example.com', '1234567890', CURDATE(), '2001-06-15', 101, 1);
-- Check trigger result:
SELECT * FROM SplitDetail WHERE Roommate_id = LAST_INSERT_ID();
-- Expected: New split records created for all pending bills in room 101

-- Example 5: Trigger - UpdateBillStatusAfterSplitUpdate
-- Query:
UPDATE SplitDetail SET Status = 'Paid' WHERE Split_id = 2;
-- Check trigger result:
SELECT Status FROM Bill WHERE Bill_id = (SELECT Bill_id FROM SplitDetail WHERE Split_id = 2);
-- Expected: Bill status changes to 'Paid' if all splits are paid

-- Example 6: Trigger - UpdateTotalRentAfterRoomUpdate
-- Query:
UPDATE Room SET Base_rent = 1500.00 WHERE Room_id = 101;
-- Check trigger result:
SELECT Total_rent FROM Lease WHERE Room_id = 101;
-- Expected: Total_rent updated to Base_rent * Capacity

-- ============================================
-- VERIFICATION QUERIES
-- ============================================

-- View all roommates
SELECT * FROM Roommate;

-- View all bills
SELECT * FROM Bill;

-- View all payments
SELECT * FROM Payment;

-- View all split details
SELECT * FROM SplitDetail;

-- View balance summary
SELECT 
    CONCAT(r.First_name, ' ', r.Last_name) AS Name,
    COALESCE(SUM(p.Amount_paid), 0) AS TotalPaid,
    COALESCE(SUM(sd.Share), 0) AS TotalOwed,
    COALESCE(SUM(p.Amount_paid), 0) - COALESCE(SUM(sd.Share), 0) AS Balance
FROM Roommate r
LEFT JOIN Payment p ON p.Roommate_id = r.Roommate_id
LEFT JOIN SplitDetail sd ON sd.Roommate_id = r.Roommate_id
GROUP BY r.Roommate_id, r.First_name, r.Last_name;

-- ============================================
-- END OF SCHEMA FILE
-- ============================================