CREATE USER S1_REGIMENT IDENTIFIED BY "Student_1234";

GRANT CONNECT, RESOURCE TO S1_REGIMENT;

-- Rechten op Regiment (volledige controle inclusief structuurwijzigingen)
GRANT ALL PRIVILEGES ON PROJECT.REGIMENT TO S1_REGIMENT;
GRANT ALTER, SELECT, INSERT, UPDATE, DELETE ON PROJECT.REGIMENT TO S1_REGIMENT;

-- Rechten op Battle_History (alleen battle_date kolom aanpassen)
GRANT SELECT ON PROJECT.BATTLE_HISTORY TO S1_REGIMENT;
GRANT UPDATE (battle_date) ON PROJECT.BATTLE_HISTORY TO S1_REGIMENT;





CREATE OR REPLACE VIEW PROJECT.TOP_3_BATTLES AS
SELECT B.battle_id, B.battle_name, B.battle_winner, B.battle_casualties,
       R.regiment_name, R.commander,
       C.region_name,
       H.battle_date
FROM PROJECT.BATTLE B
         JOIN PROJECT.Battle_History H ON B.battle_id = H.battle_id
         JOIN PROJECT.Regiment R ON H.regiment_id = R.regiment_id
         JOIN PROJECT.Region C ON H.region_id = C.region_id
ORDER BY B.battle_casualties
    FETCH FIRST 3 ROWS ONLY;



GRANT SELECT ON PROJECT.TOP_3_BATTLES TO PUBLIC;
CREATE PUBLIC SYNONYM DEADLIEST_BATTLES FOR PROJECT.TOP_3_BATTLES;



-- Scenario testing
ALTER SESSION SET CURRENT_SCHEMA = S1_REGIMENT;

-- Checking privileges
SELECT * FROM USER_TAB_PRIVS WHERE TABLE_NAME IN ('BATTLE', 'REGIMENT');

-- 3. DML Example: Update battle_casualties in Battle table
UPDATE PROJECT.BATTLE
SET battle_casualties = '4000'
WHERE battle_id = (SELECT battle_id FROM PROJECT.BATTLE WHERE battle_name = 'Forest Ambush');

COMMIT;

-- Verify the update
SELECT * FROM PROJECT.BATTLE WHERE battle_name = 'Forest Ambush';

-- 4. DML Example: Insert a new regiment into the Regiment table
INSERT INTO PROJECT.REGIMENT (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('Shadow Legion', 'Elite Forces', 'General Draven', TO_DATE('1500-06-15', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM PROJECT.KINGDOM WHERE kingdom_name = 'Western Highlands'));

COMMIT;

-- Verify the insertion
SELECT * FROM PROJECT.REGIMENT WHERE regiment_name = 'Shadow Legion';

-- 5. DDL Example: Add a new attribute (column) to the Battle table
ALTER TABLE PROJECT.BATTLE ADD battle_duration NUMBER;

-- Verify if column exists
SELECT column_name FROM USER_TAB_COLUMNS WHERE table_name = 'BATTLE' AND column_name = 'BATTLE_DURATION';

-- 6. DML Example: Update the new column with a value (using battle name)
UPDATE PROJECT.BATTLE
SET battle_duration = 3
WHERE battle_id = (SELECT battle_id FROM PROJECT.BATTLE WHERE battle_name = 'Forest Ambush');

COMMIT;

-- Verify the update
SELECT battle_id, battle_name, battle_duration FROM PROJECT.BATTLE WHERE battle_name = 'Forest Ambush';