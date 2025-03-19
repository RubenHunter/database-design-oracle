SELECT 'S1-A: Battle' AS table_name, (SELECT count(*) FROM BATTLE) AS table_count FROM dual UNION
SELECT 'S1-B/X: Regiment', (SELECT count(*) FROM REGIMENT) FROM dual UNION
SELECT 'S1-C: Region', (SELECT count(*) FROM REGION) FROM dual UNION
SELECT 'S1-D: Battle_History', (SELECT count(*) FROM BATTLE_HISTORY) FROM dual UNION
SELECT 'S1_: Location', (SELECT count(*) FROM Location) FROM dual UNION
SELECT 'S1_: Kingdom', (SELECT count(*) FROM KINGDOM) FROM dual;

--  laat zien hoe regimenten deelnemen aan veldslagen en hoe die veldslagen plaatsvinden in verschillende regio's.
SELECT
    r.regiment_name,
    r.regiment_role,
    r.commander,
    b.battle_name,
    b.battle_winner,
    b.battle_casualties,
    rg.region_name
FROM Battle_history bh
         JOIN Regiment r ON bh.regiment_id = r.regiment_id
         JOIN Battle b ON bh.battle_id = b.battle_id
         JOIN Region rg ON bh.region_id = rg.region_id;

-- toont hoe koninkrijken zijn opgesplitst in regio’s en hoe die regio’s locaties bevatten
SELECT
    k.kingdom_name,
    k.ruler,
    k.capital_city,
    rg.region_name,
    rg.population,
    rg.landscape_type,
    l.location_name
FROM Kingdom k
         JOIN Region rg ON k.kingdom_id = rg.kingdom_id
         JOIN Location l ON rg.region_id = l.region_id;



-- Testing Constraints
INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES (
           (SELECT battle_id FROM Battle WHERE battle_name = 'Siege of Camelot'),
           (SELECT regiment_id FROM Regiment WHERE regiment_name = '12th Paladins'), -- Established 1000-05-05
           (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
           TO_DATE('1000-01-01', 'YYYY-MM-DD') -- Before regiment's established date
       );

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           '1st Phantom Guard',
           'Infantry',
           'Captain Phantom',
           TO_DATE('500-01-01', 'YYYY-MM-DD'), -- Before the Kingdom was established
           (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')
       );

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           'Royal Guard',
           'Cavalry',
           'King Arthur', -- Same as ruler of "Kingdom of Avalon"
           TO_DATE('1000-01-01', 'YYYY-MM-DD'),
           (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')
       );
