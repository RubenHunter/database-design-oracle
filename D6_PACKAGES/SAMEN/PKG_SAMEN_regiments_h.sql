CREATE OR REPLACE PACKAGE PKG_SAMEN_regiments AS

    -- Declare a global collection to store generated name index pairs
    TYPE index_pair IS RECORD (
                                  first_name_index NUMBER,
                                  last_name_index NUMBER
                              );
    TYPE index_pair_table IS TABLE OF index_pair;
    generated_name_indexes index_pair_table := index_pair_table();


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
    FUNCTION timestamp_diff(a timestamp, b timestamp) RETURN NUMBER;

    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER) RETURN NUMBER;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE) return DATE;

    FUNCTION generate_name RETURN VARCHAR2;

    FUNCTION generate_regiment_name RETURN VARCHAR2;

--     PROCEDURE bewijs_Random_M5;

END PKG_SAMEN_regiments;
/