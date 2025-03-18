-- Insert into Kingdom
INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Kingdom of Avalon', 'King Arthur', 'Camelot', TO_DATE('550-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Nordic Empire', 'Harald Hardrada', 'Oslogard', TO_DATE('550-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Eastern Dominion', 'Vlad Dracul', 'Dracovia', TO_DATE('100-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Southern Sultanate', 'Suleiman', 'Golden Sands', TO_DATE('987-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES ('Western Highlands', 'Duncan MacLeod', 'Stonehold', TO_DATE('1000-01-01', 'YYYY-MM-DD'));

COMMIT;
-- Insert into Regiment
INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('13th Black Cross Riders', 'Infantry', 'General Veldman', TO_DATE('1000-01-01', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('12th Paladins', 'Cavalry', 'Colonel Sten', TO_DATE('1000-05-05', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('7th Iron Cannoneers', 'Artillery', 'Alice Johnson', TO_DATE('1000-10-10', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Nordic Empire'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('5th Silver Shields', 'Infantry', 'Bob Brown', TO_DATE('1000-03-15', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Eastern Dominion'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('9th Golden Lancers', 'Cavalry', 'Charlie Davis', TO_DATE('980-07-20', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon'));
COMMIT;

-- Insert into Region
INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Avalon Plains', '50000', 'Grassland', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon'));

INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Frozen Fjords', '30000', 'Tundra', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Nordic Empire'));

INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Carpathian Forest', '40000', 'Forested Mountains', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Eastern Dominion'));

INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Sunfire Dunes', '35000', 'Desert', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Southern Sultanate'));

INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES ('Highland Steppes', '45000', 'Hills', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Western Highlands'));

-- Insert into Location
INSERT INTO Location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'), 'Excalibur Fields');

INSERT INTO Location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'), 'Thorvald''s Pass');

INSERT INTO Location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'), 'Blood Hollow');

INSERT INTO Location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Sunfire Dunes'), 'Scorched Oasis');

INSERT INTO Location (region_id, location_name)
VALUES ((SELECT region_id FROM Region WHERE region_name = 'Highland Steppes'), 'Battle of the Stones');
COMMIT;

-- Insert into Battle
INSERT INTO Battle (battle_name, battle_winner, battle_casualties, location_id)
VALUES ('Siege of Camelot', 'Victory', '2000', (SELECT location_id FROM Location WHERE location_name = 'Excalibur Fields'));

INSERT INTO Battle (battle_name, battle_winner, battle_casualties, location_id)
VALUES ('Fjord Massacre', 'Defeat', '5000', (SELECT location_id FROM Location WHERE location_name = 'Thorvald''s Pass'));

INSERT INTO Battle (battle_name, battle_winner, battle_casualties, location_id)
VALUES ('Forest Ambush', 'Victory', '1500', (SELECT location_id FROM Location WHERE location_name = 'Blood Hollow'));

INSERT INTO Battle (battle_name, battle_winner, battle_casualties, location_id)
VALUES ('Dune Skirmish', 'Stalemate', '1000', (SELECT location_id FROM Location WHERE location_name = 'Scorched Oasis'));

INSERT INTO Battle (battle_name, battle_winner, battle_casualties, location_id)
VALUES ('Stonehold Clash', 'Victory', '2500', (SELECT location_id FROM Location WHERE location_name = 'Battle of the Stones'));

-- Insert into Battle_History
INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES ((SELECT battle_id FROM Battle WHERE battle_name = 'Siege of Camelot'),
        (SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'),
        (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
        TO_DATE('1105-01-01', 'YYYY-MM-DD'));

INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES ((SELECT battle_id FROM Battle WHERE battle_name = 'Fjord Massacre'),
        (SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'),
        (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
        TO_DATE('1055-06-15', 'YYYY-MM-DD'));

INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES ((SELECT battle_id FROM Battle WHERE battle_name = 'Forest Ambush'),
        (SELECT regiment_id FROM Regiment WHERE regiment_name = '13th Black Cross Riders'),
        (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
        TO_DATE('1090-03-20', 'YYYY-MM-DD'));

INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES ((SELECT battle_id FROM Battle WHERE battle_name = 'Dune Skirmish'),
        (SELECT regiment_id FROM Regiment WHERE regiment_name = '12th Paladins'),
        (SELECT region_id FROM Region WHERE region_name = 'Sunfire Dunes'),
        TO_DATE('1095-07-10', 'YYYY-MM-DD'));

INSERT INTO Battle_History (battle_id, regiment_id, region_id, battle_date)
VALUES ((SELECT battle_id FROM Battle WHERE battle_name = 'Stonehold Clash'),
        (SELECT regiment_id FROM Regiment WHERE regiment_name = '7th Iron Cannoneers'),
        (SELECT region_id FROM Region WHERE region_name = 'Highland Steppes'),
        TO_DATE('1085-09-30', 'YYYY-MM-DD'));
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

-- Voeg voorbeelddata in voor de tabel Deployment
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Siege'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-01-01', 'YYYY-MM-DD'), TO_DATE('1222-01-10', 'YYYY-MM-DD'), 50, 'Well-supplied', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Excalibur Fields'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Skirmish'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Mark Ronson'),
        TO_DATE('1222-02-01', 'YYYY-MM-DD'), TO_DATE('1222-02-15', 'YYYY-MM-DD'), 100, 'Low supplies', 'Defeat',
        (SELECT location_id FROM location WHERE location_name = 'Excalibur Fields'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'March'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Charlie Puth'),
        TO_DATE('1222-03-01', 'YYYY-MM-DD'), TO_DATE('1222-03-10', 'YYYY-MM-DD'), 30, 'Adequate', 'Stalemate',
        (SELECT location_id FROM location WHERE location_name = 'Excalibur Fields'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Ambush'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johny Bless'),
        TO_DATE('1222-04-01', 'YYYY-MM-DD'), TO_DATE('1222-04-05', 'YYYY-MM-DD'), 20, 'Critical', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Blood Hollow'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Reconnaissance'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Rowan Neurs'),
        TO_DATE('1222-05-01', 'YYYY-MM-DD'), TO_DATE('1222-05-10', 'YYYY-MM-DD'), 10, 'Limited', 'Success',
        (SELECT location_id FROM location WHERE location_name = 'Blood Hollow'));

-- Voeg extra voorbeelddata in voor de tabel Deployment
INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Siege'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-06-01', 'YYYY-MM-DD'), TO_DATE('1222-06-10', 'YYYY-MM-DD'), 40, 'Adequate', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Battle of the Stones'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Skirmish'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-07-01', 'YYYY-MM-DD'), TO_DATE('1222-07-15', 'YYYY-MM-DD'), 60, 'Low supplies', 'Defeat',
        (SELECT location_id FROM location WHERE location_name = 'Scorched Oasis'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'March'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-08-01', 'YYYY-MM-DD'), TO_DATE('1222-08-10', 'YYYY-MM-DD'), 20, 'Well-supplied', 'Stalemate',
        (SELECT location_id FROM location WHERE location_name = 'Scorched Oasis'));

INSERT INTO Deployment (event_type_id, unit_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES ((SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Ambush'),
        (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
        TO_DATE('1222-09-01', 'YYYY-MM-DD'), TO_DATE('1222-09-05', 'YYYY-MM-DD'), 30, 'Critical', 'Victory',
        (SELECT location_id FROM location WHERE location_name = 'Excalibur Fields'));

COMMIT;