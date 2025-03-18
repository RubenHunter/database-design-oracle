-- Bestand: S1_FILL_database_regiments.sql
-- Locatie: D4_DML/S1

-- Insert into Kingdom
INSERT INTO Kingdom (kingdom_name, ruler, capital_city, established_year)
VALUES
    ('Kingdom of Avalon', 'King Arthur', 'Camelot', TO_DATE('1100-01-01', 'YYYY-MM-DD')),
    ('Nordic Empire', 'Harald Hardrada', 'Oslogard', TO_DATE('1050-01-01', 'YYYY-MM-DD')),
    ('Eastern Dominion', 'Vlad Dracul', 'Dracovia', TO_DATE('1085-01-01', 'YYYY-MM-DD')),
    ('Southern Sultanate', 'Suleiman', 'Golden Sands', TO_DATE('1090-01-01', 'YYYY-MM-DD')),
    ('Western Highlands', 'Duncan MacLeod', 'Stonehold', TO_DATE('1075-01-01', 'YYYY-MM-DD'));

-- Insert into Regiment
INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES
    ('Knights of the Round', 'Heavy Cavalry', 'Lancelot', TO_DATE('1090-01-01', 'YYYY-MM-DD'),
     (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')),
    ('Berserker Horde', 'Shock Troops', 'Olaf the Bold', TO_DATE('1040-01-01', 'YYYY-MM-DD'),
     (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Nordic Empire')),
    ('Dracul Guard', 'Infantry', 'Radu the Fierce', TO_DATE('1070-01-01', 'YYYY-MM-DD'),
     (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Eastern Dominion')),
    ('Desert Scorpions', 'Archers', 'Ibn Rashid', TO_DATE('1080-01-01', 'YYYY-MM-DD'),
     (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Southern Sultanate')),
    ('Highland Watch', 'Pikemen', 'Fergus McBain', TO_DATE('1065-01-01', 'YYYY-MM-DD'),
     (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Western Highlands'));

-- Insert into Region
INSERT INTO Region (region_name, population, landscape_type, kingdom_id)
VALUES
    ('Avalon Plains', '50000', 'Grassland', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom of Avalon')),
    ('Frozen Fjords', '30000', 'Tundra', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Nordic Empire')),
    ('Carpathian Forest', '40000', 'Forested Mountains', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Eastern Dominion')),
    ('Sunfire Dunes', '35000', 'Desert', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Southern Sultanate')),
    ('Highland Steppes', '45000', 'Hills', (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Western Highlands'));

-- Insert into Location
INSERT INTO Location (region_id, location_name)
VALUES
    ((SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'), 'Excalibur Fields'),
    ((SELECT region_id FROM Region WHERE region_name = 'Frozen Fjords'), 'Thorvald's Pass'),
    ((SELECT region_id FROM Region WHERE region_name = 'Carpathian Forest'), 'Blood Hollow'),
    ((SELECT region_id FROM Region WHERE region_name = 'Sunfire Dunes'), 'Scorched Oasis'),
    ((SELECT region_id FROM Region WHERE region_name = 'Highland Steppes'), 'Battle of the Stones');

-- Insert into Battle
INSERT INTO Battle (battle_name, battle_result, battle_casualties, location_id)
VALUES
    ('Siege of Camelot', 'Victory', '2000', (SELECT location_id FROM Location WHERE location_name = 'Excalibur Fields')),
    ('Fjord Massacre', 'Defeat', '5000', (SELECT location_id FROM Location WHERE location_name = 'Thorvald''s Pass')),
    ('Forest Ambush', 'Victory', '1500', (SELECT location_id FROM Location WHERE location_name = 'Blood Hollow')),
    ('Dune Skirmish', 'Stalemate', '1000', (SELECT location_id FROM Location WHERE location_name = 'Scorched Oasis')),
    ('Stonehold Clash', 'Victory', '2500', (SELECT location_id FROM Location WHERE location_name = 'Battle of the Stones'));

-- Insert into Battle_History
INSERT INTO Battle_History (battle_id, regiment_id_, region_id, battle_date)
VALUES
    ((SELECT battle_id FROM Battle WHERE battle_name = 'Siege of Camelot'),
     (SELECT regiment_id_ FROM Regiment WHERE regiment_name = 'Knights of the Round'),
     (SELECT region_id FROM Region WHERE region_name = 'Avalon Plains'),
     TO_DATE('1105-01-01', 'YYYY-MM-DD')),

    ((SELECT battle_id FROM Battle WHERE battle_name = 'Fjord Massacre'),
     (SELECT regiment_id_ FROM Regiment WHERE regiment_name = 'Berserker Horde'),
     (SELECT region_id FROM Region WHERE region_name = 'Frozen Fjords'),
     TO_DATE('1055-06-15', 'YYYY-MM-DD')),

    ((SELECT battle_id FROM Battle WHERE battle_name = 'Forest Ambush'),
     (SELECT regiment_id_ FROM Regiment WHERE regiment_name = 'Dracul Guard'),
     (SELECT region_id FROM Region WHERE region_name = 'Carpathian Forest'),
     TO_DATE('1090-03-20', 'YYYY-MM-DD')),

    ((SELECT battle_id FROM Battle WHERE battle_name = 'Dune Skirmish'),
     (SELECT regiment_id_ FROM Regiment WHERE regiment_name = 'Desert Scorpions'),
     (SELECT region_id FROM Region WHERE region_name = 'Sunfire Dunes'),
     TO_DATE('1095-07-10', 'YYYY-MM-DD')),

    ((SELECT battle_id FROM Battle WHERE battle_name = 'Stonehold Clash'),
     (SELECT regiment_id_ FROM Regiment WHERE regiment_name = 'Highland Watch'),
     (SELECT region_id FROM Region WHERE region_name = 'Highland Steppes'),
     TO_DATE('1085-09-30', 'YYYY-MM-DD'));
