INSERT INTO Genre(Name) VALUES
('Metal'),
('Rock'),
('Pop'),
('Djent');


INSERT INTO Bands(Name) VALUES 
('Starset'),
('Linkin Park'),
('Modern Talking'),
('Periphery');


INSERT INTO Album(Name, Date_Release) VALUES 
('Transmissions', 2014),
('Divisions', 2019),
('Hybrid Theory', 2000),
('Living Things', 2012),
('Romantic Warriors', 1987),
('Ready For Romance', 1986),
('Icarus', 2011);


INSERT INTO Track(Name, Duration, Album_ID) VALUES
('My Demons', 288, 1),
('Echo', 216, 2),
('Crawling', 209, 3),
('Castle Of Glass', 205, 4),
('You And Me', 240, 5),
('Atlantis Is Calling', 230, 6),
('Icarus Lives!', 190, 7);


INSERT INTO Collection(Name, Date_Release_Col) VALUES
('Best Of Starset', 2024),
('Studio Collection', 2013),
('The Best Of', 2006),
('100 Greatest Metal', 2020);


INSERT INTO Band_Album(Album_ID, Band_ID) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 3),
(6, 3),
(7, 4);


INSERT INTO Track_Collection(Track_ID, Collection_ID) VALUES
(36, 1),
(37, 1),
(38, 2),
(39, 2),
(40, 3),
(41, 3),
(42, 4);


INSERT INTO Genre_Band(Genre_ID, Band_ID) VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4);




