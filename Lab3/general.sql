-- general.sql

-- 1
ALTER TABLE Airport
ADD CONSTRAINT airportRunwaysPositive
  CHECK (numRunways > 0);

-- 2
ALTER TABLE Flight
ADD CONSTRAINT validAircraftType
  CHECK (
    aircraftType IN ('Boeing 737','Airbus A320','Boeing 777','Airbus A380')
    OR aircraftType IS NULL
  );

-- 3
ALTER TABLE Reservation
ADD CONSTRAINT ifNullPriceThenNullMethod
  CHECK (
    ticketPrice IS NOT NULL
    OR paymentMethod IS NULL
  );
