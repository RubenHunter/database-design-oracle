SELECT 'S1-A: Battle' AS table_name, (SELECT count(*) FROM BATTLE) AS table_count FROM dual UNION
SELECT 'S1/S2-B/X: Regiment', (SELECT count(*) FROM REGIMENT) FROM dual UNION
SELECT 'S1-C: Region', (SELECT count(*) FROM REGION) FROM dual UNION
SELECT 'S1-D: Battle_History', (SELECT count(*) FROM BATTLE_HISTORY) FROM dual UNION
SELECT 'S1_: Kingdom', (SELECT count(*) FROM KINGDOM) FROM dual UNION
SELECT 'S2-W: Event_Type', (SELECT count(*) FROM Event_Type) FROM dual UNION
SELECT 'S2-Y: Unit', (SELECT count(*) FROM Unit) FROM dual UNION
SELECT 'S2-Z: Deployment', (SELECT count(*) FROM Deployment) FROM dual UNION
SELECT 'S2_: Location', (SELECT count(*) FROM Location) FROM dual;

--S1 Queries:
-- toont alle Regiments en alle Battles waarin ze gevochten hebben, samen met het Kingdom waarvoor ze vechten
SELECT
    r.REGIMENT_NAME,
    r.REGIMENT_ROLE,
    r.COMMANDER,
    k.KINGDOM_NAME,
    bh.BATTLE_DATE,
    b.BATTLE_NAME,
    b.BATTLE_CASUALTIES,
    b.BATTLE_WINNER
FROM BATTLE_HISTORY bh
         JOIN BATTLE b ON bh.BATTLE_ID = b.BATTLE_ID
         JOIN REGIMENT r ON bh.REGIMENT_ID = r.REGIMENT_ID
         JOIN KINGDOM k ON r.KINGDOM_ID = k.KINGDOM_ID;

-- alle Regions met alle battles dat daarin gevochten waren, samen met hun locatienamen
SELECT
    r.REGION_NAME,
    r.LANDSCAPE_TYPE,
    b.BATTLE_NAME,
    bh.BATTLE_DATE,
    b.BATTLE_CASUALTIES,
    b.BATTLE_WINNER,
    l.LOCATION_NAME
FROM
    BATTLE_HISTORY bh
        JOIN BATTLE b ON bh.BATTLE_ID = b.BATTLE_ID
        JOIN LOCATION l ON b.LOCATION_ID = l.LOCATION_ID
        JOIN REGION r ON bh.REGION_ID = r.REGION_ID;

--S2 Queries:
-- 2 Diep, regiment -> unit -> deployment
SELECT
    r.regiment_name,
    r.regiment_role,
    r.commander,
    r.established_date,
    u.unit_name,
    u.unit_role,
    u.unit_equipment,
    u.unit_birth_date,
    d.start_date,
    d.end_date,
    d.casualties,
    d.supply_status,
    d.deployment_outcome
FROM
    Regiment r
        JOIN
    Unit u ON r.regiment_id = u.regiment_id
        JOIN
    Deployment d ON u.unit_id = d.unit_id;

-- 1 Unit heeft meerdere deployments met event type data
SELECT
    u.unit_name,
    d.start_date,
    d.end_date,
    d.casualties,
    d.supply_status,
    d.deployment_outcome,
    e.event_type_name,
    e.starting_position,
    e.formation_used,
    e.strategic_importance,
    e.weather_conditions,
    e.tactical_objective,
    l.location_name
FROM
    Deployment d
        JOIN
    Event_Type e ON d.event_type_id = e.event_type_id
        JOIN
    Location l ON d.location_id = l.location_id
        JOIN
    Unit u ON d.unit_id = u.unit_id
WHERE
    u.unit_name = 'Johnson Jhonson';


-- DOMAIN QUERIES

-- Battle date must be after regiment established date
INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES (
           (SELECT battle_id FROM Battle WHERE battle_name = 'Siege of Camelot'),
           (SELECT regiment_id FROM Regiment WHERE regiment_name = '12th Paladins'), -- Established 1000-05-05
           (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
           TO_DATE('1000-01-01', 'YYYY-MM-DD') -- Before regiment's established date
       );

-- Regiment established date must be after kingdom established year.
INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           '1st Phantom Guard',
           'Infantry',
           'Captain Phantom',
           TO_DATE('500-01-01', 'YYYY-MM-DD'), -- Before the Kingdom was established
           (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')
       );

-- Regiment commander cannot be the same as the kingdom ruler.
INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES (
           'Royal Guard',
           'Cavalry',
           'King Arthur', -- Same as ruler of "Kingdom of Avalon"
           TO_DATE('1000-01-01', 'YYYY-MM-DD'),
           (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')
       );

-- S2 Domain Queries:
-- Foute INSERT statement voor de beperking: Unit_birth_date must be before deployment start_date
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Reconnaissance'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Rowan Neurs'),
        TO_DATE('1220-04-01', 'YYYY-MM-DD'), TO_DATE('1220-04-10', 'YYYY-MM-DD'), 10, 'Limited', 'Success',
        (SELECT location_id FROM location WHERE location_name = 'Lier'));

-- Foute INSERT statement voor de beperking: deployment_outcome must be empty if end_date is empty (ongoing deployment)
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Ambush'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-09-01', 'YYYY-MM-DD'), NULL, 30, 'Critical', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Geel'));


