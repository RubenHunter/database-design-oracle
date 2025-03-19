SELECT 'S1-B/X: Regiment' AS table_name, (SELECT count(*) FROM Regiment) AS table_count FROM dual UNION
SELECT 'S2-W: Event_Type', (SELECT count(*) FROM Event_Type) FROM dual UNION
SELECT 'S2-Y: Unit', (SELECT count(*) FROM Unit) FROM dual UNION
SELECT 'S2-Z: Deployment', (SELECT count(*) FROM Deployment) FROM dual UNION
SELECT 'S2: Location', (SELECT count(*) FROM Location) FROM dual;

-- Verify the data in the Kingdom table
SELECT * FROM Kingdom;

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

--TODO: deployment end date must be after start date
--      Casualties can only be 0 in a surrender, victory or retreat.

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