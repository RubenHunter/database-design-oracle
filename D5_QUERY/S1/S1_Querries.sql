SELECT 'S1-A: Battle' AS table_name, (SELECT count(*) FROM BATTLE) AS table_count FROM dual UNION
SELECT 'S1-B/X: Regiment', (SELECT count(*) FROM REGIMENT) FROM dual UNION
SELECT 'S1-C: Region', (SELECT count(*) FROM REGION) FROM dual UNION
SELECT 'S1-D: Battle_History', (SELECT count(*) FROM BATTLE_HISTORY) FROM dual UNION
SELECT 'S1_: Location', (SELECT count(*) FROM LOCATION) FROM dual UNION
SELECT 'S1_: Kingdom', (SELECT count(*) FROM KINGDOM) FROM dual;


SELECT
    r.REGIMENT_NAME,
    r.REGIMENT_ROLE,
    r.COMMANDER,
    bh.BATTLE_DATE,
    b.BATTLE_NAME,
    b.BATTLE_CASUALTIES,
    b.BATTLE_WINNER,
    re.REGION_NAME,
    re.POPULATION
FROM BATTLE_HISTORY bh
         JOIN BATTLE b ON bh.BATTLE_ID = b.BATTLE_ID
         JOIN REGIMENT r ON bh.REGIMENT_ID = r.REGIMENT_ID
         JOIN REGION re ON bh.REGION_ID = re.REGION_ID;

SELECT
    re.REGION_NAME,
    re.LANDSCAPE_TYPE,
    b.BATTLE_NAME,
    bh.BATTLE_DATE,
    b.BATTLE_CASUALTIES,
    b.BATTLE_WINNER,
    l.LOCATION_NAME,
    k.KINGDOM_NAME,
    k.CAPITAL_CITY,
    k.RULER
FROM
    BATTLE_HISTORY bh
        JOIN BATTLE b ON bh.BATTLE_ID = b.BATTLE_ID
        JOIN LOCATION l ON b.LOCATION_ID = l.LOCATION_ID
        JOIN REGION re ON bh.REGION_ID = re.REGION_ID
        JOIN REGIMENT r ON bh.REGIMENT_ID = r.REGIMENT_ID
        JOIN KINGDOM k ON r.KINGDOM_ID = k.KINGDOM_ID;




-- Testing Constraints
INSERT INTO BATTLE_HISTORY (battle_id, regiment_id, region_id, battle_date)
VALUES (
           (SELECT battle_id FROM BATTLE WHERE battle_name = 'Siege of Camelot'),
           (SELECT regiment_id FROM REGIMENT WHERE regiment_name = '12th Paladins'), -- Established 1000-05-05
           (SELECT region_id FROM REGION WHERE region_name = 'Avalon Plains'),
           TO_DATE('1000-01-01', 'YYYY-MM-DD') -- Before regiment's established date
       );

INSERT INTO REGIMENT (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           '1st Phantom Guard',
           'Infantry',
           'Captain Phantom',
           TO_DATE('500-01-01', 'YYYY-MM-DD'), -- Before the Kingdom was established
           (SELECT kingdom_id FROM KINGDOM WHERE kingdom_name = 'Kingdom of Avalon')
       );

INSERT INTO REGIMENT (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           'Royal Guard',
           'Cavalry',
           'King Arthur', -- Same as ruler of "Kingdom of Avalon"
           TO_DATE('1000-01-01', 'YYYY-MM-DD'),
           (SELECT kingdom_id FROM KINGDOM WHERE kingdom_name = 'Kingdom of Avalon')
       );
