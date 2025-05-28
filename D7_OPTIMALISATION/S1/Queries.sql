SELECT 'S1-A: Battle' AS table_name, (SELECT count(*) FROM BATTLE) AS table_count FROM dual UNION
SELECT 'S1/S2-B/X: Regiment', (SELECT count(*) FROM REGIMENT) FROM dual UNION
SELECT 'S1-C: Region', (SELECT count(*) FROM REGION) FROM dual UNION
SELECT 'S1-D: Battle_History', (SELECT count(*) FROM BATTLE_HISTORY) FROM dual UNION
SELECT 'S1_: Kingdom', (SELECT count(*) FROM KINGDOM) FROM dual UNION
SELECT 'S2_: Location', (SELECT count(*) FROM Location) FROM dual;



-- Query to analyze battle casualties grouped by region

SELECT /*+ NOPARALLEL(bh) */
    r.region_name,
    r.LANDSCAPE_TYPE,
    r.population,
    b.battle_name,
    b.battle_casualties,
    b.battle_winner,
    bh.battle_date,
    SUM(b.battle_casualties) OVER (PARTITION BY r.region_id) AS total_casualties_per_region,
    RANK() OVER (PARTITION BY r.region_id ORDER BY b.battle_casualties DESC) AS rank_within_region
FROM
    Battle b
        JOIN
    Battle_history bh ON b.battle_id = bh.battle_id
        JOIN
    Region r ON bh.region_id = r.region_id
WHERE
    bh.BATTLE_DATE BETWEEN TO_DATE('1400-01-01', 'YYYY-MM-DD') AND TO_DATE('1500-12-31', 'YYYY-MM-DD')
  AND b.BATTLE_WINNER IN ('Victory')
  AND r.POPULATION BETWEEN 40000 AND 50000
  AND r.LANDSCAPE_TYPE IN ('Mountain', 'Hills', 'Peaks')
ORDER BY
    r.REGION_NAME, rank_within_region;

BEGIN
    -- Gather statistics for the Region table
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'Region');

    -- Gather statistics for the Battle table
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'Battle');

    -- Gather statistics for the Battle_history table
    DBMS_STATS.GATHER_TABLE_STATS(ownname => 'PROJECT', tabname => 'Battle_history');
END;
/


-- Drop Battle_history constraints
ALTER TABLE Battle_history DROP CONSTRAINT BATTLE_BATTLE_HISTORY_FK;
ALTER TABLE Battle_history DROP CONSTRAINT REGION_BATTLE_HISTORY_FK;
ALTER TABLE Battle_history DROP CONSTRAINT REGIMENT_BATTLE_HISTORY_FK;

-- Drop Battle_history table
DROP TABLE Battle_history;

-- Recreate Battle_history table
CREATE TABLE Battle_history (
                                battle_id NUMBER NOT NULL,
                                regiment_id NUMBER NOT NULL,
                                region_id NUMBER NOT NULL,
                                battle_date DATE NOT NULL,
                                battle_summary CLOB,
                                CONSTRAINT BATTLE_HISTORY_MERGED_PK_ID PRIMARY KEY (battle_id, regiment_id, region_id),
                                CONSTRAINT BATTLE_BATTLE_HISTORY_FK FOREIGN KEY (battle_id) REFERENCES Battle (battle_id),
                                CONSTRAINT REGION_BATTLE_HISTORY_FK FOREIGN KEY (region_id) REFERENCES Region (region_id),
                                CONSTRAINT REGIMENT_BATTLE_HISTORY_FK FOREIGN KEY (regiment_id) REFERENCES Regiment (regiment_id)
)
    PARTITION BY RANGE (battle_date)
    INTERVAL (NUMTOYMINTERVAL(50, 'YEAR')) -- Automatic Partitioning per 50 years
(
    PARTITION p1300_1350 VALUES LESS THAN (TO_DATE('1350-01-01', 'YYYY-MM-DD')),
    PARTITION p1350_1400 VALUES LESS THAN (TO_DATE('1400-01-01', 'YYYY-MM-DD')),
    PARTITION p1400_1450 VALUES LESS THAN (TO_DATE('1450-01-01', 'YYYY-MM-DD')),
    PARTITION p1450_1500 VALUES LESS THAN (TO_DATE('1500-01-01', 'YYYY-MM-DD')),
    PARTITION p1500_1550 VALUES LESS THAN (TO_DATE('1550-01-01', 'YYYY-MM-DD')),
    PARTITION p1550_1600 VALUES LESS THAN (TO_DATE('1600-01-01', 'YYYY-MM-DD'))
);

SELECT /*+ NOPARALLEL(bh) */
    bh.battle_id,
    bh.regiment_id,
    bh.region_id,
    bh.battle_date,
    bh.battle_summary
FROM Battle_history bh
WHERE bh.battle_date BETWEEN TO_DATE('1400-01-01', 'YYYY-MM-DD') AND TO_DATE('1449-01-01', 'YYYY-MM-DD');


SELECT *
FROM all_tab_partitions
WHERE table_name = 'BATTLE_HISTORY';