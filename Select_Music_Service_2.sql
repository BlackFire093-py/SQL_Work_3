-- Задание 2
-- Название и продолжительность самого длинного трека
SELECT Name, Duration FROM Track
WHERE Duration = (SELECT MAX(Duration) FROM Track)

-- Названия треков, продолжительность которых не менее 3,5 минут
SELECT Name, Duration FROM Track
WHERE Duration >= 210;

--Названия сборников, вышедших в период с 2018-го по 2020-ый год включительно
SELECT Name, Date_Release_Col FROM Collection
WHERE Date_Release_Col BETWEEN 2018 AND 2021;

--Исполнители, чьё имя состоит из одного слова
SELECT DISTINCT Name FROM Bands
WHERE Name NOT LIKE '% %';

--Названия треков, которые содержат слово "мой" или "my"
SELECT Name 
FROM Track WHERE LOWER(Name) ILIKE 'my' OR LOWER(Name) ILIKE 'my %' OR LOWER(Name) ILIKE '% my' OR LOWER(Name) ILIKE '% my %' OR LOWER(Name) ILIKE 'мой' OR LOWER(Name) ILIKE 'мой %' OR LOWER(Name) ILIKE '% мой' OR LOWER(Name) ILIKE '% мой %';