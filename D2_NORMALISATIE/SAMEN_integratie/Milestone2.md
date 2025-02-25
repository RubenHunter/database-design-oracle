Milestone 2: Normalisatie/Integratie
--

Stap 1 Normalisatie
--

    S1
[S1_normalisatie_regimentbattles.pdf](../S1_normalisatie/S1_normalisatie.pdf)

![S1_normalisatie.png](../S1_normalisatie/S1_normalisatie.png)
![S1_na_normalisatie.png](../S1_normalisatie/S1_ERD.png)


    S2
[S2_normalisatie_unitdeployments.pdf](../S2_normalisatie/Normalisatie%20-%20S2_normalisatie.pdf)

![S2_normalisatie.png](../S2_normalisatie/S2_Normalisatie.png)
![S2_na_normalisatie.png](../S2_normalisatie/S2_Normalisatie_ERD.png)



Stap 2: integratie
--
[S1S2_regiments_Integration.pdf](Normalisatie%20-%20Integratie_normalisatie.pdf)

![SAMEN_integratie.png](Normalisatie_Integratie.png)
![Finaal_ERD.png](Integratie_ERD.png)


Stap 3: Domeinen - constraints
--- 
    S1
- battle_history: battle_date must be after regiment established date
- Regiment: established_date must be after kingdom_established_year.
- Regiment: commander name cannot be the same as Kingdom Ruler


    S2
- Deployment: start_date must be after Unit_birth_date
- Deployment: deployment_outcome must be empty if end_date is empty (ongoing deployment)
- Unit: unit_equipment should make sense considering the units role


Tijd
---
- S1: Battle_history houdt alle voorgaande battles bij met hun regiment_id en battle_id en battle_date
- S2: Unit has a birth date. All deployements of said unit are after the birth date.


