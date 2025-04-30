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

    -- Function to generate regiment name
    FUNCTION generate_regiment_name RETURN VARCHAR2 IS
        -- Declare local types
        TYPE prefix_list IS TABLE OF VARCHAR2(100);
        TYPE name_list IS TABLE OF VARCHAR2(100);

        -- Lists for prefixes and regiment names
        prefixes prefix_list := prefix_list(
                'Black', 'Golden', 'Iron', 'Royal', 'Crimson', 'Silver', 'Emerald', 'Sapphire',
                'Shadow', 'Storm', 'Fire', 'Frost', 'Thunder', 'Scarlet', 'Azure', 'Obsidian', 'Ivory', 'Verdant'
                                );

        names name_list := name_list(
                'Wolves', 'Eagles', 'Bungaloos', 'Legion', 'Brigade', 'Royal Guard', 'Sentinels',
                'Lancers', 'Archers', 'Cannoneers', 'Knights', 'Shields', 'Riders', 'Paladins', 'Hawks', 'Dragons'
                           );

        -- Variables for the generated name
        regiment_number NUMBER;
        ordinal_suffix VARCHAR2(5);
        selected_prefix VARCHAR2(100);
        selected_name VARCHAR2(100);
        full_name VARCHAR2(255);
    BEGIN
        -- Generate a random regiment number between 1 and 999
        regiment_number := PKG_SAMEN_REGIMENTS.GENERATE_RANDOM_NUMBER(1, 99);
        ordinal_suffix := PROJECT.PKG_S2_REGIMENTS.get_ordinal_suffix(regiment_number);

        -- Select a random prefix and name
        selected_prefix := prefixes(PKG_SAMEN_REGIMENTS.GENERATE_RANDOM_NUMBER(1, prefixes.COUNT));
        selected_name := names(PKG_SAMEN_REGIMENTS.GENERATE_RANDOM_NUMBER(1, names.COUNT));

        -- Combine the components
        IF PKG_SAMEN_REGIMENTS.GENERATE_RANDOM_NUMBER(1, 10) = 1 THEN
            -- 10% chance to generate a name with only two components
            full_name := TO_CHAR(regiment_number) || ordinal_suffix || ' ' || selected_name;
        ELSE
            -- Default: Combine all three components
            full_name := TO_CHAR(regiment_number) || ordinal_suffix || ' ' || selected_prefix;

            -- 10% chance to insert "Cross" between prefix and name
            IF PKG_SAMEN_REGIMENTS.GENERATE_RANDOM_NUMBER(1, 10) = 1 THEN
                full_name := full_name || ' Cross';
            END IF;

            full_name := full_name || ' ' || selected_name;
        END IF;

        RETURN full_name;
    END generate_regiment_name;

    FUNCTION timestamp_diff(a timestamp, b timestamp)
        RETURN NUMBER IS
    BEGIN
        RETURN EXTRACT (day    from (a-b))*24*60*60 +
               EXTRACT (hour   from (a-b))*60*60+
               EXTRACT (minute from (a-b))*60+
               EXTRACT (second from (a-b));
    END;



    PROCEDURE bewijs_Random_M5 IS
        -- SAMEN
        v_random_number NUMBER;
        v_random_date DATE;
        v_random_name VARCHAR2(70);

        -- S1
        v_random_region_name VARCHAR2(100);
        v_random_landscape_type VARCHAR2(100);
        v_random_location_name VARCHAR2(100);
        v_random_kingdom_name VARCHAR2(100);
        v_random_capital_city VARCHAR2(100);
        v_random_battle_name VARCHAR2(100);
        v_random_battle_result VARCHAR2(100);

        -- S2
        -- random event functions
        v_random_event_type_name VARCHAR2(100);
        v_random_event_starting_position VARCHAR2(100);
        v_random_event_formation_used VARCHAR2(100);
        v_random_event_strategic_importance VARCHAR2(100);
        v_random_event_weather_conditions VARCHAR2(100);
        v_random_event_tactical_objective VARCHAR2(100);
        -- random regiment functions
        v_random_ordinal_suffix VARCHAR2(10);
        v_random_regiment_name VARCHAR2(100);
        v_random_regiment_role VARCHAR2(100);
        -- random unit functions
        v_random_unit_role VARCHAR2(100);
        v_random_unit_equipment VARCHAR2(100);
        --random deployment functions
        v_random_supply_status VARCHAR2(100);
        v_random_deployment_outcome VARCHAR2(100);


    BEGIN
        -- SAMEN
        DBMS_OUTPUT.PUT_LINE('SAMEN');
        v_random_number := generate_random_number(1, 10);
        DBMS_OUTPUT.PUT_LINE('Willekeurig getal tussen 1 en 10: ' || v_random_number);
        v_random_date := generate_random_date(TO_DATE('01-01-1670', 'DD-MM-YYYY'), TO_DATE('31-12-1670', 'DD-MM-YYYY'));
        DBMS_OUTPUT.PUT_LINE('Willekeurige datum in 1670: ' || TO_CHAR(v_random_date, 'DD-MM-YYYY'));
        v_random_name := generate_name();
        DBMS_OUTPUT.PUT_LINE('Willekeurige naam: ' || v_random_name);

        -- S1
        DBMS_OUTPUT.PUT_LINE('S1');
        -- random region functions
        v_random_region_name := PKG_S1_REGIMENTS.GENERATE_REGION_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige regio naam: ' || v_random_region_name);
        v_random_landscape_type := PKG_S1_REGIMENTS.GENERATE_LANDSCAPE_TYPE();
        DBMS_OUTPUT.PUT_LINE('Willekeurige landschapstype: ' || v_random_landscape_type);
        -- random location functions
        v_random_location_name := PKG_S1_REGIMENTS.GENERATE_LOCATION_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige locatie naam: ' || v_random_location_name);
        -- random kingdom functions
        v_random_kingdom_name := PKG_S1_REGIMENTS.GENERATE_KINGDOM_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige koninkrijk naam: ' || v_random_kingdom_name);
        v_random_capital_city := PKG_S1_REGIMENTS.GENERATE_CAPITAL_CITY();
        DBMS_OUTPUT.PUT_LINE('Willekeurige hoofdstad: ' || v_random_capital_city);
        -- random battle functions
        v_random_battle_name := PKG_S1_REGIMENTS.GENERATE_BATTLE_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige veldslag naam: ' || v_random_battle_name);
        v_random_battle_result := PKG_S1_REGIMENTS.GENERATE_BATTLE_RESULT();
        DBMS_OUTPUT.PUT_LINE('Willekeurige veldslag resultaat: ' || v_random_battle_result);


        -- S2
        DBMS_OUTPUT.PUT_LINE('S2');
        -- random event functions
        v_random_event_type_name := PKG_S2_REGIMENTS.GENERATE_EVENT_TYPE_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige event type naam: ' || v_random_event_type_name);
        v_random_event_starting_position := PKG_S2_REGIMENTS.GENERATE_EVENT_STARTING_POSITION();
        DBMS_OUTPUT.PUT_LINE('Willekeurige startpositie: ' || v_random_event_starting_position);
        v_random_event_formation_used := PKG_S2_REGIMENTS.GENERATE_EVENT_FORMATION_USED();
        DBMS_OUTPUT.PUT_LINE('Willekeurige formatie: ' || v_random_event_formation_used);
        v_random_event_strategic_importance := PKG_S2_REGIMENTS.GENERATE_EVENT_STRATEGIC_IMPORTANCE();
        DBMS_OUTPUT.PUT_LINE('Willekeurige strategische belangrijkheid: ' || v_random_event_strategic_importance);
        v_random_event_weather_conditions := PKG_S2_REGIMENTS.GENERATE_EVENT_WEATHER_CONDITIONS();
        DBMS_OUTPUT.PUT_LINE('Willekeurige weersomstandigheden: ' || v_random_event_weather_conditions);
        v_random_event_tactical_objective := PKG_S2_REGIMENTS.GENERATE_EVENT_TACTICAL_OBJECTIVE();
        DBMS_OUTPUT.PUT_LINE('Willekeurig tactisch doel: ' || v_random_event_tactical_objective);
        -- random regiment functions
        v_random_ordinal_suffix := PKG_S2_REGIMENTS.GET_ORDINAL_SUFFIX(v_random_number);
        DBMS_OUTPUT.PUT_LINE('Willekeurige ordinale suffix: ' || v_random_ordinal_suffix || ' van ' || v_random_number);
        v_random_regiment_name := GENERATE_REGIMENT_NAME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige regiment naam: ' || v_random_regiment_name);
        v_random_regiment_role := PKG_S2_REGIMENTS.GENERATE_REGIMENT_ROLE();
        DBMS_OUTPUT.PUT_LINE('Willekeurige regiment rol: ' || v_random_regiment_role);
        -- random unit functions
        v_random_unit_role := PKG_S2_REGIMENTS.GENERATE_UNIT_ROLE();
        DBMS_OUTPUT.PUT_LINE('Willekeurige eenheid rol: ' || v_random_unit_role);
        v_random_unit_equipment := PKG_S2_REGIMENTS.GENERATE_UNIT_EQUIPMENT(v_random_regiment_role);
        DBMS_OUTPUT.PUT_LINE('Willekeurige eenheid uitrusting: ' || v_random_unit_equipment);
        --random deployment functions
        v_random_supply_status := PKG_S2_REGIMENTS.GENERATE_SUPPLY_STATUS();
        DBMS_OUTPUT.PUT_LINE('Willekeurige aanvoervoorraad: ' || v_random_supply_status);
        v_random_deployment_outcome := PKG_S2_REGIMENTS.GENERATE_DEPLOYMENT_OUTCOME();
        DBMS_OUTPUT.PUT_LINE('Willekeurige inzet resultaat: ' || v_random_deployment_outcome);

    END;


END PKG_SAMEN_regiments;
/