-- traffic_schema.sql
-- Define the table for traffic observations
CREATE TABLE IF NOT EXISTS traffic_observations (
    obs_id INTEGER PRIMARY KEY AUTOINCREMENT,
    corridor TEXT NOT NULL,               -- e.g. "Corridor A"
    obs_timestamp DATETIME NOT NULL,      -- observation timestamp
    vehicle_count INTEGER NOT NULL,        -- number of vehicles observed
    avg_speed REAL NOT NULL,               -- average speed (km/h)
    delay_seconds INTEGER NOT NULL,        -- observed delay (seconds)
    signal_state TEXT NOT NULL             -- e.g. "GREEN", "YELLOW", "RED"
);
