-- createview.sql
-- Makes a view FrequentFlyerView that identifies passengers who have 2 or more reservations
CREATE OR REPLACE VIEW FrequentFlyerView AS
SELECT
  p.passengerID,
  p.passengerName,
  COUNT(r.reservationID)       AS totalReservations,
  SUM(r.ticketPrice)           AS totalSpent
FROM Passenger p
JOIN Reservation r
  ON p.passengerID = r.passengerID
GROUP BY p.passengerID, p.passengerName
HAVING COUNT(r.reservationID) >= 2;