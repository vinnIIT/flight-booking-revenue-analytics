# ==============================
# KPI QUERIES
# ==============================

TOTAL_REVENUE = """
SELECT SUM(ticket_price_paid) AS revenue
FROM bookings;
"""

TOTAL_BOOKINGS = """
SELECT COUNT(*) AS bookings
FROM bookings;
"""

TOTAL_PASSENGERS = """
SELECT COUNT(*) AS passengers
FROM passengers;
"""

TOTAL_FLIGHTS = """
SELECT COUNT(*) AS flights
FROM flights;
"""

TOTAL_AIRLINES = """
SELECT COUNT(*) AS airlines
FROM airlines;
"""

AVERAGE_TICKET_PRICE = """
SELECT AVG(ticket_price_paid) AS avg_ticket
FROM bookings;
"""

# ==============================
# CHART QUERIES
# ==============================

AIRLINE_REVENUE = """
SELECT
    a.airline_name,
    SUM(b.ticket_price_paid) AS revenue
FROM bookings b
JOIN flights f
ON b.flight_id = f.flight_id
JOIN airlines a
ON f.airline_id = a.airline_id
GROUP BY a.airline_name
ORDER BY revenue DESC;
"""

PAYMENT_METHOD = """
SELECT
payment_method,
COUNT(*) AS total
FROM payments
GROUP BY payment_method;
"""

BOOKING_TREND = """
SELECT
booking_date,
COUNT(*) AS total_bookings
FROM bookings
GROUP BY booking_date
ORDER BY booking_date;
"""

SEAT_CLASS = """
SELECT
seat_class,
COUNT(*) AS total
FROM bookings
GROUP BY seat_class;
"""

# ==============================
# ROUTE ANALYSIS
# ==============================

ROUTE_BOOKINGS = """
SELECT
    CONCAT(f.origin_airport, ' → ', f.destination_airport) AS route,
    COUNT(b.booking_id) AS total_bookings
FROM bookings b
JOIN flights f
    ON b.flight_id = f.flight_id
GROUP BY f.origin_airport, f.destination_airport
ORDER BY total_bookings DESC
LIMIT 10;
"""


# ==============================
# AIRPORT TRAFFIC ANALYSIS
# ==============================

AIRPORT_TRAFFIC = """
SELECT
    airport,
    departures,
    arrivals,
    (departures + arrivals) AS total_traffic
FROM (
    SELECT
        airport,
        SUM(departures) AS departures,
        SUM(arrivals) AS arrivals
    FROM (
        SELECT
            origin_airport AS airport,
            COUNT(*) AS departures,
            0 AS arrivals
        FROM flights
        GROUP BY origin_airport

        UNION ALL

        SELECT
            destination_airport AS airport,
            0 AS departures,
            COUNT(*) AS arrivals
        FROM flights
        GROUP BY destination_airport
    ) AS airport_data
    GROUP BY airport
) AS airport_summary
ORDER BY total_traffic DESC
LIMIT 10;
"""