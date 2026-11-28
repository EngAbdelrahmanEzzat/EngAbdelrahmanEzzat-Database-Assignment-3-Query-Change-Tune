--TASK 1 
SELECT 
	Studentid,
	TotalAmount,
	PaidAmount,
	TotalAmount-PaidAmount As StillAmountLeft,
	CASE
        WHEN SYSUTCDATETIME() > DueAtUtc
        THEN DATEDIFF(DAY, DueAtUtc, SYSUTCDATETIME())
        ELSE 0
    END AS LateDays
From [finance].[Invoices]
where TotalAmount>PaidAmount;

SELECT 
	Id,
	CASE
        WHEN DueAtUtc<DATEADD(Month,-2,SYSUTCDATETIME()) or (TotalAmount-PaidAmount)>=10000 THEN 'Urgent'
        WHEN DueAtUtc<DATEADD(Month,-1,SYSUTCDATETIME()) THEN 'Medium'
		ELSE 'Low'
    END AS Priority
	
FROM [finance].[Invoices]
WHERE TotalAmount>PaidAmount;

SELECT
    Id,
    CASE
        WHEN DueAtUtc < DATEADD(MONTH, -2, SYSUTCDATETIME()) OR (TotalAmount - PaidAmount) > 10000 THEN 'Urgent'
        WHEN DueAtUtc < DATEADD(MONTH, -1, SYSUTCDATETIME()) THEN 'Medium'
        ELSE 'Low'
    END AS Priority,
    (TotalAmount - PaidAmount) AS AmountOwed
FROM [finance].[Invoices]
WHERE TotalAmount > PaidAmount
ORDER BY
    CASE
        WHEN DueAtUtc < DATEADD(MONTH, -2, SYSUTCDATETIME())
             OR (TotalAmount - PaidAmount) > 10000 THEN 1
        WHEN DueAtUtc < DATEADD(MONTH, -1, SYSUTCDATETIME()) THEN 2
        ELSE 3
    END ,
    (TotalAmount - PaidAmount) DESC;
--END OF TASK 1



--TASK 2