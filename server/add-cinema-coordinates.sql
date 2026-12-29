-- Adds map coordinates to an existing database without deleting any data.
-- Safe to run more than once. New databases get these columns from init.sql.
BEGIN;

ALTER TABLE Cinemas ADD COLUMN IF NOT EXISTS Latitude double precision;
ALTER TABLE Cinemas ADD COLUMN IF NOT EXISTS Longitude double precision;

ALTER TABLE Cinemas DROP CONSTRAINT IF EXISTS chk_cinemas_coordinates;
ALTER TABLE Cinemas ADD CONSTRAINT chk_cinemas_coordinates CHECK (
    (Latitude IS NULL AND Longitude IS NULL)
    OR (Latitude IS NOT NULL AND Longitude IS NOT NULL
        AND Latitude BETWEEN -90 AND 90 AND Longitude BETWEEN -180 AND 180)
);

-- Fill in the test cinemas from data1.sql (approximate positions).
-- Matched by name and address, so it works whichever way the city is spelled.
UPDATE Cinemas AS c
SET Latitude = v.lat, Longitude = v.lng
FROM (VALUES
    ('Multikino Zlote Tarasy', 'Zlota 59', 52.2300, 21.0025),
    ('Cinema City Arkadia', 'al. Jana Pawla II 82', 52.2572, 20.9845),
    ('Helios', 'ul. Powstancow 1', 50.0619, 19.9369)
) AS v(name, address, lat, lng)
WHERE c.Name = v.name AND c.Address = v.address AND c.Latitude IS NULL;

COMMIT;

-- Any cinemas listed here still need coordinates before they can appear on the map.
SELECT CinemaId, Name, City, Address FROM Cinemas WHERE Latitude IS NULL;
