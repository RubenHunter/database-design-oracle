CREATE USER S1_USER IDENTIFIED BY "Student_1234";


GRANT CONNECT, RESOURCE TO S1_USER;

-- Rechten op Regiment (volledige controle inclusief structuurwijzigingen)
GRANT ALL ON BATTLE TO S1_USER;
GRANT ALTER, SELECT, INSERT, UPDATE, DELETE ON BATTLE TO S1_USER;

-- Rechten op Battle_History (alleen battle_date kolom aanpassen)
GRANT SELECT ON BATTLE_HISTORY TO S1_USER;
GRANT UPDATE (battle_date) ON BATTLE_HISTORY TO S1_USER;
GRANT UPDATE ON BATTLE_HISTORY TO S1_USER;
GRANT SELECT ON KINGDOM TO S1_USER;
GRANT SELECT ON BATTLE TO S1_USER;
GRANT SELECT ON REGION TO S1_USER;
GRANT SELECT ON LOCATION TO S1_USER;

GRANT CREATE SESSION TO S1_USER;
GRANT CREATE VIEW TO S1_USER;
GRANT CREATE ANY VIEW TO S1_USER;


CREATE OR REPLACE VIEW TOP_3_BATTLES AS
SELECT B.battle_id, B.battle_name, B.battle_winner, B.battle_casualties,
       R.regiment_name, R.commander,
       C.region_name,
       H.battle_date
FROM BATTLE B
         JOIN Battle_History H ON B.battle_id = H.battle_id
         JOIN Regiment R ON H.regiment_id = R.regiment_id
         JOIN Region C ON H.region_id = C.region_id
ORDER BY B.battle_casualties
    FETCH FIRST 3 ROWS ONLY;

GRANT SELECT ON TOP_3_BATTLES TO PUBLIC;
CREATE PUBLIC SYNONYM DEADLIEST_BATTLES FOR TOP_3_BATTLES;

CREATE OR REPLACE VIEW TOP_3_BATTLES AS
SELECT B.battle_id,
       B.battle_name,
       B.battle_winner,
       B.battle_casualties AS casualties,
       R.regiment_name,
       R.commander,
       C.region_name,
       H.battle_date
FROM BATTLE B
         JOIN Battle_History H ON B.battle_id = H.battle_id
         JOIN Regiment R ON H.regiment_id = R.regiment_id
         JOIN Region C ON H.region_id = C.region_id
ORDER BY B.battle_casualties
    FETCH FIRST 3 ROWS ONLY;







-- Scenario testing
-- ALTER SESSION SET CURRENT_SCHEMA = S1_USER;

-- Checking privileges
SELECT * FROM USER_TAB_PRIVS WHERE TABLE_NAME IN ('BATTLE', 'REGIMENT');

-- Update battle_casualties in Battle table
UPDATE BATTLE
SET battle_casualties = '4000'
WHERE battle_id = (SELECT battle_id FROM BATTLE WHERE battle_name = 'Forest Ambush');

COMMIT;

-- Verify the update
SELECT * FROM BATTLE WHERE battle_name = 'Forest Ambush';

-- Insert a new battle into the Battle table
-- Insert a new battle into the Battle table
INSERT INTO BATTLE (battle_name, battle_winner, battle_casualties, LOCATION_ID)
VALUES ('Shadow Siege', 'Shadow Legion', 5000, (SELECT location_id FROM Location WHERE location_name = 'Scorched Oasis'));

COMMIT;
-- Verify insert
SELECT * FROM BATTLE WHERE BATTLE_NAME = 'Shadow Siege';

-- Add new column to BATTLE table
--ALTER TABLE BATTLE ADD battle_duration NUMBER;


-- Update the new column with a value
UPDATE BATTLE
SET battle_duration = 3
WHERE battle_id = (SELECT battle_id FROM BATTLE WHERE battle_name = 'Forest Ambush');

COMMIT;

-- Verify update
SELECT battle_id, battle_name, battle_duration FROM BATTLE WHERE battle_name = 'Forest Ambush';

SELECT *
FROM USER_SYS_PRIVS
WHERE USERNAME = (SELECT USER FROM dual);

SELECT *
FROM USER_TAB_PRIVS
WHERE GRANTEE = (SELECT USER FROM dual);

SELECT *
FROM USER_COL_PRIVS;

