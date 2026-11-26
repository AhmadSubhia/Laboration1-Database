-- Uppgift 8
-- Hämta de tre senast uppskjutna uppdragen.

SELECT *
FROM moon_mission
ORDER BY launch_date DESC
LIMIT 3;

-- Uppgift 9


SELECT *
FROM account
WHERE last_name = 'Åström'
   OR last_name = 'Fransson'
ORDER BY first_name ASC;

-- Uppgift 10
SELECT *
FROM moon_mission
WHERE operator = 'NASA';

SELECT DISTINCT operator
FROM moon_mission;
-- Vi får 0 rader eftersom operator inte innehåller
-- något exakt värde som är lika med 'NASA'.
-- SQL kräver en exakt matchning med operator = 'NASA'.

-- Uppgift 11

SELECT *
FROM moon_mission
WHERE mission_type = 'Impactor';
-- Det finns 1 uppdrag med mission_type = 'Impactor'.
-- Vi får 1 rad i resultatet.
-- Uppgift 12a: Lägg till ett eget uppdrag före år 2000.
INSERT INTO moon_mission
(spacecraft, launch_date, carrier_rocket, operator, mission_type, outcome)
VALUES
    ('Ahmad Mission', '1999-05-20', 'Test Rocket', 'Independent', 'Orbiter', 'Planned');

-- Spara ID:t för raden som just lades till.
SET @ahmad_mission_id = LAST_INSERT_ID();

-- Visa raden och dess mission_id.
SELECT mission_id, spacecraft, launch_date, outcome
FROM moon_mission
WHERE mission_id = @ahmad_mission_id;

-- Vid den tidigare körningen fick Ahmad Mission mission_id = 19.

-- Uppgift 12b: Ändra uppdragets outcome.
UPDATE moon_mission
SET outcome = 'Successful'
WHERE mission_id = @ahmad_mission_id;

-- Kontrollera ändringen.
SELECT mission_id, spacecraft, outcome
FROM moon_mission
WHERE mission_id = @ahmad_mission_id;

-- Uppgift 12c: Ta bort den egna raden med WHERE på mission_id.
DELETE FROM moon_mission
WHERE mission_id = @ahmad_mission_id;

-- Kontrollera att raden har tagits bort (0 rader ska visas).
SELECT *
FROM moon_mission
WHERE mission_id = @ahmad_mission_id;

-- Uppgift 13

SELECT *
FROM moon_mission
WHERE spacecraft = 'Chandrayaan-2';

-- Uppgift 13
UPDATE moon_mission
SET outcome = 'Successful'
WHERE spacecraft = 'Chandrayaan-2';

SELECT spacecraft, outcome
FROM moon_mission
WHERE spacecraft = 'Chandrayaan-2';

-- Uppgift 14
DELETE FROM moon_mission
WHERE launch_date >= '2010-01-01';

SELECT *
FROM moon_mission
WHERE launch_date >= '2010-01-01';