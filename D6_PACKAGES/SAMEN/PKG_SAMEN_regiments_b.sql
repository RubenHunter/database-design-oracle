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

    FUNCTION generate_name RETURN VARCHAR2 IS
        TYPE name_list IS TABLE OF VARCHAR2(100);
        first_names name_list := name_list(
                'William', 'John', 'Richard', 'Robert', 'Thomas', 'Henry', 'Edward', 'James', 'Charles', 'George',
                'Arthur', 'Walter', 'Hugh', 'Philip', 'Stephen', 'Alexander', 'David', 'Nicholas', 'Geoffrey', 'Simon',
                'Peter', 'Andrew', 'Matthew', 'Mark', 'Luke', 'Francis', 'Gregory', 'Raymond', 'Roger', 'Edmund',
                'Frederick', 'Gilbert', 'Benedict', 'Gerald', 'Lionel', 'Percival', 'Gawain', 'Lancelot', 'Tristan', 'Gareth',
                'Eustace', 'Ambrose', 'Clement', 'Baldwin', 'Oswald', 'Alfred', 'Cedric', 'Harold', 'Godfrey', 'Anselm',
                'Bertram', 'Randolph', 'Hubert', 'Miles', 'Ralph', 'Elias', 'Ferdinand', 'Victor', 'Adrian', 'Basil',
                'Conrad', 'Ernest', 'Hector', 'Julian', 'Laurence', 'Martin', 'Nigel', 'Oliver', 'Quentin', 'Roland',
                'Sebastian', 'Theodore', 'Vincent', 'Wilfred', 'Xavier', 'Zachary', 'Arnold', 'Bernard', 'Clive', 'Duncan'
                                 );
        last_names name_list := name_list(
                'Smith', 'Johnson', 'Brown', 'Taylor', 'Anderson', 'Thomas', 'Jackson', 'White', 'Harris', 'Martin',
                'Thompson', 'Garcia', 'Martinez', 'Robinson', 'Clark', 'Rodriguez', 'Lewis', 'Lee', 'Walker', 'Hall',
                'Allen', 'Young', 'Hernandez', 'King', 'Wright', 'Lopez', 'Hill', 'Scott', 'Green', 'Adams',
                'Baker', 'Gonzalez', 'Nelson', 'Carter', 'Mitchell', 'Perez', 'Roberts', 'Turner', 'Phillips', 'Campbell',
                'Parker', 'Evans', 'Edwards', 'Collins', 'Stewart', 'Sanchez', 'Morris', 'Rogers', 'Reed', 'Cook',
                'Morgan', 'Bell', 'Murphy', 'Bailey', 'Rivera', 'Cooper', 'Richardson', 'Cox', 'Howard', 'Ward',
                'Torres', 'Peterson', 'Gray', 'Ramirez', 'James', 'Watson', 'Brooks', 'Kelly', 'Sanders', 'Price',
                'Bennett', 'Wood', 'Barnes', 'Ross', 'Henderson', 'Coleman', 'Jenkins', 'Perry', 'Powell', 'Long',
                'Patterson', 'Hughes', 'Flores', 'Washington', 'Butler', 'Simmons', 'Foster', 'Gonzales', 'Bryant', 'Alexander',
                'Black', 'Fletcher', 'Carpenter', 'Mason', 'Cooper', 'Chandler', 'Weaver', 'Tanner', 'Cartwright', 'Shepherd',
                'Baker', 'Brewer', 'Miller', 'Potter', 'Sawyer', 'Skinner', 'Thatcher', 'Wainwright', 'Wheeler', 'Wright'
                                );
        selected_first_name VARCHAR2(100);
        selected_last_name VARCHAR2(100);
    BEGIN
        -- Select a random first name and last name
        selected_first_name := first_names(GENERATE_RANDOM_NUMBER(1, first_names.COUNT));
        selected_last_name := last_names(GENERATE_RANDOM_NUMBER(1, last_names.COUNT));

        -- Combine the first and last name
        RETURN selected_first_name || ' ' || selected_last_name;
    END generate_name;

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