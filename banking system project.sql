CREATE DATABASE BankingSystem;
USE BankingSystem;
CREATE TABLE Branch(BranchID INT PRIMARY KEY,BranchName VARCHAR(50),City VARCHAR(50));
CREATE TABLE Customer(CustomerID INT PRIMARY KEY,FirstName VARCHAR(50),LastName VARCHAR(50),DOB DATE,Phone VARCHAR(15),Email VARCHAR(100));
CREATE TABLE AccountType(TypeID INT PRIMARY KEY,TypeName VARCHAR(30));
CREATE TABLE Account(AccountID INT PRIMARY KEY,CustomerID INT,BranchID INT,TypeID INT,Balance DECIMAL(12,2),OpenDate DATE,FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID),FOREIGN KEY(BranchID) REFERENCES Branch(BranchID),FOREIGN KEY(TypeID) REFERENCES AccountType(TypeID));
CREATE TABLE TransactionDetails(TransactionID INT PRIMARY KEY,AccountID INT,TransactionDate DATE,TransactionType VARCHAR(20),Amount DECIMAL(10,2),FOREIGN KEY(AccountID) REFERENCES Account(AccountID));
CREATE TABLE Loan(LoanID INT PRIMARY KEY,CustomerID INT,LoanType VARCHAR(30),Amount DECIMAL(12,2),InterestRate DECIMAL(5,2),FOREIGN KEY(CustomerID) REFERENCES Customer(CustomerID));
CREATE TABLE LoanPayment(PaymentID INT PRIMARY KEY,LoanID INT,Amount DECIMAL(10,2),PaymentDate DATE,FOREIGN KEY(LoanID) REFERENCES Loan(LoanID));
CREATE TABLE BalanceHistory(HistoryID INT PRIMARY KEY,AccountID INT,BalanceDate DATE,BalanceAmount DECIMAL(12,2),FOREIGN KEY(AccountID) REFERENCES Account(AccountID));
CREATE TABLE Employee(
EmployeeID INT PRIMARY KEY,
BranchID INT,
Name VARCHAR(50)
);

CREATE TABLE Card(
CardID INT PRIMARY KEY,
AccountID INT,
CardType VARCHAR(20)
);

CREATE TABLE ATM(
ATMID INT PRIMARY KEY,
BranchID INT,
LocationName VARCHAR(100)
);

CREATE TABLE ATMTransaction(
ATMTranID INT PRIMARY KEY,
ATMID INT,
AccountID INT,
Amount DECIMAL(10,2)
);

CREATE TABLE Beneficiary(
BeneficiaryID INT PRIMARY KEY,
CustomerID INT,
Name VARCHAR(50)
);

CREATE TABLE FixedDeposit(
FDID INT PRIMARY KEY,
CustomerID INT,
Amount DECIMAL(12,2)
);

CREATE TABLE InternetBanking(
UserID INT PRIMARY KEY,
CustomerID INT,
Username VARCHAR(50)
);

CREATE TABLE MobileBanking(
MobileID INT PRIMARY KEY,
CustomerID INT,
DeviceType VARCHAR(50)
);

CREATE TABLE Cheque(
ChequeID INT PRIMARY KEY,
AccountID INT,
ChequeNo VARCHAR(20)
);

CREATE TABLE Insurance(
PolicyID INT PRIMARY KEY,
CustomerID INT,
PolicyType VARCHAR(50)
);

CREATE TABLE Complaint(
ComplaintID INT PRIMARY KEY,
CustomerID INT,
Status VARCHAR(20)
);

CREATE TABLE Nominee(
NomineeID INT PRIMARY KEY,
CustomerID INT,
NomineeName VARCHAR(50)
);

CREATE TABLE CreditScore(
ScoreID INT PRIMARY KEY,
CustomerID INT,
ScoreValue INT
);

CREATE TABLE AuditLog(
LogID INT PRIMARY KEY,
UserName VARCHAR(50),
ActionName VARCHAR(100)
);
ALTER TABLE Customer
ADD Address VARCHAR(200);
RENAME TABLE Branch TO BankBranch;
TRUNCATE TABLE AuditLog;
DROP TABLE AuditLog;
INSERT INTO BankBranch VALUES
(1,'Mumbai Main','Mumbai'),
(2,'Delhi Main','Delhi'),
(3,'Pune Branch','Pune'),
(4,'Bangalore Branch','Bangalore'),
(5,'Chennai Branch','Chennai');
INSERT INTO Customer VALUES
(101,'Rahul','Sharma','1990-01-01','9876543210','rahul@gmail.com','Mumbai'),
(102,'Priya','Patel','1991-02-02','9876543211','priya@gmail.com','Delhi'),
(103,'Amit','Kumar','1992-03-03','9876543212','amit@gmail.com','Pune'),
(104,'Neha','Singh','1993-04-04','9876543213','neha@gmail.com','Bangalore'),
(105,'Rohan','Jain','1994-05-05','9876543214','rohan@gmail.com','Mumbai'),
(106,'Anjali','Mehta','1995-06-06','9876543215','anjali@gmail.com','Delhi'),
(107,'Vikas','Gupta','1996-07-07','9876543216','vikas@gmail.com','Pune'),
(108,'Pooja','Joshi','1997-08-08','9876543217','pooja@gmail.com','Nagpur'),
(109,'Arjun','Nair','1998-09-09','9876543218','arjun@gmail.com','Kochi'),
(110,'Sneha','Patil','1999-10-10','9876543219','sneha@gmail.com','Mumbai');
INSERT INTO AccountType VALUES
(1,'Savings'),
(2,'Current'),
(3,'Salary'),
(4,'FD');
INSERT INTO Account VALUES
(1001,101,1,1,50000,'2022-01-01'),
(1002,102,2,2,80000,'2022-02-01'),
(1003,103,3,1,30000,'2022-03-01'),
(1004,104,4,3,90000,'2022-04-01'),
(1005,105,1,1,70000,'2022-05-01'),
(1006,106,2,2,40000,'2022-06-01'),
(1007,107,3,1,65000,'2022-07-01'),
(1008,108,4,3,55000,'2022-08-01'),
(1009,109,5,1,120000,'2022-09-01'),
(1010,110,1,1,85000,'2022-10-01');
INSERT INTO TransactionDetails VALUES
(1,1001,'2024-01-01','Deposit',5000),
(2,1001,'2024-01-02','Withdraw',1000),
(3,1002,'2024-01-03','Deposit',7000),
(4,1003,'2024-01-04','Transfer',3000),
(5,1004,'2024-01-05','Deposit',6000),
(6,1005,'2024-01-06','Withdraw',2000),
(7,1006,'2024-01-07','Deposit',9000),
(8,1007,'2024-01-08','Transfer',4000),
(9,1008,'2024-01-09','Deposit',5000),
(10,1009,'2024-01-10','Withdraw',3000);
INSERT INTO Loan VALUES
(1,101,'Home',2000000,8.5),
(2,102,'Car',500000,9.0),
(3,103,'Education',300000,7.5),
(4,104,'Business',1500000,10.0),
(5,105,'Personal',200000,12.0);
INSERT INTO LoanPayment VALUES
(1,1,25000,'2024-01-01'),
(2,2,15000,'2024-01-02'),
(3,3,12000,'2024-01-03'),
(4,4,30000,'2024-01-04'),
(5,5,8000,'2024-01-05');
INSERT INTO BalanceHistory VALUES
(1,1001,'2024-01-01',50000),
(2,1001,'2024-02-01',54000),
(3,1002,'2024-01-01',80000),
(4,1002,'2024-02-01',87000),
(5,1003,'2024-01-01',30000),
(6,1004,'2024-01-01',90000),
(7,1005,'2024-01-01',70000),
(8,1006,'2024-01-01',40000),
(9,1007,'2024-01-01',65000),
(10,1008,'2024-01-01',55000);
UPDATE Account
SET Balance = 95000
WHERE AccountID = 1004;
DELETE FROM TransactionDetails
WHERE TransactionID = 10;
SELECT * FROM Customer;
SELECT * FROM Account
WHERE Balance > 50000;
SELECT * FROM Account
ORDER BY Balance DESC;
SELECT TypeID,COUNT(*)
FROM Account
GROUP BY TypeID;
SELECT TypeID,COUNT(*)
FROM Account
GROUP BY TypeID
HAVING COUNT(*) > 2;
SELECT C.FirstName,A.AccountID,A.Balance
FROM Customer C
INNER JOIN Account A
ON C.CustomerID=A.CustomerID;
SELECT C.FirstName,L.LoanType
FROM Customer C
LEFT JOIN Loan L
ON C.CustomerID=L.CustomerID;
SELECT *
FROM Account
WHERE Balance >
(
SELECT AVG(Balance)
FROM Account
);
SELECT COUNT(*) FROM Customer;

SELECT SUM(Balance) FROM Account;

SELECT AVG(Balance) FROM Account;

SELECT MAX(Balance) FROM Account;

SELECT MIN(Balance) FROM Account;
START TRANSACTION;

UPDATE Account
SET Balance = Balance - 5000
WHERE AccountID = 1001;

COMMIT;
START TRANSACTION;

UPDATE Account
SET Balance = Balance - 10000
WHERE AccountID = 1002;

ROLLBACK;
START TRANSACTION;

UPDATE Account
SET Balance = Balance - 1000
WHERE AccountID = 1001;

SAVEPOINT SP1;

UPDATE Account
SET Balance = Balance - 2000
WHERE AccountID = 1002;

ROLLBACK TO SP1;

COMMIT;
CREATE USER 'bankuser'
IDENTIFIED BY 'Bank@123';
GRANT SELECT, INSERT, UPDATE
ON BankingSystem.*
TO 'bankuser';
REVOKE INSERT
ON BankingSystem.*
FROM 'bankuser';
-- =
SELECT * FROM Account WHERE Balance = 50000;

-- >
SELECT * FROM Account WHERE Balance > 50000;

-- <
SELECT * FROM Account WHERE Balance < 50000;

-- >=
SELECT * FROM Account WHERE Balance >= 70000;

-- <=
SELECT * FROM Account WHERE Balance <= 70000;

-- <>
SELECT * FROM Customer WHERE FirstName <> 'Rahul';

-- BETWEEN
SELECT * FROM Account
WHERE Balance BETWEEN 40000 AND 90000;

-- IN
SELECT * FROM Customer
WHERE Address IN ('Mumbai','Delhi');

-- LIKE
SELECT * FROM Customer
WHERE FirstName LIKE 'R%';

-- AND
SELECT * FROM Account
WHERE Balance > 50000
AND BranchID = 1;

-- OR
SELECT * FROM Customer
WHERE Address='Mumbai'
OR Address='Delhi';

-- NOT
SELECT * FROM Loan
WHERE NOT LoanType='Car';