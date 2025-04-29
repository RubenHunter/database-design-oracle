CREATE OR REPLACE PACKAGE PKG_SAMEN_regiments AS

    FUNCTION timestamp_diff(a timestamp, b timestamp) RETURN NUMBER;

    PROCEDURE bewijs_Random_M5;

END PKG_SAMEN_regiments;
/