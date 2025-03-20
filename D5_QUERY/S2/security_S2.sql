DROP ROLE S2_role1;
-- Maak een rol
CREATE ROLE S2_role1;
-- Maak een user met prefix S2 aan
CREATE USER S2_user IDENTIFIED BY Password1234;

-- die de middelste tabel van je 2 diep (tabel Y) alles mag: DML en DDL.
GRANT ALL ON Unit TO S2_role1;

-- op de onderste tabel (tabel Z) gegevens kan toevoegen, bekijken en verwijderen.
GRANT SELECT, INSERT, DELETE ON Deployment TO S2_role1;



-- die de rechten van de role krijgt
-- Add this after creating the user
GRANT CREATE SESSION TO S2_user;
GRANT CREATE VIEW TO S2_user;
GRANT CREATE ANY VIEW TO S2_user;
GRANT SELECT ON Event_Type TO S2_role1;
GRANT SELECT ON location TO S2_role1;
GRANT S2_role1 TO S2_user;
DROP view S2_view1;


-- Maak een view aan met gegevens uit 2 gekoppelde tabellen (van WXYZ).
CREATE VIEW S2_view1 AS
SELECT
    d.deployment_id,
    d.unit_id,
    u.unit_name,
    u.unit_role,
    d.event_type_id,
    d.start_date,
    d.end_date,
    d.casualties,
    d.supply_status,
    d.deployment_outcome,
    d.location_id
FROM
    Deployment d
        JOIN
    Unit u ON d.unit_id = u.unit_id;

-- Geef gebruiker S2 enkel lees en insert rechten op de view, niet rechtstreeks op de tabellen
GRANT SELECT, INSERT ON S2_view1 TO S2_user;

--SCENARIO S2: De gebruiker S2 moet gegevens via de view kunnen toevoegen aan 1 van de onderliggende tabellen (de key-preserved table).
-- voeg een rij toe in de key preserved table (Deployment) via de view zonder hardcoded ID
INSERT INTO S2_view1 (unit_id, event_type_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES (
           (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
           (SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Reconnaissance'),
           TO_DATE('1222-10-01', 'YYYY-MM-DD'),
           TO_DATE('1222-10-10', 'YYYY-MM-DD'),
           50,
           'Adequate',
           'Victory',
            (SELECT location_id FROM location WHERE location_name = 'Excalibur Fields')
       );

SELECT * FROM S2_view1;


-- Security Check
-- S2:
-- Zoek de privileges van de rol S2_role
/*
SELECT *
FROM DBA_TAB_PRIVS
WHERE GRANTEE = 'S2_USER';

SELECT *
FROM DBA_ROLE_PRIVS;

SELECT *
FROM role_tab_privs
WHERE role = 'S2_ROLE'
ORDER BY TABLE_name;
*/

SELECT *
FROM USER_TAB_PRIVS
WHERE GRANTEE = (SELECT USER FROM dual);

SELECT *
FROM USER_ROLE_PRIVS;

SELECT *
FROM role_tab_privs
WHERE role = 'S2_ROLE1'
ORDER BY TABLE_name;

/*
SELECT *
FROM USER_SYS_PRIVS
WHERE USERNAME = 'S2_USER';
*/
/*
-- Connect as S2_user
CONNECT S2_user/Password1234;

-- Try to query the view
SELECT * FROM S2_view1;

-- Try to insert through the view
INSERT INTO S2_view1 (unit_id, event_type_id, start_date, casualties, supply_status, location_id)
VALUES (
           (SELECT unit_id FROM Unit WHERE ROWNUM = 1),
           (SELECT event_type_id FROM Event_Type WHERE ROWNUM = 1),
           SYSDATE,
           10,
           'Good',
           (SELECT location_id FROM location WHERE ROWNUM = 1)
       );

 */
-- Query the view
SELECT * FROM S2_view1 WHERE deployment_id = (SELECT MAX(deployment_id) FROM Deployment);

-- Query the table directly
SELECT * FROM Deployment WHERE deployment_id = (SELECT MAX(deployment_id) FROM Deployment);