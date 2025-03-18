-- Bestand: S1_FILL_database_regiments.sql
-- Locatie: D4_DML/S1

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
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom D'));

INSERT INTO Regiment (regiment_name, regiment_role, commander, established_date, kingdom_id)
VALUES ('9th Golden Lancers', 'Cavalry', 'Charlie Davis', TO_DATE('1220-07-20', 'YYYY-MM-DD'),
        (SELECT kingdom_id FROM Kingdom WHERE kingdom_name = 'Kingdom E'));
