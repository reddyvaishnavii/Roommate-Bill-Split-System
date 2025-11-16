DROP DATABASE IF EXISTS Billdb;
CREATE DATABASE Billdb;
USE Billdb;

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

CALL AddBillAndSplit('Electricity','2025-10-01',2000.00,101);
SET @B := (SELECT MAX(Bill_id) FROM Bill);
CALL RegisterPayment(1, @B, 1000.00, 'UPI', 'TXN1234');
SELECT * FROM Bill WHERE Bill_id = @B;
SELECT Roommate_id, Share, Status FROM SplitDetail WHERE Bill_id = @B ORDER BY Roommate_id;
SELECT * FROM Payment WHERE Bill_id = @B;

SELECT * FROM ROOMMATE;
SELECT * FROM BILL;

