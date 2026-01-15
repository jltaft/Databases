-- promoteCrewMembersFunction.pgsql
--
CREATE OR REPLACE FUNCTION promoteCrewMembersFunction(
    crewAssignments INTEGER,
    minYearsExperience INTEGER
)
RETURNS INTEGER
LANGUAGE plpgsql
AS $$
DECLARE
	-- stores number of updated rows
    promoted_count INTEGER := 0;
BEGIN
    -- invalid inputs
    IF crewAssignments IS NULL OR minYearsExperience IS NULL THEN
        RETURN -1;
    END IF;

    IF crewAssignments < 0 OR minYearsExperience < 0 THEN
        RETURN -1;
    END IF;

    IF (crewAssignments + minYearsExperience) <= 0 THEN
        RETURN -1;
    END IF;

    -- promote eligible crew members exactly once
    WITH eligible AS (
        SELECT cm.crewID
        FROM CrewMember cm
        LEFT JOIN FlightCrewAssignment fca
               ON fca.crewID = cm.crewID
    	-- group by crew member to count their assignments
        GROUP BY cm.crewID, cm.crewRole, cm.yearsExperience
        HAVING COUNT(fca.flightID) >= crewAssignments
           AND cm.yearsExperience >= minYearsExperience
           -- do not promote if they have "Senior " prefix
           AND (cm.crewRole IS NULL OR cm.crewRole NOT LIKE 'Senior %')
           -- also excludes exact "Senior " for other cases
           AND (cm.crewRole IS NULL OR cm.crewRole <> 'Senior')
    )
    UPDATE CrewMember cm
    SET crewRole =
        CASE
            WHEN cm.crewRole IS NULL THEN 'Senior'
            -- keep as is if already "Senior " (eligible should filter)
            WHEN cm.crewRole LIKE 'Senior %' OR cm.crewRole = 'Senior' THEN cm.crewRole
            ELSE 'Senior ' || cm.crewRole
        END
    FROM eligible e
    WHERE cm.crewID = e.crewID;
	-- ROW_COUNT is number of rows updated
    GET DIAGNOSTICS promoted_count = ROW_COUNT;
    RETURN promoted_count;
END;
$$;
