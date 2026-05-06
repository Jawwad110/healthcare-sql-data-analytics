# 🧪 Healthcare SQL Cohort Extraction & Ranking System

## 📌 Overview
This project demonstrates how SQL can be used to extract and analyze healthcare data efficiently.  
The goal is to identify the **latest visit record per patient (PID_BABY)** from large datasets.

---

## 🎯 Objective
- Extract patient-level data for analysis  
- Filter specific healthcare conditions  
- Select the most recent record per patient  
- Improve reporting efficiency  

---

## ⚙️ Tools & Technologies
- SQL Server  
- CTE (Common Table Expressions)  
- Window Functions (ROW_NUMBER)  

---

## 🧠 Approach

- Joined multiple healthcare datasets  
- Applied filters based on visit type and condition  
- Used `ROW_NUMBER()` with `PARTITION BY` to group data  
- Selected latest records using ranking logic  

---

## 📊 SQL Query

```sql
WITH cte AS (
    SELECT 
        tb.HOUSEHOLD_ID,
		ir.WOMAN_NAME,
        tb.SITE_WOMAN_ID,
        tb.WOMAN_ID,
        tb.PID_BABY,
        tb.DT_VISITDUE,
        tb.DT_VISITDONE,
        ir.RANDOM,
        ROW_NUMBER() OVER (
            PARTITION BY tb.PID_BABY 
            ORDER BY tb.DT_VISITDUE DESC
        ) AS rn
    FROM [master_branch].[TODO_BREASTFEEDING] AS tb
    INNER JOIN [master_branch].[INFANT_RANDOMISATION] AS ir 
        ON tb.PID_BABY = ir.PID_BABY
    WHERE 
        tb.VISIT = '1 Days'
        AND tb.VISIT_TYPE = 'Postnatal growth faltering'
)

SELECT *
FROM cte
WHERE rn = 1
ORDER BY DT_VISITDUE DESC;