-- unittests.sql

/*
  Foreign key violation tests
*/
-- violating statements should have errors when run

-- 1: Reservation -> Passenger foreign key
-- reservation references a non-existent passengerID
-- Should raise a foreign key violation 
INSERT INTO Reservation (
  reservationID, passengerID, flightID, bookingDate, seatClass, ticketPrice, paymentMethod
)
VALUES (
  1001, 
  999,   
  1,
  CURRENT_DATE,
  'E',
  100.00,
  'Credit'
);

-- 2: Violate Reservation -> Flight foreign key
-- reservation references a non-existent flightID
-- passengerID NULL to avoid triggering passenger FK
INSERT INTO Reservation (
  reservationID, passengerID, flightID, bookingDate, seatClass, ticketPrice, paymentMethod
)
VALUES (
  1002,
  NULL,
  999, 
  CURRENT_DATE,
  'E',
  120.00,
  'Credit'
);

-- 3: Violate CheckIn -> Reservation foreign key
-- Insert CheckIn tuple where reservationID does not exist
INSERT INTO CheckIn (
  reservationID, passengerID, checkInTime, bagCount, seatNumber
)
VALUES (
  999, 
  1,
  CURRENT_TIMESTAMP,
  1,
  '00A'
);

/*
  General constraint unit tests (2 tests per constraint)
*/
-- (Limit 1 to prevent hard coding)

-- airportRunwaysPositive
-- Meets constraint: set numRunways to a positive value
UPDATE Airport
SET numRunways = 1
WHERE airportCode = 'LAX';

-- Violates constraint: set numRunways to 0 
UPDATE Airport
SET numRunways = 0
WHERE airportCode = 'LAX';

-- validAircraftType
-- Meets constraint: set to an allowed aircraft type
UPDATE Flight
SET aircraftType = 'Boeing 737'
WHERE flightID = 1;

-- Violates constraint: set to an invalid aircraft type 
UPDATE Flight
SET aircraftType = 'Cessna 172'
WHERE flightID = 1;

-- ifNullPriceThenNullMethod
-- Meets constraint: set ticketPrice=NULL and paymentMethod=NULL
UPDATE Reservation
SET ticketPrice = NULL, paymentMethod = NULL
WHERE reservationID = 10;

-- Violates constraint: set ticketPrice=NULL but paymentMethod non-NULL 
UPDATE Reservation
SET ticketPrice = NULL, paymentMethod = 'Credit Card'
WHERE reservationID = 10;
