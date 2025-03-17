
CREATE TABLE Region (
                        region_id NUMBER NOT NULL,
                        region_name VARCHAR2 NOT NULL,
                        population VARCHAR2 NOT NULL,
                        landscape_type VARCHAR2 NOT NULL,
                        kingdom_id NUMBER NOT NULL,
                        CONSTRAINT REGION_ID PRIMARY KEY (region_id)
);


CREATE TABLE location (
                          location_id NUMBER NOT NULL,
                          region_id NUMBER NOT NULL,
                          location_name VARCHAR2 NOT NULL,
                          CONSTRAINT LOCATION_PK PRIMARY KEY (location_id)
);


CREATE TABLE Battle (
                        battle_id NUMBER NOT NULL,
                        battle_name VARCHAR2 NOT NULL,
                        battle_result VARCHAR2 NOT NULL,
                        battle_casualties VARCHAR2 NOT NULL,
                        location_id NUMBER NOT NULL,
                        CONSTRAINT BATTLE_ID PRIMARY KEY (battle_id)
);


CREATE TABLE Kingdom (
                         kingdom_id NUMBER NOT NULL,
                         kingdom_name VARCHAR2 NOT NULL,
                         ruler VARCHAR2 NOT NULL,
                         capital_city VARCHAR2 NOT NULL,
                         established_year DATE NOT NULL,
                         CONSTRAINT KINGDOM_ID PRIMARY KEY (kingdom_id)
);


CREATE TABLE Regiment (
                          regiment_id_ NUMBER NOT NULL,
                          regiment_name VARCHAR2 NOT NULL,
                          regiment_role VARCHAR2 NOT NULL,
                          commander VARCHAR2 NOT NULL,
                          established_date DATE NOT NULL,
                          kingdom_id NUMBER NOT NULL,
                          CONSTRAINT REGIMENT_ID PRIMARY KEY (regiment_id_)
);


CREATE TABLE battle_history (
                                battle_id NUMBER NOT NULL,
                                regiment_id_ NUMBER NOT NULL,
                                region_id NUMBER NOT NULL,
                                battle_date VARCHAR2 NOT NULL,
                                CONSTRAINT REGIMENT_ID PRIMARY KEY (battle_id, regiment_id_, region_id)
);


CREATE TABLE Y_Unit (
                        unit_id NUMBER NOT NULL,
                        regiment_id_ NUMBER NOT NULL,
                        unit_name VARCHAR2 NOT NULL,
                        unit_role VARCHAR2 NOT NULL,
                        unit_equipment VARCHAR2 NOT NULL,
                        unit_birht_date DATE NOT NULL,
                        CONSTRAINT UNIT_ID PRIMARY KEY (unit_id)
);


CREATE TABLE W_Event_Type (
                              event_type_id NUMBER NOT NULL,
                              event_type_name VARCHAR2 NOT NULL,
                              starting_position VARCHAR2 NOT NULL,
                              formation_used VARCHAR2 NOT NULL,
                              strategic_importance VARCHAR2 NOT NULL,
                              weather_conditions VARCHAR2 NOT NULL,
                              tactical_objective VARCHAR2 NOT NULL,
                              CONSTRAINT EVENT_TYPE_ID PRIMARY KEY (event_type_id)
);


CREATE TABLE Z_Deployment (
                              deployment_id NUMBER NOT NULL,
                              event_type_id NUMBER NOT NULL,
                              unit_id NUMBER NOT NULL,
                              start_date DATE NOT NULL,
                              end_date DATE,
                              casualties NUMBER NOT NULL,
                              supply_status VARCHAR2 NOT NULL,
                              deployment_outcome VARCHAR2,
                              location_id NUMBER NOT NULL,
                              CONSTRAINT DEPLOYMENT_ID PRIMARY KEY (deployment_id)
);


ALTER TABLE location ADD CONSTRAINT REGION_LOCATION_FK
    FOREIGN KEY (region_id)
        REFERENCES Region (region_id)
        NOT DEFERRABLE;

ALTER TABLE battle_history ADD CONSTRAINT REGION_BATTLE_HISTORY_FK
    FOREIGN KEY (region_id)
        REFERENCES Region (region_id)
        NOT DEFERRABLE;

ALTER TABLE Z_Deployment ADD CONSTRAINT LOCATION_Z__DEPLOYMENT_FK
    FOREIGN KEY (location_id)
        REFERENCES location (location_id)
        NOT DEFERRABLE;

ALTER TABLE Battle ADD CONSTRAINT LOCATION_BATTLE_FK
    FOREIGN KEY (location_id)
        REFERENCES location (location_id)
        NOT DEFERRABLE;

ALTER TABLE battle_history ADD CONSTRAINT BATTLE_REGIMENT_BATTLE_FK
    FOREIGN KEY (battle_id)
        REFERENCES Battle (battle_id)
        NOT DEFERRABLE;

ALTER TABLE Regiment ADD CONSTRAINT KINGDOM_REGIMENT_FK
    FOREIGN KEY (kingdom_id)
        REFERENCES Kingdom (kingdom_id)
        NOT DEFERRABLE;

ALTER TABLE Y_Unit ADD CONSTRAINT REGIMENT_Y__UNIT_FK
    FOREIGN KEY (regiment_id_)
        REFERENCES Regiment (regiment_id_)
        NOT DEFERRABLE;

ALTER TABLE battle_history ADD CONSTRAINT REGIMENT_REGIMENT_BATTLE_FK
    FOREIGN KEY (regiment_id_)
        REFERENCES Regiment (regiment_id_)
        NOT DEFERRABLE;

ALTER TABLE Z_Deployment ADD CONSTRAINT UNIT_DEPLOYMENT_FK
    FOREIGN KEY (unit_id)
        REFERENCES Y_Unit (unit_id)
        NOT DEFERRABLE;

ALTER TABLE Z_Deployment ADD CONSTRAINT EVENT_TYPE_DEPLOYMENT_FK
    FOREIGN KEY (event_type_id)
        REFERENCES W_Event_Type (event_type_id)
        NOT DEFERRABLE;