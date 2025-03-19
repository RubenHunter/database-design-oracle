-- Bestand: S1_FILL_database_regiments.sql
-- Locatie: D4_DML/S1

-- Insert into Kingdom
INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_date)
VALUES ('Kingdom of Avalon', 'King Arthur', 'Camelot', TO_DATE('550-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_date)
VALUES ('Nordic Empire', 'Harald Hardrada', 'Oslogard', TO_DATE('550-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_date)
VALUES ('Eastern Dominion', 'Vlad Dracul', 'Dracovia', TO_DATE('100-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_date)
VALUES ('Southern Sultanate', 'Suleiman', 'Golden Sands', TO_DATE('987-01-01', 'YYYY-MM-DD'));

INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_date)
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