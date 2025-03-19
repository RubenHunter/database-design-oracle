CREATE USER S1_REGIMENT IDENTIFIED BY "Student_1234";

GRANT CONNECT, RESOURCE TO S1_REGIMENT;

-- Rechten op Regiment (volledige controle inclusief structuurwijzigingen)
GRANT ALL PRIVILEGES ON Regiment TO S1_REGIMENT;
GRANT ALTER, SELECT, INSERT, UPDATE, DELETE ON Regiment TO S1_REGIMENT;

-- Rechten op Battle_History (alleen bepaalde kolommen aanpassen)
GRANT SELECT ON Battle_History TO S1_REGIMENT;
GRANT UPDATE (battle_date) ON Battle_History TO S1_REGIMENT;





CREATE OR REPLACE VIEW PROJECT.TOP_3_BATTLES AS
SELECT B.battle_id, B.battle_name, B.battle_winner, B.battle_casualties,
       R.regiment_name, R.commander,
       C.region_name,
       H.battle_date
FROM Battle B
         JOIN Battle_History H ON B.battle_id = H.battle_id
         JOIN Regiment R ON H.regiment_id = R.regiment_id
         JOIN Region C ON H.region_id = C.region_id
ORDER BY B.battle_casualties
    FETCH FIRST 3 ROWS ONLY;



GRANT SELECT ON PROJECT.TOP_3_BATTLES TO PUBLIC;
CREATE PUBLIC SYNONYM TOPSCORES FOR PROJECT.TOP_3_BATTLES;
