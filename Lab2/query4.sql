-- QUERY 4
SELECT
    r.flightID    AS theFlightID,
    ci.checkInTime AS theCheckInTime
FROM CheckIn ci
JOIN Reservation r ON ci.reservationID = r.reservationID
JOIN Flight f      ON r.flightID = f.flightID
JOIN Airport a     ON f.departureAirport = a.airportCode
WHERE r.seatClass = 'F'
  AND DATE(ci.checkInTime) >= DATE '2024-01-12'
  AND a.city LIKE '%en%'
  AND ci.bagCount >= 2
  AND r.paymentMethod IS NULL;