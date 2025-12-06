Use OLASS

CREATE TABLE OL (
    ID INT PRIMARY KEY IDENTITY,
    Username VARCHAR(100),
    Email VARCHAR(100),
    Password VARCHAR(100),
    Conform_Password VARCHAR(100)
);
select * from OL;
drop table OL;
delete OL where id = 5;

CREATE TABLE OL1 (
    ID INT PRIMARY KEY IDENTITY,
    Pick VARCHAR(100),
    Dropp VARCHAR(100),
    Carss VARCHAR(100),
    Distancess FLOAT,
    Fairs FLOAT,
    Statuss VARCHAR(100),
    UserID INT,
    FOREIGN KEY (UserID) REFERENCES OL(ID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

select * from OL1;

drop table OL1;

CREATE TABLE Rentals (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    Carss NVARCHAR(50),
    Hours INT,
    Fairs DECIMAL(10,2),
    Statuss NVARCHAR(20)
);

select * from Rentals;
drop table IntercityRides;

CREATE TABLE IntercityRides (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Pickup VARCHAR(100),
    Destination VARCHAR(100),
    Fare INT,
    RideDate DATETIME DEFAULT GETDATE()
)

select * from IntercityRides;
INSERT INTO IntercityRides (FromLocation, ToLocation, Distance, Price) VALUES
('Thane', 'Lonavla', 84, 999),
('Mumbai', 'Pune', 150, 1499),
('Thane', 'Mahabaleshwar', 239, 1899),
('Pune', 'Nashik', 210, 1699),
('Mumbai', 'Mahabaleshwar', 263, 1999);



CREATE TABLE Rides (
    RideID INT IDENTITY(1,1) PRIMARY KEY,
    Place NVARCHAR(200) NOT NULL,
    ImageUrl NVARCHAR(500) NULL,
    DistanceKm DECIMAL(9,2) NOT NULL,
    BaseFare DECIMAL(10,2) NOT NULL,
    SeatsAvailable INT NOT NULL DEFAULT 0,
    DepartureDate DATETIME NULL,
    IsActive BIT NOT NULL DEFAULT 1
);


CREATE TABLE SeniorRides (
    RideID INT IDENTITY PRIMARY KEY,
    UserID INT,
    Name VARCHAR(100),
    Age INT,
    Pickup VARCHAR(100),
    DropLocation VARCHAR(100),
    RideDate DATE,
    Fare DECIMAL(10,2),
    Status VARCHAR(20)
);



ALTER TABLE SeniorRides
ADD Kilometers DECIMAL(10,2) NULL;

select * from SeniorRides;

drop table SeniorRides;


drop table Rides;

-- sample
INSERT INTO Rides (Place, ImageUrl, DistanceKm, BaseFare, SeatsAvailable, DepartureDate)
VALUES
('Lonavala','images/slide1.jpg',85,999,6,'2025-12-20 08:00:00'),
('Matheran','images/slide2.jpg',120,1299,4,'2025-12-20 09:00:00'),
('Mahabaleshwar','images/slide3.png',260,1499,3,'2025-12-21 07:30:00'),
('Taj-Mahal','images/TajMahal.jfif',360,2499,5,'2025-12-24 07:58:00'),
('Taj-Hotel','images/Taj.jpg',85,1600,6,'2025-12-20 08:00:00'),
('Maren-line','images/Marin.jpg',90,1800,6,'2025-12-20 08:30:00'),
('Puna','images/pune.jpg',200,5000,6,'2025-12-30 08:30:00'),
('Kashi-Varanasi','images/kashi-varanasi.png',1500,15000,10,'2025-12-30 08:30:00');


CREATE TABLE UserRideStatus (
    ID INT IDENTITY PRIMARY KEY,
    UserID INT,
    RideID INT,
    Status VARCHAR(20) -- Booked / Cancelled
)

select * from UserRideStatus;



CREATE TABLE Bookings (
    BookingID INT IDENTITY(1,1) PRIMARY KEY,
    RideID INT NOT NULL,
    Pickup VARCHAR(200),
    Destination VARCHAR(200),
    BookedAt DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (RideID) REFERENCES Rides(RideID)
);


Select  * from Bookings;

drop table Bookings;


CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    OrderName VARCHAR(200),
    Amount DECIMAL(10,2),
    OrderDate DATETIME DEFAULT GETDATE(),
    Status VARCHAR(50),
    ImageUrl VARCHAR(500)
);
select * from Orders;