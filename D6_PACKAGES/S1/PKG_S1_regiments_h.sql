CREATE OR REPLACE PACKAGE PKG_S1_regiments AS
    -- Constants
    MIN_REGION_POPULATION CONSTANT NUMBER := 2000;
    MAX_REGION_POPULATION CONSTANT NUMBER := 100000;
    KINGDOM_ESTABLISHED_START_DATE CONSTANT DATE := TO_DATE('950-01-01', 'YYYY-MM-DD');
    KINGDOM_ESTABLISHED_END_DATE CONSTANT DATE := TO_DATE('1299-12-31', 'YYYY-MM-DD');
    MIN_BATTLE_CASUALTIES CONSTANT NUMBER := 100;
    MAX_BATTLE_CASUALTIES CONSTANT NUMBER := 80000;
    BATTLE_DATE_END_DATE CONSTANT DATE := TO_DATE('1600-01-01', 'YYYY-MM-DD');

    PROCEDURE empty_tables_s1;

    PROCEDURE bewijs_milestone_M4_S1;

    PROCEDURE bewijs_milestone_M5_S1(
        p_aantalrijenBattle IN NUMBER,
        p_aantalrijenRegiments IN NUMBER,
        p_aantalrijenRegions IN NUMBER,
        p_aantalrijenLocations IN NUMBER,
        p_aantalrijenKingdoms IN NUMBER,
        p_aantalrijenbattle_history IN NUMBER
    );

    PROCEDURE bewijs_milestone_6_S1(
        p_mode IN VARCHAR2,
        p_aantalrijenBattle IN NUMBER,
        p_aantalrijenRegiments IN NUMBER,
        p_aantalrijenRegions IN NUMBER,
        p_aantalrijenLocations IN NUMBER,
        p_aantalrijenKingdoms IN NUMBER,
        p_aantalrijenbattle_history IN NUMBER
    );

    FUNCTION lookup_region(p_region_name VARCHAR2) RETURN NUMBER;
    FUNCTION lookup_kingdom(p_kingdom_name VARCHAR2) RETURN NUMBER;


    PROCEDURE generateKingdoms(num_of_rows IN NUMBER);



    PROCEDURE generateRegion(num_of_rows IN NUMBER);
    PROCEDURE generateLocation(num_of_rows IN NUMBER);
    PROCEDURE generateKingdoms_bulk(num_of_rows IN NUMBER);
    PROCEDURE generateLocation_bulk(num_of_rows IN NUMBER);
    PROCEDURE generateRegion_bulk(num_of_rows IN NUMBER);

    -- alle generates public voor PKG_SAMEN_REGIMENTS.random_bewijs
    FUNCTION generate_Region_name RETURN VARCHAR2;
    FUNCTION generate_Landscape_type RETURN VARCHAR2;
    FUNCTION generate_Location_name RETURN VARCHAR2;
    FUNCTION generate_Kingdom_name RETURN VARCHAR2;
    FUNCTION generate_capital_city RETURN VARCHAR2;


    FUNCTION generate_Battle_name(
        t_kingdom_names IN SYS.ODCIVARCHAR2LIST,
        t_location_names IN SYS.ODCIVARCHAR2LIST
    ) RETURN VARCHAR2;

    FUNCTION generate_Battle_result RETURN VARCHAR2;

    -- Combination lists
    TYPE t_used_region_name_combos IS TABLE OF BOOLEAN INDEX BY VARCHAR2(200);
    g_used_region_name_combos t_used_region_name_combos;
    TYPE t_used_kingdom_name_combos IS TABLE OF BOOLEAN INDEX BY VARCHAR2(200);
    g_used_kingdom_name_combos t_used_kingdom_name_combos;
    TYPE t_used_capital_city_name_combos IS TABLE OF BOOLEAN INDEX BY VARCHAR2(200);
    g_used_capital_city_name_combos t_used_capital_city_name_combos;

END PKG_S1_regiments;