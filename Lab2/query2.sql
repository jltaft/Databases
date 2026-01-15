-- QUERY 2
SELECT
    p.passengerID AS thePassengerID,
    p.dateOfBirth AS theDateOfBirth
FROM Passenger p
WHERE p.passengerID IN (
    SELECT DISTINCT r.passengerID
    FROM Reservation r
    WHERE r.paymentMethod = 'V'
)
AND p.passengerID NOT IN (
    SELECT DISTINCT r.passengerID
    FROM Reservation r
    WHERE r.ticketPrice > 100.00
)
ORDER BY theDateOfBirth DESC, thePassengerID ASC;
