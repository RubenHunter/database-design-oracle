SELECT object_name, object_type
FROM DBA_OBJECTS
WHERE status = 'INVALID'
  AND owner = 'PROJECT';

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