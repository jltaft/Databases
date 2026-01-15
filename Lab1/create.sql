DROP SCHEMA Lab1 CASCADE;
CREATE SCHEMA Lab1;

ALTER ROLE cse180 SET SEARCH_PATH to Lab1;

DROP SCHEMA IF EXISTS Lab1 CASCADE;
CREATE SCHEMA Lab1;

CREATE TABLE Passenger (
    passengerID       INTEGER PRIMARY KEY,
    passengerName     VARCHAR(40),
    email             VARCHAR(40),
    dateOfBirth       DATE,
    frequentFlyer     CHAR(1)
);

CREATE TABLE Airport (
    airportCode       CHAR(3) PRIMARY KEY,
    city              VARCHAR(40),
    country           VARCHAR(40),
    numRunways        INTEGER,
    avgDelayMinutes   INTEGER
);

CREATE TABLE Flight (
    flightID          INTEGER PRIMARY KEY,
    departureAirport  CHAR(3),
    arrivalAirport    CHAR(3),
    scheduledDeparture TIMESTAMP,
    scheduledArrival   TIMESTAMP,
    actualDeparture    TIMESTAMP,
    actualArrival      TIMESTAMP,
    aircraftType       VARCHAR(40),
    FOREIGN KEY (departureAirport) REFERENCES Airport(airportCode),
    FOREIGN KEY (arrivalAirport) REFERENCES Airport(airportCode)
);

CREATE TABLE CrewMember (
    crewID            INTEGER PRIMARY KEY,
    crewName          VARCHAR(40),
    crewRole          VARCHAR(40),
    yearsExperience   INTEGER
);

CREATE TABLE Reservation (
    reservationID     INTEGER PRIMARY KEY,
    passengerID       INTEGER,
    flightID          INTEGER,
    bookingDate       DATE,
    seatClass         CHAR(1),
    ticketPrice       NUMERIC(9,2),
    paymentMethod     VARCHAR(40),
    FOREIGN KEY (passengerID) REFERENCES Passenger(passengerID),
    FOREIGN KEY (flightID) REFERENCES Flight(flightID)
);

CREATE TABLE CheckIn (
    reservationID     INTEGER,
    passengerID       INTEGER,
    checkInTime       TIMESTAMP,
    bagCount          INTEGER,
    seatNumber        VARCHAR(40),
    PRIMARY KEY (reservationID, passengerID),
    FOREIGN KEY (reservationID) REFERENCES Reservation(reservationID),
    FOREIGN KEY (passengerID) REFERENCES Passenger(passengerID)
);

CREATE TABLE FlightCrewAssignment (
    flightID          INTEGER,
    crewID            INTEGER,
    compensation      NUMERIC(9,2),
    PRIMARY KEY (flightID, crewID),
    FOREIGN KEY (flightID) REFERENCES Flight(flightID),
    FOREIGN KEY (crewID) REFERENCES CrewMember(crewID)
);