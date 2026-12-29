-- Insert 3 Test Cinemas (2 in Warsaw, 1 in Krakow)
INSERT INTO Cinemas (Name, City, Address, Latitude, Longitude) VALUES
('Multikino Zlote Tarasy', 'Warsaw', 'Zlota 59', 52.2300, 21.0025),
('Cinema City Arkadia', 'Warsaw', 'al. Jana Pawla II 82', 52.2572, 20.9845),
('Helios', 'Krakow', 'ul. Powstancow 1', 50.0619, 19.9369);

-- Insert 3 Test Movies
INSERT INTO Movies (Title, DurationMinutes, PosterUrl) VALUES
('Inception', 148, 'https://image.tmdb.org/t/p/w500/9gk7adZA2822eVzvG32B4Ope10.jpg'),
('Dune: Part Two', 166, 'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2JGjjc9CW.jpg'),
('The Matrix', 136, 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg');

-- Insert Showings for tomorrow, so they are upcoming whenever the database is created
INSERT INTO Showings (CinemaId, MovieId, ShowingTime, BasePrice) VALUES
(1, 1, CURRENT_DATE + 1 + TIME '18:30', 25.50), -- Inception at Zlote Tarasy
(1, 2, CURRENT_DATE + 1 + TIME '20:15', 30.00), -- Dune at Zlote Tarasy
(2, 3, CURRENT_DATE + 1 + TIME '19:00', 22.00), -- The Matrix at Arkadia
(3, 1, CURRENT_DATE + 1 + TIME '17:00', 20.00); -- Inception in Krakow (Will NOT show up in Warsaw search)
