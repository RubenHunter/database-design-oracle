-- Create the role
CREATE ROLE S2_role;

-- Grant all DML and DDL permissions on the middle table (Unit)
GRANT ALL ON Unit TO S2_role;

-- Grant SELECT, INSERT, and DELETE permissions on the bottom table (Deployment)
GRANT SELECT, INSERT, DELETE ON Deployment TO S2_role;

-- Create the user
CREATE USER S2_user IDENTIFIED BY Password1234;

-- Grant the role to the user
GRANT S2_role TO S2_user;

-- Create the view with key-preserved columns
CREATE OR REPLACE VIEW S2_view1 AS
SELECT
    d.unit_id,
    d.event_type_id,
    d.start_date,
    d.end_date,
    d.casualties,
    d.supply_status,
    d.deployment_outcome,
    d.location_id
FROM
    Deployment d;

-- Grant SELECT and INSERT permissions on the view to the user
GRANT SELECT, INSERT ON S2_view TO S2_user;

-- Insert a row into the key-preserved table (Deployment) via the view
INSERT INTO S2_view1 (unit_id, event_type_id, start_date, end_date, casualties, supply_status, deployment_outcome, location_id)
VALUES (
           (SELECT unit_id FROM Unit WHERE unit_name = 'Johnson Jhonson'),
           (SELECT event_type_id FROM Event_Type WHERE event_type_name = 'Reconnaissance'),
           TO_DATE('1222-10-01', 'YYYY-MM-DD'),
           TO_DATE('1222-10-10', 'YYYY-MM-DD'),
           50,
           'Adequate',
           'Victory',
            (SELECT location_id FROM location WHERE location_name = 'Lier')
       );

SELECT * FROM S2_view1;