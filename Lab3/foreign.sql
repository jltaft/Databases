-- foreign.sql
-- Add foreign key constraints 

-- 1
ALTER TABLE Reservation
ADD CONSTRAINT fk_reservation_passenger
  FOREIGN KEY (passengerID)
  REFERENCES Passenger(passengerID)
  ON DELETE SET NULL
  ON UPDATE CASCADE;
 
 -- 2 
ALTER TABLE Reservation
ADD CONSTRAINT fk_reservation_flight
  FOREIGN KEY (flightID)
  REFERENCES Flight(flightID)
  ON DELETE RESTRICT
  ON UPDATE CASCADE;

-- 3
ALTER TABLE CheckIn
ADD CONSTRAINT fk_checkin_reservation
  FOREIGN KEY (reservationID)
  REFERENCES Reservation(reservationID)
  ON DELETE CASCADE
  ON UPDATE CASCADE;
