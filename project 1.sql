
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