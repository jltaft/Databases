-- jltaft 1999551
-- combine.sql
-- Combine data from UpdateReservation into Reservation
-- Update existing Reservation rows and insert new Reservation rows when reservationID does not exist

UPDATE Reservation r
SET
  seatClass = u.seatClass,
  ticketPrice = u.ticketPrice,
  paymentMethod = 'Credit Card'
FROM UpdateReservation u
WHERE r.reservationID = u.reservationID;

-- Insert new reservations 
INSERT INTO Reservation (
  reservationID,
  passengerID,
  flightID,
  bookingDate,
  seatClass,
  ticketPrice,
  paymentMethod
)
SELECT
  u.reservationID,
  NULL AS passengerID,
  NULL AS flightID,
  CURRENT_DATE AS bookingDate,
  u.seatClass,
  u.ticketPrice,
  'Credit Card' AS paymentMethod
FROM UpdateReservation u
WHERE NOT EXISTS (
  SELECT 1 FROM Reservation r WHERE r.reservationID = u.reservationID
);

