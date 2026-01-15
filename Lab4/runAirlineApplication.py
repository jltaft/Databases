#  runAirlineApplication.py
#
#! /usr/bin/env python
#  runAirlineApplication Solution
from datetime import datetime
import psycopg2, sys

# The three Python functions for Lab4 should appear below.
# Write those functions, as described in Lab4 Section 5 (and Section 6,
# which describes the Stored Function used by the third Python function).
#
# Write the tests of those function in main, as described in Section 7
# of Lab4.


 # countNumberOfDepartingPassengers (myConn, departureAirport):
 # The airline needs to know how many unique customers have departed from a given airport.
 # The Reservation table tells us about reservations made by a passenger(passengerID) for a given flight(flightID), while the Flight table tells us about the flights(flightID) that departed from a given airport(departureAirport).
 #
 # Besides the database connection, the countNumberOfDepartingPassengers function has one parameter, an integer, departureAirport.
 #
 # We want to count the number of different passengers that left a particular airport. The function countNumberOfDepartingPassengers() should count the number of different passengers who have departed an airport by the parameter departureAirport. The function should return the count.
 #
 # countNumberOfDepartingPassengers returns that value.
 #
 # For more details, including error handling and return codes, see the Lab4 pdf.

def countNumberOfDepartingPassengers (myConn, departureAirport):
    cur = myConn.cursor()
    try:
        # check if airport exists
        cur.execute("SELECT 1 FROM Airport WHERE airportCode = %s;", (departureAirport,))
        if cur.fetchone() is None:
            return -1

        # count passengerID for reservations on flights departing that airport
        cur.execute(
            """
            SELECT COUNT(DISTINCT r.passengerID)
            FROM Reservation r
            JOIN Flight f ON f.flightID = r.flightID
            WHERE f.departureAirport = %s;
            """,
            (departureAirport,),
        )
        # returns single row
        (cnt,) = cur.fetchone()
        return int(cnt) if cnt is not None else 0
    # error handling
    except Exception as e:
        print(f"ERROR in countNumberOfDepartingPassengers({departureAirport}): {e}", file=sys.stderr)
        return -1
    finally:
        cur.close()
# end countNumberOfDepartingPassengers


# updateReservationPayment (myConn, departureDate):
# In the Reservation table, the value of paymentMethod corresponds to the method that a passenger used to pay for the reservation. These correspond to credit codes (V, M, A, D). These are the only values in the Lab4 load data.
# Besides the database connection, updateReservationPayment has another parameter, departureDate, which is a string formatted as YEAR-MONTH-DAY or YYYY-MM-DD.
# If departureDate matches the date of the scheduledDeparture timestamp field in the Flight table, then the paymentMethod field in the Reservation table should have ‘REIMBURSED <departureDate>’ appended at the end. 
#If the year in departureDate is less than(<) 2025 or greater than (>) 2025, then no changes should be made to any status values, and updateReservationPayment should return -1.
#
# updateReservationPayment should return the number of reservations whose payment method was updated.
#
# For more details, including error handling, see the Lab4 pdf.

def updateReservationPayment (myConn, departureDate):
	# check if year is 2025
    try:
        year = int(str(departureDate).split("-")[0])
    except Exception:
        return -1
    if year != 2025:
        return -1

    cur = myConn.cursor()
    try:
    	# update Reservation rows that match flights on given date
        cur.execute(
            """
            UPDATE Reservation r
            SET paymentMethod = COALESCE(r.paymentMethod, '') || ' REIMBURSED ' || %s
            FROM Flight f
            WHERE r.flightID = f.flightID
              AND DATE(f.scheduledDeparture) = %s::date;
            """,
            (departureDate, departureDate),
        )
        # return number of rows updated
        return cur.rowcount
    # error handling
    except Exception as e:
        print(f"ERROR in updateReservationPayment({departureDate}): {e}", file=sys.stderr)
        return -1
    finally:
        cur.close()

# end updateOrderStatus


# promoteCrewMembers(crewAssignments, minYearsExperience)

# The airlines want’s to promote crew members according to new seniority policy reliant on number of assignments and years of experience
#
# Besides the database connection, this Python function has two other parameters, crewAssignments and minYearsExperience which are both integers.
#
# promoteCrewMembers invokes a Stored Function, promoteCrewMembersFunction, that you will need to implement and store in the database according to the description in Section 6. The stored function promoteCrewMembersFunction has the same parameters assignments and years as the promoteCrewMembers (but the database connection is not a parameters for the stored function), and promoteCrewMembersFunction returns an integer.
#
# Section 6 tells you how to apply the promotions, and explains the integer value that promoteCrewMembersFunction returns. The promoteCrewMembers Python function returns the same integer value that the promoteCrewMembersFunction stored function returns.
#
# promoteCrewMembersFunction doesn’t print anything. The promoteCrewMembers function must only invoke the stored function promoteCrewMembersFunction, which does all of the work for this part of the assignment; promoteCrewMembers should not do any of the work itself.
#
# For more details, see the Lab4 pdf.

def promoteCrewMembers (myConn, crewAssignments, minYearsExperience):

    try:
        myCursor = myConn.cursor()
        sql = "SELECT promoteCrewMembersFunction(%s, %s)"
        myCursor.execute(sql, (crewAssignments, minYearsExperience))
    except:
        print("Call of promoteCrewMembers with arguments", crewAssignments, minYearsExperience, "had error", file=sys.stderr)
        myCursor.close()
        myConn.close()
        sys.exit(-1)

    row = myCursor.fetchone()
    myCursor.close()
    return(row[0])

#end promoteCrewMembers


def main():
    port = "5432"
    userID = "cse180"
    pwd = "database4me"

    # Try to make a connection to the database
    try:
        myConn = psycopg2.connect(port=port, user=userID, password=pwd)
    except:
        print("Connection to database failed", file=sys.stderr)
        sys.exit(-1)
        
    # We're making every SQL statement a transaction that commits.
    # Don't need to explicitly begin a transaction.
    # Could have multiple statement in a transaction, using myConn.commit when we want to commit.
    
    myConn.autocommit = True
    
    # There are other correct ways of writing all of these calls correctly in Python.
        
    # Perform tests of countNumberOfDepartingPassengers, as described in Section 6 of Lab4.
    # Print their outputs (including error outputs) here, not in countNumberOfDepartingPassengers.
    # You may use a Python method to help you do the printing.
    for code in ["LAX", "ATL", "EWR", "SFO", "SJC"]:
        result = countNumberOfDepartingPassengers(myConn, code)
        if result >= 0:
            print(f"Number of passengers for airport {code} is {result}")
        else:
            print(f"Error counting passengers for airport {code}: airport code not found")
        print()

    # Perform tests of updateReservationPayment, as described in Section 6 of Lab4.
    # Print their outputs (including error outputs) here, not in updateReservationPayment.
    # You may use a Python method to help you do the printing.
    for d in ["2025-10-8", "2025-10-9", "2026-10-10", "2025-10-10"]:
        result = updateReservationPayment(myConn, d)
        if result < 0:
            print(f"Error in updateReservationPayment for departureDate {d}: invalid date/year")
        else:
            print(
                "Number of Reservations whose paymentMethod values were updated by "
                f"updateReservationPayment is {result}"
            )
        print()

    # Perform tests of promoteCrewMembers, as described in Section 6 of Lab4,
    # Print their outputs (including error outputs) here, not in promoteCrewMembers.
    # You may use a Python method to help you do the printing.
    for crewAssignments, minYearsExperience in [(4, 10), (5, 0), (0, 0), (2, 5), (1, 2)]:
        result = promoteCrewMembers(myConn, crewAssignments, minYearsExperience)
        if result >= 0:
            print(
                f"Number of promotions for crewAssignments {crewAssignments} and "
                f"minYearsExperience {minYearsExperience} is {result}"
            )
        else:
            print(
                f"Error in promoteCrewMembers for crewAssignments {crewAssignments} and "
                f"minYearsExperience {minYearsExperience}: invalid arguments"
            )
        print()

  	
    myConn.close()
    sys.exit(0)
#end

#------------------------------------------------------------------------------
if __name__=='__main__':

    main()

# end
