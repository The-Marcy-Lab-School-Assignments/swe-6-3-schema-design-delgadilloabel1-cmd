-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
\c event_db;


-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS registrations;
DROP TABLE IF EXISTS events;
DROP TABLE IF EXISTS attendees;
DROP TABLE IF EXISTS venues;


-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

-- Venues
CREATE TABLE venues (
    venue_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100) NOT NULL,
    capacity INTEGER
);

-- Events 
CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    event_date DATE NOT NULL,
    venue_id INTEGER REFERENCES venues(venue_id)
);

-- Attendees
CREATE TABLE attendees (
    attendee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Registrations 
CREATE TABLE registrations (
    registration_id SERIAL PRIMARY KEY,
    attendee_id INTEGER REFERENCES attendees(attendee_id),
    event_id INTEGER REFERENCES events(event_id),
    registration_date DATE DEFAULT CURRENT_DATE,
    UNIQUE(attendee_id, event_id)
);


-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

-- Venues
INSERT INTO venues (name, location, capacity) VALUES
('Madison Square Garden', 'New York', 20000),
('Staples Center', 'Los Angeles', 18000),
('United Center', 'Chicago', 19500);

-- Events
INSERT INTO events (name, event_date, venue_id) VALUES
('Tech Conference', '2025-06-15', 1),
('Music Festival', '2025-07-20', 2),
('Basketball Finals', '2025-08-10', 3);

-- Attendees
INSERT INTO attendees (first_name, last_name, email) VALUES
('John', 'Doe', 'john@email.com'),
('Jane', 'Smith', 'jane@email.com'),
('Mike', 'Johnson', 'mike@email.com');

-- Registrations
INSERT INTO registrations (attendee_id, event_id) VALUES
(1, 1),
(1, 2),
(2, 2),
(3, 3);
