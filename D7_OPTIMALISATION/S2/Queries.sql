/*
    Filter op combinatie van event weather conditions en
    formation used om te zien wat de meest voorkomende outcome is
    en te determineren wat de beste strategie is om te winnen per weercondition.
*/
SELECT
    E.weather_conditions,
    E.formation_used,
    D.deployment_outcome,
    COUNT(*) AS outcome_count
FROM Deployment D
         JOIN Event_Type E ON D.event_type_id = E.event_type_id
GROUP BY E.weather_conditions, E.formation_used, D.deployment_outcome
HAVING COUNT(*) = (
    SELECT MAX(COUNT(*))
    FROM Deployment D2
             JOIN Event_Type E2 ON D2.event_type_id = E2.event_type_id
    WHERE E2.weather_conditions = E.weather_conditions
      AND E2.formation_used = E.formation_used
    GROUP BY D2.deployment_outcome
)
ORDER BY E.weather_conditions, E.formation_used, outcome_count DESC;

-- Explain plan doe je door rechtermuisklik op de select query hierboven en dan op explain plan (NIET RAW) te klikken.

BEGIN
    -- Gather statistics for the Deployment table
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'Deployment');

    -- Gather statistics for the Event_Type table
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'Event_Type');

    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'MV_DEPLOYMENT_ANALYSIS');
END;
/
-- Gather statistics for the Deployment and event table (used in the query)
SELECT table_name, num_rows, blocks, last_analyzed
FROM DBA_TAB_STATISTICS
WHERE table_name IN ('DEPLOYMENT', 'EVENT_TYPE', 'MV_DEPLOYMENT_ANALYSIS');
-- size of the table deployment
SELECT segment_name,segment_type, SUM(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM DEPLOYMENT) as table_count
FROM dba_segments
WHERE segment_name='DEPLOYMENT'
GROUP BY segment_name,segment_type;


-- MATERIALIZED VIEW
-- Grant necessary privileges
GRANT CREATE TABLE TO PROJECT;

-- Drop the existing materialized view
DROP MATERIALIZED VIEW MV_DEPLOYMENT_ANALYSIS;
-- Create the materialized view
CREATE MATERIALIZED VIEW MV_DEPLOYMENT_ANALYSIS
            BUILD IMMEDIATE
    REFRESH COMPLETE -- This ensures the view is refreshed automatically
AS
SELECT
    E.weather_conditions,
    E.formation_used,
    D.deployment_outcome,
    COUNT(*) AS outcome_count
FROM Deployment D
         JOIN Event_Type E ON D.event_type_id = E.event_type_id
GROUP BY E.weather_conditions, E.formation_used, D.deployment_outcome
HAVING COUNT(*) = (
    SELECT MAX(COUNT(*))
    FROM Deployment D2
             JOIN Event_Type E2 ON D2.event_type_id = E2.event_type_id
    WHERE E2.weather_conditions = E.weather_conditions
      AND E2.formation_used = E.formation_used
    GROUP BY D2.deployment_outcome
)
ORDER BY E.weather_conditions, E.formation_used, outcome_count DESC;


-- doe de explain plan terug
SELECT * FROM MV_DEPLOYMENT_ANALYSIS;

ALTER PACKAGE PROJECT.PKG_S2_regiments COMPILE BODY;
BEGIN
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(100, 100, 110, 80, 'BULK');
    COMMIT;
    DBMS_MVIEW.REFRESH('MV_DEPLOYMENT_ANALYSIS', 'C'); -- 'C' stands for COMPLETE refresh
END;


/*
-- Drop the regular view
DROP VIEW V_DEPLOYMENT_ANALYSIS;

-- Drop the materialized view
DROP MATERIALIZED VIEW MV_DEPLOYMENT_AGG;

-- Drop the materialized view logs
DROP MATERIALIZED VIEW LOG ON Deployment;
DROP MATERIALIZED VIEW LOG ON Event_Type;
-- All to make the view automaticly update when the tables are updated. because the query is too complicated for just a simple FAST ON COMMIT.
-- SLOWS DOWN THE POPULATING TABLES WITH 2min+

CREATE MATERIALIZED VIEW LOG ON Deployment
    WITH ROWID, SEQUENCE (event_type_id, deployment_outcome)
    INCLUDING NEW VALUES;
CREATE MATERIALIZED VIEW LOG ON Event_Type
    WITH ROWID, SEQUENCE (event_type_id, weather_conditions, formation_used)
    INCLUDING NEW VALUES;
-- Simplified materialized view with fast refresh on commit
CREATE MATERIALIZED VIEW MV_DEPLOYMENT_AGG
            BUILD IMMEDIATE
    REFRESH FAST ON COMMIT
AS
SELECT
    E.weather_conditions,
    E.formation_used,
    D.deployment_outcome,
    COUNT(*) AS outcome_count
FROM Deployment D
         JOIN Event_Type E ON D.event_type_id = E.event_type_id
GROUP BY E.weather_conditions, E.formation_used, D.deployment_outcome;

-- Regular view to filter for maximum outcome counts
CREATE VIEW V_DEPLOYMENT_ANALYSIS AS
SELECT
    weather_conditions,
    formation_used,
    deployment_outcome,
    outcome_count
FROM MV_DEPLOYMENT_AGG A
WHERE outcome_count = (
    SELECT MAX(outcome_count)
    FROM MV_DEPLOYMENT_AGG B
    WHERE B.weather_conditions = A.weather_conditions
      AND B.formation_used = A.formation_used
)
ORDER BY weather_conditions, formation_used, outcome_count DESC;

SELECT * FROM V_DEPLOYMENT_ANALYSIS;
*/



/*
 3. Negative Consequences of a Materialized View
Staleness: The materialized view may not reflect the latest data changes unless refreshed.
Storage Overhead: Materialized views consume additional storage space.
Maintenance Overhead: Refreshing the materialized view can be resource-intensive.

 4. Keep the Materialized View Up-to-Date
To ensure the materialized view is updated with data changes,
 use the REFRESH FAST ON COMMIT option (as shown above). This ensures the view
 is refreshed automatically whenever the underlying tables are modified.

 5. Repopulate the Database with Similar Data
Repopulate the database with similar data using the existing procedures:
 BEGIN
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(100, 100, 110, 80, 'BULK');
    COMMIT;
END;

 6. Recalculate Statistics
Gather statistics for the materialized view and the underlying tables:
 BEGIN
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'DEPLOYMENT');
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'EVENT_TYPE');
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'MV_DEPLOYMENT_ANALYSIS');
END;

 7. Query the Materialized View
Execute the query using the materialized view:
 SELECT * FROM MV_DEPLOYMENT_ANALYSIS;

 8. Conclusion
Each student should analyze the results and discuss:
Performance Improvements: Compare the execution time of the original query vs. the materialized view.
Trade-offs: Discuss the storage and maintenance overhead of the materialized view.
Data Freshness: Evaluate the impact of using REFRESH FAST ON COMMIT on performance and data accuracy.
 */
