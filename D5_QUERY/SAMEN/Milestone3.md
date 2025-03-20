
Milestone 3: Creatie Databank en Security
---

    Identity columns
---
- Mandatory
    - A: battle: battle_id
    - B/X: regiment: regiment_id
    - Y: unit: unit_id
    - Z: deployment: deployment_id
- other:
    - C: region: region_id
    - W: event_type: event_type_id
    - kingdom: kingdom_id
    - Location: location_id

      Table Counts
---
     Tablecounts
![count_result.png](../Screenshots/Table_Count.png)

Queries
--- 
    S1 @query 1: Battle_History (A) - Battle (A) - Regiment (B/X) - Kingdom 
![S1_query1_studios_games_players.png](../Screenshots/S1_Query1.png)

    S1 @query 2: Region (C) - Battle (A) - Location
![S1_query3_gameservers.png](../Screenshots/S1_Query2.png)

    S2 @query 1: REGIMENT (B/X) - unit (Y) - deployment (Z)
![S2_query1_game_videos.png](../Screenshots/S2_Query1.png)

    S2 @query 2: Unit (Y) - deployment (Z) - Event_Type (W) - Location
![S1_query2_player_locations.png](../Screenshots/S2_Query2.png)

Bewijs Domeinen - constraints M2
--- 

    S1
- Battle_History: Battle_date > Regiment established_date (EST.)

![S1_bewijs_battle_dates.png](../Screenshots/S1_Constraint1.png)

- Regiment: established_date > Kingdom established_date

![S1_bewijs_regiment_date.png](../Screenshots/S1_Constraint2.png)

- Regiment: Commander != Kingdom ruler

![S1_bewijs_commander_name.png](../Screenshots/S1_Constraint3.png)
---
    S2
- Deployment: start date > Unit birth_date

![S2_bewijs_deployment_start_date.png](../Screenshots/S2_Constraint1.png)

- Deployment: Outcome must be empty if end_date is empty (ongoing deployment)

![S2_bewijs_ongoing_deployment.png](../Screenshots/S2_Constraint2.png)


Security
---
IntelliJ Tree View

![tables_views.png](../Screenshots/view_tables.png)

    S1: 

- User Sys privs S1
```
SELECT *
FROM USER_SYS_PRIVS
WHERE USERNAME = (SELECT USER FROM dual);
```

![S1_user_sys_privs.png](..%2FS1%2FS1_user_sys_privs.png)
- User tab privs S1
```
  SELECT *
  FROM USER_TAB_PRIVS
  WHERE GRANTEE = (SELECT USER FROM dual);
```
![S1_user_tab_privs.png](..%2FS1%2FS1_user_tab_privs.png)
- User col privs S1
```
SELECT *
FROM USER_COL_PRIVS;
```
![S1_user_col_privs.png](..%2FS1%2FS1_user_col_privs.png)
- view S1 (synonym) 
![S1_view_topscores.png](..%2FS1%2FS1_view_topscores.png)


    S2:
- User tab privs
```
  SELECT *
  FROM USER_TAB_PRIVS
  WHERE GRANTEE = (SELECT USER FROM dual);
```
![S2_user_tab_privs.png](../Screenshots/S2_security1.png)
- User Role privs S2
```
SELECT *
FROM USER_ROLE_PRIVS;
```
![S2_user_role_privs.png](../Screenshots/S2_security2.png)
- Role Tab privs S2
```
  SELECT *
  FROM role_tab_privs
  WHERE role = 'ROLE_INFLUENCERS'
  ORDER BY TABLE_name;
  ```
![S2_Role_tab_privs.png](../Screenshots/S2_security3.png)

- view s2_view
![s2_view_unit_deploy.png](../Screenshots/S2_view1.png)

- INSERT VIEW - key preserved table
![S2_key_preserved_table.png](../Screenshots/S2_insertview.png)