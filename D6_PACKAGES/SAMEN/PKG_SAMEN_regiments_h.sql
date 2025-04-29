CREATE OR REPLACE PACKAGE PKG_SAMEN_regiments AS

    FUNCTION timestamp_diff(a timestamp, b timestamp) RETURN NUMBER;

    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER) RETURN NUMBER;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE) return DATE;

    FUNCTION generate_name RETURN VARCHAR2;

    PROCEDURE bewijs_Random_M5;

END PKG_SAMEN_regiments;
/