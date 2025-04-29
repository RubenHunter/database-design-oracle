CREATE OR REPLACE PACKAGE PKG_S1_regiments AS

    PROCEDURE empty_tables_s1;

    PROCEDURE bewijs_milestone_M4_S1;

    PROCEDURE bewijs_milestone_M5_S1(
        p_aantalrijenBattle IN NUMBER,
        p_aantalrijenRegiments IN NUMBER,
        p_aantalrijenRegions IN NUMBER,
        p_aantalrijenLocations IN NUMBER,
        p_aantalrijenKingdoms IN NUMBER,
        p_aantalrijenbattle_history IN NUMBER
        --etc
    );

    FUNCTION lookup_region(p_region_name VARCHAR2) RETURN NUMBER;
    FUNCTION lookup_kingdom(p_kingdom_name VARCHAR2) RETURN NUMBER;

    PROCEDURE test_generate(
        p_aantalrijenRegions IN NUMBER,
        p_aantalrijenLocations IN NUMBER,
        p_aantalrijenBattle IN NUMBER,
        p_aantalrijenKingdoms IN NUMBER,
        p_aantalrijenBattle_history IN NUMBER
    );

   -- alle generates public voor PKG_SAMEN_REGIMENTS.random_bewijs
    FUNCTION generate_Region_name RETURN VARCHAR2;
    FUNCTION generate_Landscape_type RETURN VARCHAR2;
    FUNCTION generate_Location_name RETURN VARCHAR2;


END PKG_S1_regiments;