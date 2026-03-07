--Задание 3
--Количество исполнителей в каждом жанре
SELECT G.Name, count(Band_ID) FROM Genre_Band GB
LEFT JOIN Genre G ON GB.Genre_ID = G.ID 
GROUP BY G.Name;

--Количество треков, вошедших в альбомы 2019-х - 2020-х годов
SELECT COUNT(T.ID)
FROM Track T 
JOIN Album ON Album_ID = T.ID
WHERE Date_Release BETWEEN 2019 AND 2020;


--Средняя продолжительность треков по каждому альбому
SELECT Album_ID, AVG(duration) avg_dur FROM Track T
GROUP BY Album_ID
ORDER BY avg_dur;

--Все исполнители, которые не выпустили альбомы в 2020-м году
SELECT DISTINCT B.Name FROM Bands B 
WHERE B.Name NOT IN (SELECT B.Name FROM Bands B 
JOIN Band_Album BA ON BA.Band_ID = B.ID 
JOIN Album A ON BA.Album_ID = A.ID
WHERE A.Date_Release = 2020)
ORDER BY B.name; 

--Названия сборников, в которых присутствует конкретный исполнитель (выберите его сами)
SELECT DISTINCT Col.Name FROM Collection Col
JOIN Track_Collection TC ON TC.Collection_ID = Col.ID
JOIN Track T ON T.ID = TC.Track_ID
JOIN Album A ON A.ID = T.Album_ID
JOIN Band_Album BA ON BA.Album_ID = A.ID
JOIN Bands B ON B.ID = BA.Band_ID
WHERE B.Name = 'Starset';

