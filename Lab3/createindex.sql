-- createindex.sql

CREATE INDEX ReservationIndex
  ON Reservation (seatClass, ticketPrice);
