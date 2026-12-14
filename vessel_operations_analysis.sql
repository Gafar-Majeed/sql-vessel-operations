-- Analysing Vessel Operations and Terminal Performance Using SQL
-- Dataset: Kaggle vessel operations data (more than 10,000 records)
-- Table: Vessel (vessel_name, shipping_line, berth, crane, shift,
--        operation_date, moves)

-- Q1: Total operational records
SELECT COUNT(*) AS total_records
FROM Vessel;

-- Q2: Display the first 10 records
SELECT *
FROM Vessel
LIMIT 10;

-- Q3: Total number of records by shipping line
SELECT shipping_line,
       COUNT(*) AS total_records
FROM Vessel
GROUP BY shipping_line
ORDER BY total_records DESC;

-- Q4: All vessels and the total moves made by each vessel
SELECT vessel_name,
       SUM(moves) AS total_moves
FROM Vessel
GROUP BY vessel_name
ORDER BY total_moves DESC;

-- Q5: Retrieving all night shift records
SELECT *
FROM Vessel
WHERE shift = 'Night';

-- Q6: Identify high-move operations (more than 300 moves)
SELECT *
FROM Vessel
WHERE moves > 300;

-- Q7: List all shipping lines
SELECT DISTINCT shipping_line
FROM Vessel;

-- Q8: Analyse MAERSK operations
SELECT *
FROM Vessel
WHERE shipping_line = 'MAERSK';

-- Q9: Review vessel activity at Berth A1
SELECT vessel_name, berth
FROM Vessel
WHERE berth = 'A1';

-- Q10: Find vessels beginning with MSC
SELECT *
FROM Vessel
WHERE vessel_name LIKE 'MSC%';

-- Q11: Compare MSC and MAERSK operations
SELECT *
FROM Vessel
WHERE shipping_line = 'MSC'
   OR shipping_line = 'MAERSK';

-- Q12: Top 5 move records by shipping line
SELECT shipping_line, moves
FROM Vessel
ORDER BY moves DESC
LIMIT 5;

-- Q13: Calculate average moves
SELECT ROUND(AVG(moves), 0) AS average_move
FROM Vessel;

-- Q14: Calculate average moves per vessel
SELECT vessel_name,
       ROUND(AVG(moves), 0) AS average_move
FROM Vessel
GROUP BY vessel_name
ORDER BY average_move DESC;

-- Q15: Count vessels by berth
SELECT berth,
       COUNT(vessel_name) AS vessels
FROM Vessel
GROUP BY berth
ORDER BY vessels DESC;

-- Q16: Calculate total moves by crane
SELECT crane,
       SUM(moves) AS moves_per_crane
FROM Vessel
GROUP BY crane
ORDER BY moves_per_crane DESC;

-- Q17: Top 10 vessels by total moves
SELECT vessel_name,
       SUM(moves) AS total_moves
FROM Vessel
GROUP BY vessel_name
ORDER BY total_moves DESC
LIMIT 10;

-- Q18: Average moves per shipping line
SELECT shipping_line,
       ROUND(AVG(moves), 2) AS average_move
FROM Vessel
GROUP BY shipping_line
ORDER BY average_move DESC;

-- Q19: Retrieve all records from 2025
SELECT *
FROM Vessel
WHERE operation_date >= '2025-01-01'
  AND operation_date < '2026-01-01';

-- Q20: Identify highly utilised cranes
-- (cranes that handled more than 1,000 vessel operations)
SELECT crane,
       COUNT(vessel_name) AS vessels
FROM Vessel
GROUP BY crane
HAVING COUNT(vessel_name) > 1000
ORDER BY vessels DESC;

-- Q21: Analyse total moves by berth
SELECT berth,
       SUM(moves) AS total_moves
FROM Vessel
GROUP BY berth
ORDER BY total_moves DESC;

-- Q22: Identify high-performing vessels by moves
-- (average moves greater than 150)
SELECT vessel_name,
       ROUND(AVG(moves), 2) AS avg_moves
FROM Vessel
GROUP BY vessel_name
HAVING AVG(moves) > 150
ORDER BY avg_moves DESC;

-- Q23: Determine the crane with the highest average moves
SELECT crane,
       ROUND(AVG(moves), 2) AS highest_avg_move
FROM Vessel
GROUP BY crane
ORDER BY highest_avg_move DESC
LIMIT 1;

-- Q24: Find operations above average performance
SELECT *
FROM Vessel
WHERE moves > (
    SELECT AVG(moves)
    FROM Vessel
);

-- Q25: Identify the earliest operation date
SELECT MIN(operation_date) AS earliest_date
FROM Vessel;

-- Q26: Identify the latest operation date
SELECT MAX(operation_date) AS latest_date
FROM Vessel;

-- Q27: Calculate average moves by berth
SELECT berth,
       ROUND(AVG(moves), 1) AS average_moves
FROM Vessel
GROUP BY berth
ORDER BY average_moves DESC;
