DROP SCHEMA IF EXISTS Lab2 CASCADE;
CREATE SCHEMA Lab2;

CREATE TABLE Passenger (
    passengerID       INTEGER PRIMARY KEY,
    passengerName     VARCHAR(40) NOT NULL,
    email             VARCHAR(40),
    dateOfBirth       DATE,
    frequentFlyer     CHAR(1),
    UNIQUE (passengerName, email)
);

CREATE TABLE Airport (
    airportCode       CHAR(3) PRIMARY KEY,
    city              VARCHAR(40) NOT NULL,
    country           VARCHAR(40),
    numRunways        INTEGER,
    avgDelayMinutes   INTEGER,
    UNIQUE (city, country)
);

CREATE TABLE Flight (
    flightID           INTEGER PRIMARY KEY,
    departureAirport   CHAR(3),
    arrivalAirport     CHAR(3),
    scheduledDeparture TIMESTAMP,
    scheduledArrival   TIMESTAMP,
    actualDeparture    TIMESTAMP NOT NULL,
    actualArrival      TIMESTAMP NOT NULL,
    aircraftType       VARCHAR(40),
    FOREIGN KEY (departureAirport) REFERENCES Airport(airportCode),
    FOREIGN KEY (arrivalAirport)   REFERENCES Airport(airportCode)
);

CREATE TABLE CrewMember (
    crewID            INTEGER PRIMARY KEY,
    crewName          VARCHAR(40) NOT NULL,
    crewRole          VARCHAR(40),
    yearsExperience   INTEGER,
    UNIQUE (crewName)
);

-- bookingDate, paymentMethod, passengerID are allowed to be NULL
-- the UNIQUE constraint only prevents duplicates when all three are non-NULL.
CREATE TABLE Reservation (
    reservationID     INTEGER PRIMARY KEY,
    passengerID       INTEGER,
    flightID          INTEGER,
    bookingDate       DATE,
    seatClass         CHAR(1),
    ticketPrice       NUMERIC(9,2),
    paymentMethod     VARCHAR(40),
    FOREIGN KEY (passengerID) REFERENCES Passenger(passengerID),
    FOREIGN KEY (flightID) REFERENCES Flight(flightID),
    UNIQUE (bookingDate, paymentMethod, passengerID)
);

CREATE TABLE CheckIn (
    reservationID     INTEGER,
    passengerID       INTEGER,
    checkInTime       TIMESTAMP,
    bagCount          INTEGER,
    seatNumber        VARCHAR(40),
    PRIMARY KEY (reservationID, passengerID),
    FOREIGN KEY (reservationID) REFERENCES Reservation(reservationID),
    FOREIGN KEY (passengerID)   REFERENCES Passenger(passengerID)
);

CREATE TABLE FlightCrewAssignment (
    flightID          INTEGER,
    crewID            INTEGER,
    compensation      NUMERIC(9,2),
    PRIMARY KEY (flightID, crewID),
    FOREIGN KEY (flightID) REFERENCES Flight(flightID),
    FOREIGN KEY (crewID)   REFERENCES CrewMember(crewID)
);
