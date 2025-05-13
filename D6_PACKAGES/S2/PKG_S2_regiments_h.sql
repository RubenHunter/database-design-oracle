CREATE OR REPLACE PACKAGE PKG_S2_regiments AS
    PRAGMA SERIALLY_REUSABLE;

    MAX_UNIT_AGE_YEARS CONSTANT PLS_INTEGER := 80;
    MIN_DEPLOYMENT_AGE CONSTANT PLS_INTEGER := 16;
    MAX_DEPLOYMENT_AGE CONSTANT PLS_INTEGER := 65;
    -- Record type to store unique combinations
    TYPE regiment_index IS RECORD (
                                      prefix_index NUMBER,
                                      name_index NUMBER,
                                      regiment_number NUMBER
                                  );

    -- Table type to store all generated combinations
    TYPE regiment_index_table IS TABLE OF regiment_index;

    -- Global collection to store generated regiment indexes
    generated_regiment_indexes regiment_index_table := regiment_index_table();
    -- Publieke functies/procedures voor S2
    PROCEDURE empty_tables_s2;

    PROCEDURE bewijs_milestone_M4_S2;
    PROCEDURE test123(test IN NUMBER);
    PROCEDURE generateRegiments(num_of_rows IN NUMBER);
    PROCEDURE generateRegiments_bulk(num_of_rows IN PLS_INTEGER);

    PROCEDURE bewijs_milestone_M5_S2(
        p_aantalrijenEvents IN NUMBER,
        p_aantalrijenRegiments IN NUMBER,
        p_aantalrijenUnits IN NUMBER,
        p_aantalrijenDeployments IN NUMBER
    );
    PROCEDURE bewijs_milestone_6_S2(
        p_aantalrijenEvents IN NUMBER,
        p_aantalrijenRegiments IN NUMBER,
        p_aantalrijenUnits IN NUMBER,
        p_aantalrijenDeployments IN NUMBER,
        p_mode IN VARCHAR2
    );
--     -- Add procedures
--     PROCEDURE add_regiment(
--         p_regiment_name VARCHAR2,
--         p_regiment_role VARCHAR2,
--         p_commander VARCHAR2,
--         p_established_date DATE,
--         p_kingdom_id NUMBER
--     );
--
--     PROCEDURE add_unit(
--         p_unit_name VARCHAR2,
--         p_unit_role VARCHAR2,
--         p_unit_equipment VARCHAR2,
--         p_unit_birth_date DATE,
--         p_regiment_name VARCHAR2
--     );
--
--     PROCEDURE add_event_type(
--         p_event_type_name VARCHAR2,
--         p_starting_position VARCHAR2,
--         p_formation_used VARCHAR2,
--         p_strategic_importance VARCHAR2,
--         p_weather_conditions VARCHAR2,
--         p_tactical_objective VARCHAR2
--     );
--
--     PROCEDURE add_location(
--         p_location_name VARCHAR2,
--         p_region_id NUMBER
--     );
--
--     PROCEDURE add_deployment(
--         p_event_type_name VARCHAR2,
--         p_unit_name VARCHAR2,
--         p_start_date DATE,
--         p_end_date DATE,
--         p_casualties NUMBER,
--         p_supply_status VARCHAR2,
--         p_deployment_outcome VARCHAR2,
--         p_location_name VARCHAR2
--     );

    -- Lookup functions
    FUNCTION lookup_regiment(p_regiment_name VARCHAR2) RETURN NUMBER;
--     FUNCTION lookup_unit(p_unit_name VARCHAR2) RETURN NUMBER;
--     FUNCTION lookup_event_type(p_event_type_name VARCHAR2) RETURN NUMBER;
     FUNCTION lookup_location(p_location_name VARCHAR2) RETURN NUMBER;

     -- all generate functions public for PKG_SAMEN_REGIMENTS.random_bewijs
    FUNCTION generate_Event_type_name RETURN VARCHAR2;
    FUNCTION generate_Event_starting_position RETURN VARCHAR2;
    FUNCTION generate_Event_formation_used RETURN VARCHAR2;
    FUNCTION generate_Event_strategic_importance RETURN VARCHAR2;
    FUNCTION generate_Event_weather_conditions RETURN VARCHAR2;
    FUNCTION generate_Event_tactical_objective RETURN VARCHAR2;
    FUNCTION get_ordinal_suffix(num NUMBER) RETURN VARCHAR2;
    FUNCTION generate_regiment_name RETURN VARCHAR2;
    FUNCTION generate_regiment_role RETURN VARCHAR2;
    FUNCTION generate_unit_role RETURN VARCHAR2;
    FUNCTION generate_unit_equipment(p_unit_role VARCHAR2) RETURN VARCHAR2;
    FUNCTION generate_supply_status RETURN VARCHAR2;
    FUNCTION generate_deployment_outcome RETURN VARCHAR2;



END PKG_S2_regiments;