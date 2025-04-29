CREATE OR REPLACE PACKAGE BODY PKG_SAMEN_regiments AS

    -- Generation functions
    FUNCTION generate_random_number(min_value IN NUMBER, max_value IN NUMBER)
        RETURN NUMBER
        IS
        random_number NUMBER;
    BEGIN
        random_number := FLOOR(DBMS_RANDOM.VALUE(min_value, max_value + 1));
        RETURN random_number;
    END;

    FUNCTION generate_random_date(start_date IN DATE, end_date IN DATE)
        RETURN DATE
        IS
        days_difference NUMBER;
        random_days NUMBER;
        random_date DATE;
    BEGIN
        -- Calculate the difference in days directly
        days_difference := end_date - start_date;

        -- Generate a random number of days within the range
        random_days := generate_random_number(0, days_difference);

        -- Add the random number of days to the start date
        random_date := start_date + random_days;

        RETURN random_date;
    END;

    FUNCTION timestamp_diff(a timestamp, b timestamp)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT (day    from (a-b))*24*60*60 +
               EXTRACT (hour   from (a-b))*60*60+
               EXTRACT (minute from (a-b))*60+
               EXTRACT (second from (a-b));
    END;



    PROCEDURE bewijs_Random_M5 IS
        -- S1
        v_random_number NUMBER;
        v_random_date DATE;

        -- S2



    BEGIN
        -- S1
        v_random_number := generate_random_number(1, 5);
        DBMS_OUTPUT.PUT_LINE('Willekeurig getal tussen 1 en 5: ' || v_random_number);
        v_random_date := generate_random_date(TO_DATE('01-01-1670', 'DD-MM-YYYY'), TO_DATE('31-12-1670', 'DD-MM-YYYY'));
        DBMS_OUTPUT.PUT_LINE('Willekeurige datum in 1670: ' || v_random_date);


        -- S2

    END;


END PKG_SAMEN_regiments;
/