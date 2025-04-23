CREATE OR REPLACE PACKAGE PKG_S1_regiments AS

    PROCEDURE empty_tables_s1;

    PROCEDURE bewijs_milestone_M4_S1;


    FUNCTION lookup_region(p_region_name VARCHAR2) RETURN NUMBER;
    FUNCTION lookup_kingdom(p_kingdom_name VARCHAR2) RETURN NUMBER;



END PKG_S1_regiments;