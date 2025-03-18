-- Bestand: S2_FILL_database_regiments.sql
-- Locatie: D4_DML/S2

-- Voeg voorbeelddata in voor de tabel Kingdom
INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Kingdom A', 'King Arthur', 'Camelot', TO_DATE('1100-01-01', 'YYYY-MM-DD'));

-- Verify the data in the Kingdom table
SELECT * FROM Kingdom;
COMMIT;
INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Kingdom B', 'Queen Guinevere', 'Avalon', TO_DATE('1105-05-05', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Kingdom C', 'King Lancelot', 'Tintagel', TO_DATE('1110-10-10', 'YYYY-MM-DD'));
COMMIT;
-- Voeg voorbeelddata in voor de tabel Region
INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Antwerp', '50000', 'Plains', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom A'));
COMMIT;

-- Voeg voorbeelddata in voor de tabel Regiment
INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('13th Black Cross Riders', 'Infantry', 'General Veldman', TO_DATE('1200-01-01', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom A'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('12th Paladins', 'Cavalry', 'Colonel Sten', TO_DATE('1205-05-05', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom B'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('7th Iron Cannoneers', 'Artillery', 'Alice Johnson', TO_DATE('1210-10-10', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom C'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('5th Silver Shields', 'Infantry', 'Bob Brown', TO_DATE('1215-03-15', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom C'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('9th Golden Lancers', 'Cavalry', 'Charlie Davis', TO_DATE('1220-07-20', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom A'));
COMMIT;
-- Voeg voorbeelddata in voor de tabel Unit
INSERT INTO Unit (regiment_id, unit_name, unit_role, unit_equipment, unit_birth_date)
VALUES ((SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'), 'Johnson Jhonson', 'Infantry', 'Sword', TO_DATE('1201-01-01', 'YYYY-MM-DD'));

INSERT INTO Unit (regiment_id, unit_name, unit_role, unit_equipment, unit_birth_date)
VALUES ((SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'), 'Mark Ronson', 'Cavalry', 'Lance', TO_DATE('1206-06-06', 'YYYY-MM-DD'));

INSERT INTO Unit (regiment_id, unit_name, unit_role, unit_equipment, unit_birth_date)
VALUES ((SELECT regiment_id FROM Regiment WHERE regiment_name = '7th Iron Cannoneers'), 'Charlie Puth', 'Artillery', 'Catapult', TO_DATE('1211-11-11', 'YYYY-MM-DD'));

INSERT INTO Unit (regiment_id, unit_name, unit_role, unit_equipment, unit_birth_date)
VALUES ((SELECT regiment_id FROM Regiment WHERE regiment_name = '12th Paladins'), 'Johny Bless', 'Infantry', 'Sword', TO_DATE('1216-04-16', 'YYYY-MM-DD'));

INSERT INTO Unit (regiment_id, unit_name, unit_role, unit_equipment, unit_birth_date)
VALUES ((SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'), 'Rowan Neurs', 'Cavalry', 'Lance', TO_DATE('1221-08-21', 'YYYY-MM-DD'));
COMMIT;
-- Voeg voorbeelddata in voor de tabel Event_Type
INSERT INTO Event_Type (event_type_name, starting_position, formation_used, strategic_importance, weather_conditions, tactical_objective)
VALUES ('Siege', 'North flank', 'Shield Wall', 'Major', 'Clear', 'Capture territory');

INSERT INTO Event_Type (event_type_name, starting_position, formation_used, strategic_importance, weather_conditions, tactical_objective)
VALUES ('Skirmish', 'Center', 'Wedge Formation', 'Minor', 'Rainy', 'Disrupt supply lines');

INSERT INTO Event_Type (event_type_name, starting_position, formation_used, strategic_importance, weather_conditions, tactical_objective)
VALUES ('March', 'Defensive position', 'Ambush', 'Decisive', 'Foggy', 'Defend fort');

INSERT INTO Event_Type (event_type_name, starting_position, formation_used, strategic_importance, weather_conditions, tactical_objective)
VALUES ('Ambush', 'South flank', 'Ambush', 'Major', 'Clear', 'Capture territory');

INSERT INTO Event_Type (event_type_name, starting_position, formation_used, strategic_importance, weather_conditions, tactical_objective)
VALUES ('Reconnaissance', 'East flank', 'Shield Wall', 'Minor', 'Rainy', 'Disrupt supply lines');
COMMIT;
-- Voeg voorbeelddata in voor de tabel location
INSERT INTO location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Antwerp'), 'Antwerp');

INSERT INTO location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Antwerp'), 'Mechelen');

INSERT INTO location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Antwerp'), 'Turnhout');

INSERT INTO location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Antwerp'), 'Geel');

INSERT INTO location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Antwerp'), 'Lier');
COMMIT;

-- Voeg voorbeelddata in voor de tabel Deployment
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Siege'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-01-01', 'YYYY-MM-DD'), TO_DATE('1222-01-10', 'YYYY-MM-DD'), 50, 'Well-supplied', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Antwerp'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Skirmish'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Mark Ronson'),
        TO_DATE('1222-02-01', 'YYYY-MM-DD'), TO_DATE('1222-02-15', 'YYYY-MM-DD'), 100, 'Low supplies', 'Defeat',
        (SELECT location_id FROM location WHERE location_name = 'Mechelen'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'March'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Charlie Puth'),
        TO_DATE('1222-03-01', 'YYYY-MM-DD'), TO_DATE('1222-03-10', 'YYYY-MM-DD'), 30, 'Adequate', 'Stalemate',
        (SELECT location_id FROM location WHERE location_name = 'Turnhout'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Ambush'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johny Bless'),
        TO_DATE('1222-04-01', 'YYYY-MM-DD'), TO_DATE('1222-04-05', 'YYYY-MM-DD'), 20, 'Critical', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Geel'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Reconnaissance'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Rowan Neurs'),
        TO_DATE('1222-05-01', 'YYYY-MM-DD'), TO_DATE('1222-05-10', 'YYYY-MM-DD'), 10, 'Limited', 'Success',
        (SELECT location_id FROM location WHERE location_name = 'Lier'));

-- Voeg extra voorbeelddata in voor de tabel Deployment
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Siege'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-06-01', 'YYYY-MM-DD'), TO_DATE('1222-06-10', 'YYYY-MM-DD'), 40, 'Adequate', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Antwerp'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Skirmish'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-07-01', 'YYYY-MM-DD'), TO_DATE('1222-07-15', 'YYYY-MM-DD'), 60, 'Low supplies', 'Defeat',
        (SELECT location_id FROM location WHERE location_name = 'Mechelen'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'March'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-08-01', 'YYYY-MM-DD'), TO_DATE('1222-08-10', 'YYYY-MM-DD'), 20, 'Well-supplied', 'Stalemate',
        (SELECT location_id FROM location WHERE location_name = 'Turnhout'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Ambush'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-09-01', 'YYYY-MM-DD'), TO_DATE('1222-09-05', 'YYYY-MM-DD'), 30, 'Critical', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Geel'));

COMMIT;