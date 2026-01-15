-- QUERY 5
SELECT
    fca.flightID AS theFlightID,
    fca.crewID   AS theCrewID
FROM FlightCrewAssignment fca
JOIN Flight f ON fca.flightID = f.flightID
WHERE f.actualDeparture = (
    SELECT MIN(actualDeparture)
    FROM Flight
);
