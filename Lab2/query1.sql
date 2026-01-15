-- QUERY 1
SELECT
    p.passengerName    AS thePassengerName,
    f.departureAirport AS theAirportCode,
    r.ticketPrice      AS theTicketPrice
FROM Reservation r
JOIN Passenger p ON r.passengerID = p.passengerID
JOIN Flight f     ON r.flightID     = f.flightID
JOIN Airport a    ON f.departureAirport = a.airportCode
WHERE p.passengerName LIKE 'R%'
  AND a.numRunways = 12
  AND r.ticketPrice > 40.00;