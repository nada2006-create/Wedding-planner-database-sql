CREATE DATABASE Wedding_DB

ON PRIMARY
(
    NAME = 'WeddingDB_Primary',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\WeddingDB.mdf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
),

(
    NAME = 'WeddingDB_Secondary',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\WeddingDB_Secondary.ndf',
    SIZE = 10MB,
    MAXSIZE = 100MB,
    FILEGROWTH = 5MB
)

LOG ON
(
    NAME = 'WeddingDB_Log1',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\WeddingDB_Log1.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
),

(
    NAME = 'WeddingDB_Log2',
    FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL17.SQLEXPRESS\MSSQL\DATA\WeddingDB_Log2.ldf',
    SIZE = 5MB,
    MAXSIZE = 50MB,
    FILEGROWTH = 5MB
);
GO

CREATE TABLE client
(
  client_id Int CONSTRAINT PK_clientID PRIMARY KEY,
  first_name NVARCHAR(50) NOT NULL,
  last_name NVARCHAR(50) NOT NULL,
  phone VARCHAR(20) NOT NULL 
CONSTRAINT UN_numberClient UNIQUE (phone),
  Email VARCHAR(100) NOT NULL 
CONSTRAINT UN_emailClient UNIQUE (Email)
);

CREATE TABLE Venue
(
  venue_id Int CONSTRAINT PK_venueID PRIMARY KEY,
  venue_name NVARCHAR(50) NOT NULL,
  [Location] NVARCHAR(100) NOT NULL,
  Capacity Int CONSTRAINT CH_capacity CHECK(Capacity < 301),
  Rental_Price DECIMAL(16,4)
);

CREATE TABLE Vendor
(
  Vendor_id Int CONSTRAINT PK_vendorID PRIMARY KEY,
  Vendor_name NVARCHAR(50) NOT NULL,
  Vendor_Type Varchar(20) NOT NULL,
  Phone VARCHAR(20) NOT NULL 
CONSTRAINT UN_numberVendor UNIQUE (Phone),
  Email VARCHAR(100) NOT NULL 
CONSTRAINT UN_emailVendor UNIQUE (Email)
);

CREATE TABLE [Service](
    Service_ID INT CONSTRAINT PK_serviceID PRIMARY KEY,
    [Service_Name] VARCHAR(100) NOT NULL,
    [Description] VARCHAR(200) NOT NULL,
    Base_Price DECIMAL(10,2),
    Vendor_ID INT,
    CONSTRAINT FK_vendorID_service FOREIGN KEY (Vendor_ID) REFERENCES Vendor(Vendor_id)
);

CREATE TABLE Planner(
   Planner_ID INT CONSTRAINT PK_plannerID PRIMARY KEY,
   [Name] VARCHAR(50) NOT NULL,
   Phone VARCHAR(20) NOT NULL 
CONSTRAINT UN_numberPlanner UNIQUE (Phone),
   Email VARCHAR(100) NOT NULL 
CONSTRAINT UN_emailPlanner UNIQUE (Email)
);

CREATE TABLE [Event](
    Event_ID INT CONSTRAINT PK_eventID PRIMARY KEY,
    Client_ID INT,
    CONSTRAINT FK_clientID_event FOREIGN KEY (Client_ID) REFERENCES client(client_id),
    Venue_ID INT,
    CONSTRAINT FK_venueID_event FOREIGN KEY (Venue_ID) REFERENCES Venue(venue_id),
    Event_Date DATE NOT NULL,
    Event_Type VARCHAR(50),
    Guest_Count INT DEFAULT(300),
    Budget DECIMAL(10,2) CONSTRAINT CH_budget CHECK(Budget > 0),
    [Status] VARCHAR(30)
);

CREATE TABLE Payment
(
  Payment_ID INT CONSTRAINT PK_paymentID PRIMARY KEY,
  Event_ID INT, 
  CONSTRAINT FK_eventID_payment FOREIGN KEY (Event_ID) REFERENCES [Event](Event_ID),
  Amount DECIMAL(16,4) NOT NULL,
  Payment_Date DATE DEFAULT GETDATE(),
  Method NVARCHAR(20),
  Payment_Status NVARCHAR(20)
);

CREATE TABLE Event_Service
(
    Event_ID INT,
    Service_ID INT,
    CONSTRAINT PK_Event_Service PRIMARY KEY (Event_ID, Service_ID),
    CONSTRAINT FK_EventService_Event FOREIGN KEY (Event_ID) REFERENCES [Event](Event_ID),
    CONSTRAINT FK_EventService_Service FOREIGN KEY (Service_ID) REFERENCES [Service](Service_ID)
);

CREATE TABLE Event_Planner
(
 Event_ID INT,
 Planner_ID INT,
 CONSTRAINT PK_Event_Planner 
 PRIMARY KEY (Event_ID, Planner_ID),
 CONSTRAINT FK_EventPlanner_Event 
 FOREIGN KEY (Event_ID) REFERENCES [Event](Event_ID),
 CONSTRAINT FK_EventPlanner_Planner 
 FOREIGN KEY (Planner_ID) REFERENCES Planner(Planner_ID)
);
GO
USE Wedding_DB;
GO
-- 1 MODIFYING DATA--
INSERT INTO client (client_id, first_name, last_name, phone, Email)
VALUES
(1, 'Rana' , 'Magdy' , '0111234568' ,'ranamagdy@gmail.com'),
(2, 'Jana' , 'Wael' , '0121234568' ,'janawael@gmail.com'),
(3, 'Nour' , 'Baem' , '0110234568' ,'nourbasem@gmail.com'),
(4, 'Nada' , 'Mohamed' ,'0101234568' ,'nadam@gmail.com'),
(5, 'Nada' , 'Abdelrihem' , '0111239968' ,'nada11@gmail.com'),
(6, 'Mariam' , 'Mohamed' , '0122234568' ,'maraimm@gmail.com');

INSERT INTO Venue (venue_id, venue_name, [Location], Capacity, Rental_Price)
VALUES 
(10, 'Pearl Hall', 'Maadi, Cairo', 250, 25000.00),
(20, 'Royal Nile Palace', 'Zamalek, Cairo', 300, 45000.00),
(30, 'Jasmine Garden', 'New Cairo', 200, 30000.00),
(40, 'Al Masa Hall', 'Nasr City, Cairo', 280, 35000.00),
(50, 'Rose Villa', 'Sheikh Zayed', 150, 20000.00);

INSERT INTO Vendor (Vendor_id, Vendor_name, Vendor_Type, Phone, Email)
VALUES 
(100, 'Lahza Studio', 'Photography', '01122223331', 'lahza.studio@gmail.com'),
(200, 'Chef Kitchen', 'Catering', '01122223332', 'chef.catering@gmail.com'),
(300, 'Spring Flowers', 'Decoration', '01122223333', 'spring.flowers@gmail.com'),
(400, 'Night Lights', 'Lighting & Sound', '01122223334', 'night.lights@gmail.com'),
(500, 'Sultan Sweets', 'Desserts', '01122223335', 'sultan.sweets@gmail.com'),
(600, 'Fire Sparks', 'Fireworks Shows','01122223336', 'fire.sparks@gmail.com');

INSERT INTO Planner (Planner_ID, [Name], Phone, Email)
VALUES 
(1, 'Rana Mamdouh', '01233334441', 'rana.planner@gmail.com'),
(2, 'Jana Elsayed', '01233334442', 'jana.planner@gmail.com'),
(3, 'Nour Bassem', '01233334443', 'nour.planner@gmail.com'),
(4, 'Nada Ali', '01233334444', 'nada.m.planner@gmail.com'),
(5, 'Nada Abdelrahim', '01233334445', 'nada.a.planner@gmail.com'),
(6, 'Mariam Elsayed', '01233334446', 'mariam.planner@gmail.com');

INSERT INTO [Service] (Service_ID, [Service_Name], [Description], Base_Price, Vendor_ID)
VALUES 
(1, 'Full Wedding Photography', 'Full day photo and video coverage', 8000.00, 100),
(2, 'Open Buffet Dinner', '3-course buffet for 200 guests', 18000.00, 200),
(3, 'Floral Stage Design', 'Natural roses stage and entrance decor', 7500.00, 300),
(4, 'DJ & Laser Show', 'Sound system with dynamic lighting', 5000.00, 400),
(5, '5-Tier Wedding Cake', 'Custom luxury wedding cake', 3500.00, 500),
(6, 'Drone Aerial Video', '4K drone shooting for outdoor venues', 4000.00, 100);

INSERT INTO [Event] (Event_ID, Client_ID, Venue_ID, Event_Date, Event_Type, Guest_Count, Budget, [Status])
VALUES 
(1001, 1, 10, '2026-12-20', 'Wedding', 240, 60000.00, 'Confirmed'),
(1002, 2, 20, '2026-12-25', 'Engagement', 290, 85000.00, 'Confirmed'),
(1003, 3, 30, '2027-01-10', 'Wedding', 180, 55000.00, 'Pending'),
(1004, 4, 40, '2027-01-15', 'Henna Night', 250, 45000.00, 'Confirmed'),
(1005, 5, 50, '2027-02-01', 'Birthday', 120, 30000.00, 'Pending'),
(1006, 6, 30, '2027-03-05', 'Anniversary', 150, 40000.00, 'Confirmed');

INSERT INTO Payment (Payment_ID, Event_ID, Amount, Payment_Date, Method, Payment_Status)
VALUES 
(501, 1001, 30000.00, '2026-11-15', 'Bank Transfer', 'Paid'),
(502, 1001, 30000.00, '2026-12-01', 'Cash', 'Paid'),
(503, 1002, 40000.00, '2026-11-20', 'Visa', 'Paid'),
(504, 1003, 20000.00, '2026-11-25', 'InstaPay', 'Partial'),
(505, 1004, 45000.00, '2026-11-28', 'Bank Transfer', 'Paid'),
(506, 1005, 15000.00, '2026-12-02', 'Cash', 'Partial');

INSERT INTO Event_Service (Event_ID, Service_ID)
VALUES 
(1001, 1),
(1001, 2),
(1002, 1),
(1002, 3),
(1003, 4),
(1004, 5);

INSERT INTO Event_Planner (Event_ID, Planner_ID)
VALUES 
(1001, 1),
(1001, 2),
(1002, 2),
(1003, 3),
(1004, 4),
(1005, 5);
GO

SELECT * FROM client;
SELECT * FROM Venue;
SELECT * FROM Vendor;
SELECT * FROM Planner;
SELECT * FROM [Service];
SELECT * FROM [Event];
SELECT * FROM Payment;
SELECT * FROM Event_Service;
SELECT * FROM Event_Planner;



UPDATE [Event]
SET [Status]= 'Confirmed'
WHERE Event_ID=1003;

UPDATE Planner
SET [Name]='Mariam Tawfik'
WHERE Planner_ID=6;

UPDATE Payment
SET Payment_Status='Paid'
WHERE Payment_ID=504;


DELETE FROM Event_Service
WHERE Service_ID=4;

DELETE FROM [Service]
WHERE Vendor_ID = 400;

DELETE FROM Vendor
WHERE Vendor_id=400;

DELETE FROM Event_Planner
WHERE Event_ID=1001 AND Planner_ID=2;

SELECT *
INTO PaymentCopy
FROM Payment;

TRUNCATE TABLE PaymentCopy;
SELECT * FROM PaymentCopy;
USE Wedding_DB;
GO



SELECT * FROM Vendor;
SELECT * FROM Planner;
SELECT * FROM [Service];
SELECT * FROM [Event];
SELECT * FROM Payment;
SELECT * FROM Event_Service;
SELECT * FROM Event_Planner;

-- 2 SELECT & SUBQUERIES--
SELECT 
    E.Event_ID AS [Event Number],
    E.Event_Type AS [Category],
    E.Event_Date AS [Date],
    E.Guest_Count AS [Guests],
    E.Budget AS [Total Budget]
FROM [Event] AS E
WHERE E.[Status] = 'Confirmed' 
  AND E.Guest_Count > 200
ORDER BY E.Budget DESC;
SELECT 
    V.venue_id AS [Venue ID],
    V.venue_name AS [Hall Name],
    V.[Location] AS [City Area],
    V.Capacity AS [Max Capacity],
    V.Rental_Price AS [Price]
FROM Venue AS V
WHERE V.[Location] LIKE '%Cairo%' 
  AND V.Capacity BETWEEN 200 AND 300
ORDER BY V.Rental_Price ASC;

SELECT 
    P.Payment_ID AS [Receipt ID],
    P.Event_ID AS [Event Ref],
    P.Amount AS [Paid Amount],
    P.Method AS [Payment Method],
    P.Payment_Status AS [Status]
FROM Payment AS P
WHERE P.Method IN ('Cash', 'InstaPay') 
   OR P.Payment_Status = 'Partial'
ORDER BY P.Amount ASC;

SELECT 
    C.client_id AS [ID],
    C.first_name + ' ' + C.last_name AS [Client Full Name],
    C.phone AS [Mobile],
    C.Email AS [Email Address]
FROM client AS C
ORDER BY [Client Full Name] ASC;

SELECT Event_ID, Event_Type, Budget, [Status]
FROM [Event]
WHERE Budget > (SELECT AVG(Budget) FROM [Event]);

SELECT client_id, first_name, last_name, phone
FROM client
WHERE client_id IN (
    SELECT Client_ID 
    FROM [Event] 
    WHERE [Status] = 'Confirmed'
);

SELECT Service_ID, [Service_Name], Base_Price
FROM [Service]
WHERE Service_ID NOT IN (
    SELECT DISTINCT Service_ID 
    FROM Event_Service
);

SELECT P.Planner_ID, P.[Name] AS [Planner Name], P.Phone
FROM Planner AS P
WHERE EXISTS (
    SELECT 1 
    FROM Event_Planner AS EP 
    WHERE EP.Planner_ID = P.Planner_ID
);

SELECT 
    E.Event_ID,
    E.Event_Type,
    E.Budget,
    (SELECT ISNULL(SUM(P.Amount), 0) 
     FROM Payment AS P 
     WHERE P.Event_ID = E.Event_ID) AS [Total Paid]
FROM [Event] AS E;
--  3 JOIN--
SELECT *
FROM [Event] E
FULL OUTER JOIN Event_Service ES
ON E.Event_ID = ES.Event_ID
FULL OUTER JOIN [Service] S
ON ES.Service_ID = S.Service_ID;

SELECT *
FROM Vendor V
INNER JOIN [Service] S
ON V.Vendor_id = S.Vendor_ID;

SELECT *
FROM Payment P
RIGHT JOIN [Event] E
ON P.Event_ID = E.Event_ID;

SELECT *
FROM Venue V
LEFT JOIN [Event] E
ON V.venue_id = E.Venue_ID;

SELECT *
FROM client C
FULL OUTER JOIN [Event] E
ON C.client_id = E.Client_ID;
-- 4 AGGREGATION & GROUP BY--
SELECT
  [Status],
  COUNT(*) AS [Number Of Events]
FROM [Event]
GROUP BY [Status];

SELECT Payment_Status,
  SUM(Amount) AS [Total payment]
FROM Payment
GROUP BY Payment_Status
HAVING SUM(Amount) > 50000;

SELECT [Status],
AVG(Budget) AS [AveragE Budget]
FROM [Event]
GROUP BY [Status];

SELECT 
   MAX(Guest_Count) AS [Maximum Guests]
FROM [Event];

SELECT 
   MIN(Rental_Price) AS [Minimum Rental Price]
FROM [Venue];
GO
-- 5 VIEW--
CREATE VIEW vw_BigConfirmedEvent  
AS
SELECT 
    E.Event_ID AS [Event Number],
    E.Event_Type AS [Category],
    E.Event_Date AS [Date],
    E.Guest_Count AS [Guests],
    E.Budget AS [Total Budget]
FROM [Event] AS E
WHERE E.[Status] = 'Confirmed' 
  AND E.Guest_Count > 200;
GO

SELECT * FROM vw_BigConfirmedEvent
ORDER BY [Total Budget]  DESC;
GO
DROP VIEW vw_BigConfirmedEvent;
GO

CREATE VIEW vw_CairoHall 
AS
SELECT 
    V.venue_id AS [Venue ID],
    V.venue_name AS [Hall Name],
    V.[Location] AS [City Area],
    V.Capacity AS [Max Capacity],
    V.Rental_Price AS [Price]
FROM Venue AS V
WHERE V.[Location] LIKE '%Cairo%' 
  AND V.Capacity BETWEEN 200 AND 300;
GO
SELECT * FROM vw_CairoHall
ORDER BY  [Price] ASC;
GO
 
CREATE VIEW vw_EventBudget  AS
SELECT Event_ID, Event_Type, Budget, [Status]
FROM [Event]
WHERE Budget > (SELECT AVG(Budget) FROM [Event]);
GO 

SELECT * FROM vw_EventBudget;
GO

CREATE VIEW vw_ConfirmedClient AS
SELECT client_id, first_name, last_name, phone
FROM client
WHERE client_id IN (
    SELECT Client_ID 
    FROM [Event] 
    WHERE [Status] = 'Confirmed'
);
GO
SELECT * FROM vw_ConfirmedClient;
GO
 
CREATE VIEW vw_VenueWithEvents
AS
SELECT
    V.venue_id AS [Venue ID],
    V.venue_name AS [Hall Name],
    V.[Location] AS [City Area],
    V.Capacity AS [Max Capacity],
    E.Event_ID AS [Event Number],
    E.Event_Type AS [Category],
    E.Event_Date AS [Date]
FROM Venue V
LEFT JOIN [Event] E
    ON V.venue_id = E.Venue_ID;
GO

SELECT * FROM vw_VenueWithEvents;  
GO
 
CREATE VIEW  vw_MiniVenuePrice AS
SELECT 
   MIN(Rental_Price) AS [Minimum Rental Price]
FROM [Venue];
GO
SELECT * FROM vw_MiniVenuePrice;
GO
 

CREATE VIEW vw_EventCountByStatus
AS
SELECT
    [Status],
    COUNT(*) AS [Number Of Events]
FROM [Event]
GROUP BY [Status];
GO
SELECT *
FROM vw_EventCountByStatus;
GO
  