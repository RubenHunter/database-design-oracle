SELECT object_name, object_type
FROM DBA_OBJECTS
WHERE status = 'INVALID'
  AND owner = 'PROJECT';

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
    PKG_SAMEN_REGIMENTS.bewijs_Random_M5();
    PKG_S1_REGIMENTS.bewijs_milestone_M5_S1();
    PKG_S2_REGIMENTS.bewijs_milestone_M5_S2();
end;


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
    PKG_S1_REGIMENTS.EMPTY_TABLES_S1();
    --PKG_S2_REGIMENTS.EMPTY_TABLES_S2();
   -- PKG_S2_REGIMENTS.TEST123(2);
    -- Werkt niet omdat kingdom leeg is, als ik 5,0,5,5 doe werkt het wel (25 rows units for 5 rows of regiments).
--     PKG_S2_REGIMENTS.BEWIJS_MILESTONE_M5_S2(30,25,30,60);
    PKG_S1_REGIMENTS.BEWIJS_MILESTONE_M5_S1(3000, 3000, 3000, 3000, 3000, 40000);
    COMMIT;
END;
/
SELECT * FROM DEPLOYMENT;