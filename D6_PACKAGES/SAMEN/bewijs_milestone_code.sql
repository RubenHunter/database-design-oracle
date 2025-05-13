SELECT object_name, object_type
FROM DBA_OBJECTS
WHERE status = 'INVALID'
  AND owner = 'PROJECT';
BEGIN
    DBMS_UTILITY.compile_schema(schema => USER);
END;

SELECT 'S1-A: Battle' AS table_name, (SELECT count(*) FROM BATTLE) AS table_count FROM dual UNION
SELECT 'S1/S2-B/X: Regiment', (SELECT count(*) FROM REGIMENT) FROM dual UNION
SELECT 'S1-C: Region', (SELECT count(*) FROM REGION) FROM dual UNION
SELECT 'S1-D: Battle_History', (SELECT count(*) FROM BATTLE_HISTORY) FROM dual UNION
SELECT 'S1_: Kingdom', (SELECT count(*) FROM KINGDOM) FROM dual UNION
SELECT 'S2-W: Event_Type', (SELECT count(*) FROM Event_Type) FROM dual UNION
SELECT 'S2-Y: Unit', (SELECT count(*) FROM Unit) FROM dual UNION
SELECT 'S2-Z: Deployment', (SELECT count(*) FROM Deployment) FROM dual UNION
SELECT 'S2_: Location', (SELECT count(*) FROM Location) FROM dual;

--proof Milestone M4
BEGIN
    PKG_S1_regiments.empty_tables_s1();
    PKG_S2_REGIMENTS.empty_tables_S2();
    COMMIT;
END;

ALTER PACKAGE PROJECT.PKG_S1_regiments COMPILE BODY;
ALTER PACKAGE PROJECT.PKG_S2_regiments COMPILE BODY;

BEGIN
    PKG_S1_REGIMENTS.bewijs_milestone_M4_S1();
    --PKG_S2_REGIMENTS.bewijs_milestone_m4_s2();
    COMMIT;
END;
/

BEGIN
    -- PKG_SAMEN_REGIMENTS.bewijs_Random_M5();
    PKG_S2_REGIMENTS.bewijs_milestone_M5_S2(30, 30, 30, 30);

    PKG_S1_REGIMENTS.bewijs_milestone_M5_S1(10,10,10,10,10,10);
    END;
/

--testing
    ALTER PACKAGE PROJECT.PKG_S2_regiments COMPILE BODY;

BEGIN
    --S2
    PKG_S2_REGIMENTS.empty_tables_s2();
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_M4_S2();
    COMMIT;
END;

ALTER PACKAGE PROJECT.PKG_S1_regiments COMPILE BODY;
BEGIN
    --S1
    PKG_S1_regiments.empty_tables_s1();
    PKG_S1_regiments.bewijs_milestone_M4_S1();
    COMMIT;
end;
/


BEGIN
    --PKG_S1_REGIMENTS.EMPTY_TABLES_S1();
    --PKG_S2_REGIMENTS.EMPTY_TABLES_S2();
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_M5_S2(30,30,30,60);

    PKG_S1_REGIMENTS.BEWIJS_MILESTONE_M5_S1(3000, 3000, 3000, 3000, 3000, 40000);

    COMMIT;
END;

/
BEGIN
    --PKG_S1_REGIMENTS.EMPTY_TABLES_S1();
    --PKG_S2_REGIMENTS.EMPTY_TABLES_S2();
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_M5_S2(30,30,30,60);
    PKG_SAMEN_REGIMENTS.BEWIJS_RANDOM_M5();
    COMMIT;
END;


ALTER PACKAGE PROJECT.PKG_S2_regiments COMPILE BODY;
BEGIN
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(100, 100, 110, 80, 'BULK');
    COMMIT;
    DBMS_MVIEW.REFRESH('MV_DEPLOYMENT_ANALYSIS', 'C'); -- 'C' stands for COMPLETE refresh
END;
ALTER PACKAGE PROJECT.PKG_S1_regiments COMPILE BODY;
BEGIN
    PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 100, 50, 50, 60, 60, 40000);
    COMMIT;
END;






SELECT REGION_NAME, COUNT(*) AS occurrences
FROM REGION
GROUP BY REGION_NAME
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;
/
BEGIN
    PKG_SAMEN_REGIMENTS.BEWIJS_RANDOM_M5();
    COMMIT;
END;
/

SELECT * FROM DEPLOYMENT;

SELECT
    D.*,
    U.unit_name,
    U.unit_role,
    E.*,
    L.location_name,
    L.REGION_ID
FROM DEPLOYMENT D
         JOIN UNIT U ON D.unit_id = U.unit_id
         JOIN EVENT_TYPE E ON D.event_type_id = E.event_type_id
         JOIN LOCATION L ON D.location_id = L.location_id
ORDER BY DBMS_RANDOM.VALUE()
    FETCH FIRST 10 ROWS ONLY;

-- DROP INDEX idx_regiment_kingdom;
-- ALTER TRIGGER TRG_CHECK_DEPLOYMENT_OUTCOME DISABLE;
BEGIN
    --     PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 3000, 30, 3000, 3000, 3000, 40000);
    PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 3000, 3000, 3000, 3000, 3000, 40000);
    COMMIT;
END;
/

ALTER PACKAGE PKG_S1_REGIMENTS COMPILE;
ALTER PACKAGE PKG_S2_REGIMENTS COMPILE;
BEGIN
--      EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S1_REGIMENTS COMPILE BODY';
--      EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S2_REGIMENTS COMPILE BODY';

    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(30, 30, 30, 60, 'BOTH');

--      EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S1_REGIMENTS COMPILE BODY';
--      EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S2_REGIMENTS COMPILE BODY';

    PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 3000, 3000, 3000, 3000, 3000, 40000);
    COMMIT;
END;
/
DECLARE
    retry_count NUMBER := 0;
BEGIN
    LOOP
        BEGIN
            PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(30, 30, 30, 60, 'BOTH');
            PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 3000, 3000, 3000, 3000, 3000, 40000);
            EXIT; -- Success
        EXCEPTION
            WHEN OTHERS THEN
                IF SQLCODE = -4068 AND retry_count < 3 THEN
                    retry_count := retry_count + 1;
                    -- Recompile packages and retry
                    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S1_REGIMENTS COMPILE BODY';
                    EXECUTE IMMEDIATE 'ALTER PACKAGE PKG_S2_REGIMENTS COMPILE BODY';
                ELSE
                    RAISE;
                END IF;
        END;
    END LOOP;
    COMMIT;
END;
BEGIN
    --     PKG_S1_REGIMENTS.BEWIJS_MILESTONE_6_S1('BOTH', 3000, 30, 3000, 3000, 3000, 40000);
    PKG_S2_REGIMENTS.BEWIJS_MILESTONE_6_S2(30, 30, 30, 600, 'BOTH');
    COMMIT;
END;
/

-- Re-enable trigger
-- ALTER TRIGGER TRG_CHECK_DEPLOYMENT_OUTCOME ENABLE;
SELECT *
FROM V$LOCK
WHERE BLOCK = 1;

SELECT * FROM DEPLOYMENT ORDER BY UNIT_ID;


BEGIN
    DBMS_MONITOR.SESSION_TRACE_ENABLE(session_id => SYS_CONTEXT('USERENV', 'SID'));
END;
/



SELECT * FROM EVENT_TYPE;
SELECT unit_name, COUNT(*) AS occurrences
FROM Unit
GROUP BY unit_name
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

SELECT regiment_name, COUNT(*) AS occurrences
FROM REGIMENT
GROUP BY REGIMENT_NAME
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

SELECT segment_name,segment_type, SUM(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM DEPLOYMENT) as table_count
FROM dba_segments
WHERE segment_name='DEPLOYMENT'
GROUP BY segment_name,segment_type;
SELECT segment_name,segment_type, SUM(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM UNIT) as table_count
FROM dba_segments
WHERE segment_name='UNIT'
GROUP BY segment_name,segment_type;
SELECT segment_name,segment_type, SUM(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM EVENT_TYPE) as table_count
FROM dba_segments
WHERE segment_name='EVENT_TYPE'
GROUP BY segment_name,segment_type;
SELECT segment_name,segment_type, SUM(bytes/1024/1024) MB ,
       (select   COUNT(*) FROM REGIMENT) as table_count
FROM dba_segments
WHERE segment_name='REGIMENT'
GROUP BY segment_name,segment_type;

