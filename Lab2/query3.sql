-- QUERY 3
SELECT DISTINCT
    fca.crewID AS theCrewID
FROM FlightCrewAssignment fca
JOIN Flight f ON fca.flightID = f.flightID
JOIN CrewMember c ON fca.crewID = c.crewID
WHERE c.crewName <> 'Sophia Kim'
GROUP BY fca.crewID, f.aircraftType
HAVING COUNT(DISTINCT f.flightID) >= 2;