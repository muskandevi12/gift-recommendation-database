CREATE DATABASE Gift_Recommendation;
USE Gift_Recommendation;
CREATE TABLE Person (
    PersonID INT PRIMARY KEY,
    PersonName VARCHAR(50),
    Relationship VARCHAR(50)
);
CREATE TABLE Occasion (
    OccasionID INT PRIMARY KEY,
    OccasionName VARCHAR(50)
);
CREATE TABLE Gift (
    GiftID INT PRIMARY KEY,
    GiftName VARCHAR(100)
);
CREATE TABLE GiftOptions (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    PersonID INT,
    OccasionID INT,
    GiftID INT
);
INSERT INTO Person VALUES
(1, 'Anousha', 'Friend'),
(2, 'Dua', 'Sister'),
(3, 'Ahmed', 'Brother'),
(4, 'Muskan', 'cousin'),
(5, 'Shahzaman', 'team member'),
(6 ,'Unzela','Teacher');
INSERT INTO Occasion VALUES
(1, 'Birthday'),
(2, 'Graduation'),
(3, 'Eid'),
(4, 'Farewell'),
(5, 'Thank you '),
(6, 'sorry');
INSERT INTO Gift VALUES
(1, 'Perfume'),
(2, 'sunglasses'),
(3, 'Camera'),
(4, 'Jhumkays'),
(5, 'Cudtomized photo album'),
(6, 'Heels'),
(7, 'customized wallet'),
(8,'Skincare');
INSERT INTO GiftOptions (PersonID, OccasionID, GiftID) VALUES
(1,1,1),
(1,7,5),
(2,2,6),
(3,3,2),
(3,4,7),
(4,3,4),
(5,1,1),
(5,6,7),
(6,4,3),
(6,5,8);
SELECT P.PersonName, O.OccasionName, G.GiftName
FROM GiftOptions GO
JOIN Person P ON GO.PersonID = P.PersonID
JOIN Occasion O ON GO.OccasionID = O.OccasionID
JOIN Gift G ON GO.GiftID = G.GiftID
WHERE P.PersonName = 'Muskan';


SELECT P.PersonName, O.OccasionName, G.GiftName
FROM GiftOptions GO
JOIN Person P ON GO.PersonID = P.PersonID
JOIN Occasion O ON GO.OccasionID = O.OccasionID
JOIN Gift G ON GO.GiftID = G.GiftID
WHERE P.Relationship = 'team member'
AND O.OccasionName = 'sorry';

SELECT P.PersonName, O.OccasionName, G.GiftName
FROM GiftOptions GO
JOIN Person P ON GO.PersonID = P.PersonID
JOIN Occasion O ON GO.OccasionID = O.OccasionID
JOIN Gift G ON GO.GiftID = G.GiftID
WHERE P.PersonName LIKE '%A';

SELECT P.PersonName, O.OccasionName, G.GiftName
FROM GiftOptions GO
JOIN Person P ON GO.PersonID = P.PersonID
JOIN Occasion O ON GO.OccasionID = O.OccasionID
JOIN Gift G ON GO.GiftID = G.GiftID
WHERE P.Relationship = 'brother';

SELECT P.PersonName, O.OccasionName, G.GiftName
FROM GiftOptions GO, Person P, Occasion O, Gift G
WHERE GO.PersonID = P.PersonID
AND GO.OccasionID = O.OccasionID
AND GO.GiftID = G.GiftID;

