select u.name,u.email,u.phone,b.booking_date,b.seat_number,b.total_amount,b.booking_status from bookings b 
inner join users u on  u.user_id = b.user_id;

select u.name,b.seat_number,b.booking_status from bookings b left join users u on  u.user_id = b.user_id;

select ba.bus_number,ba.bus_type,o.operator_name from buses ba inner join bus_operators o on o.operator_id=ba.operator_id;

SELECT b.bus_number,r.source,r.destination FROM buses b INNER JOIN bus_schedules bs ON b.bus_id = bs.bus_id
INNER JOIN routes r ON bs.route_id = r.route_id;



SELECT u.name,b.bus_number,bs.travel_date,bs.fare FROM users u INNER JOIN bookings bk ON u.user_id = bk.user_id
INNER JOIN bus_schedules bs ON bk.schedule_id = bs.schedule_id INNER JOIN buses b ON bs.bus_id = b.bus_id;



SELECT  bo.operator_name,b.bus_number,b.bus_type FROM bus_operators bo INNER JOIN buses b ON bo.operator_id = b.operator_id;



SELECT  r.source,r.destination,b.bus_number,bs.departure_time FROM bus_schedules bs INNER JOIN routes r
ON bs.route_id = r.route_id INNER JOIN buses b ON bs.bus_id = b.bus_id;


SELECT u.name,r.source,r.destination,bk.total_amount FROM users u INNER JOIN bookings bk ON u.user_id = bk.user_id
INNER JOIN bus_schedules bs ON bk.schedule_id = bs.schedule_id INNER JOIN routes r ON bs.route_id = r.route_id;


SELECT bo.operator_name,b.bus_number,r.source,r.destination FROM bus_operators bo INNER JOIN buses b
ON bo.operator_id = b.operator_id INNER JOIN bus_schedules bs ON b.bus_id = bs.bus_id INNER JOIN routes r
ON bs.route_id = r.route_id;



SELECT u.name,b.bus_number,r.source,r.destination FROM users u INNER JOIN bookings bk ON u.user_id = bk.user_id
INNER JOIN bus_schedules bs ON bk.schedule_id = bs.schedule_id INNER JOIN buses b ON bs.bus_id = b.bus_id
INNER JOIN routes r ON bs.route_id = r.route_id WHERE bk.booking_status = 'Confirmed';

SELECT bo.operator_name, COUNT(b.bus_id) AS total_buses FROM bus_operators bo INNER JOIN buses b
ON bo.operator_id = b.operator_id GROUP BY bo.operator_name;

select u.name,count(b.user_id) from  bookings b inner join users u on u.user_id = b.user_id group by u.name;


SELECT u.name, SUM(b.total_amount) AS total_amount FROM users u INNER JOIN bookings b ON u.user_id = b.user_id
GROUP BY u.name;


SELECT bus_type, COUNT(bus_id) AS total_buses FROM buses GROUP BY bus_type;


SELECT r.source, r.destination, AVG(bs.fare) AS average_fare FROM routes r INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id GROUP BY r.source, r.destination;


SELECT r.source, r.destination, MAX(bs.fare) AS maximum_fare FROM routes r INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id GROUP BY r.source, r.destination;



SELECT r.source, r.destination, MIN(bs.fare) AS minimum_fare FROM routes r INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id GROUP BY r.source, r.destination;


SELECT booking_status, COUNT(booking_id) AS total_bookings FROM bookings GROUP BY booking_status;


SELECT r.source, r.destination, SUM(bk.total_amount) AS total_revenue FROM routes r INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id INNER JOIN bookings bk ON bs.schedule_id = bk.schedule_id GROUP BY r.source, r.destination;



SELECT r.source, r.destination, COUNT(bs.schedule_id) AS total_schedules FROM routes r INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id GROUP BY r.source, r.destination;

SELECT bo.operator_name, COUNT(b.bus_id) AS total_buses
FROM bus_operators bo
INNER JOIN buses b
ON bo.operator_id = b.operator_id
GROUP BY bo.operator_name
HAVING COUNT(b.bus_id) > 2;


SELECT u.name, COUNT(b.booking_id) AS total_bookings
FROM users u
INNER JOIN bookings b
ON u.user_id = b.user_id
GROUP BY u.name
HAVING COUNT(b.booking_id) > 2;


SELECT r.source, r.destination, AVG(bs.fare) AS average_fare
FROM routes r
INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id
GROUP BY r.source, r.destination
HAVING AVG(bs.fare) > 600;


SELECT booking_status, COUNT(booking_id) AS total_bookings
FROM bookings
GROUP BY booking_status
HAVING COUNT(booking_id) > 20;


SELECT u.name, SUM(b.total_amount) AS total_amount
FROM users u
INNER JOIN bookings b
ON u.user_id = b.user_id
GROUP BY u.name
HAVING SUM(b.total_amount) > 1500;


SELECT u.name, b.total_amount
FROM users u
INNER JOIN bookings b
ON u.user_id = b.user_id
WHERE b.total_amount > (
    SELECT AVG(total_amount)
    FROM bookings
);


SELECT b.bus_number, bs.fare
FROM buses b
INNER JOIN bus_schedules bs
ON b.bus_id = bs.bus_id
WHERE bs.fare = (
    SELECT MAX(fare)
    FROM bus_schedules
);


SELECT u.name, COUNT(b.booking_id) AS total_bookings
FROM users u
INNER JOIN bookings b
ON u.user_id = b.user_id
GROUP BY u.name
HAVING COUNT(b.booking_id) = (
    SELECT MAX(total_bookings)
    FROM (
        SELECT COUNT(booking_id) AS total_bookings
        FROM bookings
        GROUP BY user_id
    ) AS booking_count
);



SELECT r.source, r.destination, AVG(bs.fare) AS average_fare
FROM routes r
INNER JOIN bus_schedules bs
ON r.route_id = bs.route_id
GROUP BY r.source, r.destination
HAVING AVG(bs.fare) = (
    SELECT MAX(average_fare)
    FROM (
        SELECT AVG(fare) AS average_fare
        FROM bus_schedules
        GROUP BY route_id
    ) AS route_fares
);


-- 30. Users who booked the same route as Arun
SELECT DISTINCT u.name
FROM users u
INNER JOIN bookings b
ON u.user_id = b.user_id
INNER JOIN bus_schedules bs
ON b.schedule_id = bs.schedule_id
WHERE bs.route_id IN (
    SELECT bs2.route_id
    FROM users u2
    INNER JOIN bookings b2
    ON u2.user_id = b2.user_id
    INNER JOIN bus_schedules bs2
    ON b2.schedule_id = bs2.schedule_id
    WHERE u2.name = 'Arun'
)
AND u.name <> 'Arun';

