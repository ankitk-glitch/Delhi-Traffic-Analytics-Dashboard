CREATE DATABASE traffic_db;
USE traffic_db;

CREATE TABLE traffic_counts (
  record_id INT PRIMARY KEY,
  date DATE,
  hour INT,
  approach VARCHAR(10),
  vehicle_type VARCHAR(20),
  count INT,
  pcu_count DECIMAL(6,2)
);

CREATE TABLE signal_timing (
  phase_id INT PRIMARY KEY,
  approach VARCHAR(10),
  movement VARCHAR(20),
  green_time INT,
  yellow_time INT,
  red_time INT,
  cycle_length INT
);

CREATE TABLE delays_observed (
  record_id INT PRIMARY KEY,
  date DATE,
  hour INT,
  approach VARCHAR(10),
  delay_sec INT
);

SELECT*FROM delays_observed;


SELECT hour, approach,
  SUM(pcu_count) AS total_pcu,
  SUM(count) AS vehicle_count
FROM traffic_counts
GROUP BY hour, approach
ORDER BY hour, approach;

SELECT hour,
  SUM(pcu_count) AS total_pcu,
  RANK() OVER (ORDER BY SUM(pcu_count) DESC) AS volume_rank
FROM traffic_counts
GROUP BY hour
ORDER BY total_pcu DESC
LIMIT 5;

SELECT 
  d.hour,
  d.approach,
  ROUND(AVG(d.delay_sec), 1) AS avg_delay_sec,
  CASE 
    WHEN AVG(d.delay_sec) < 10 THEN 'A'
    WHEN AVG(d.delay_sec) < 20 THEN 'B'
    WHEN AVG(d.delay_sec) < 35 THEN 'C'
    WHEN AVG(d.delay_sec) < 55 THEN 'D'
    WHEN AVG(d.delay_sec) < 80 THEN 'E'
    ELSE 'F'
  END AS los_grade
FROM delays_observed d
GROUP BY d.hour, d.approach
ORDER BY d.hour;

SELECT 
  approach, movement,
  green_time,
  cycle_length,
  ROUND(green_time * 100.0 / cycle_length, 1) AS green_split_pct,
  CASE 
    WHEN green_time * 1.0 / cycle_length < 0.15 THEN 'Critical — underprovided'
    WHEN green_time * 1.0 / cycle_length < 0.30 THEN 'Low'
    ELSE 'Adequate'
  END AS signal_status
FROM signal_timing;