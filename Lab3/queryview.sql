-- queryview.sql
-- FrequentFlyerSummary query finds average amount spent per reservation for each frequent flyer

SELECT
  passengerID,
  passengerName,
  totalReservations,
  (totalSpent::numeric / totalReservations) AS avgSpentPerReservation
FROM FrequentFlyerView;
-- added for clarity
--ORDER BY passengerID;

-- Before deletion:
/*
 passengerid | passengername | totalreservations | avgspentperreservation 
-------------+---------------+-------------------+------------------------
           1 | Alice Smith   |                 3 |   440.0000000000000000
           2 | Bob Johnson   |                 2 |   790.0000000000000000
           3 | Charlie Brown |                 2 |  1390.0000000000000000
           5 | Eve Adams     |                 2 |   160.0000000000000000
*/

-- Deletion:
DELETE FROM Reservation
WHERE reservationID = 5;


SELECT
  passengerID,
  passengerName,
  totalReservations,
  (totalSpent::numeric / totalReservations) AS avgSpentPerReservation
FROM FrequentFlyerView;
-- added for clarity
--ORDER BY passengerID;

-- After deletion:
/*
 passengerid | passengername | totalreservations | avgspentperreservation 
-------------+---------------+-------------------+------------------------
           1 | Alice Smith   |                 3 |   440.0000000000000000
           2 | Bob Johnson   |                 2 |   790.0000000000000000
           5 | Eve Adams     |                 2 |   160.0000000000000000
*/
