--TASK 5 
--5.1
SELECT
	Code AS COURSE_CODE,
	Title AS COURSE_TITLE,
	CreditHours AS CRIDITS
FROM academic.Courses
ORDER BY CreditHours DESC,Title;

--5.2
SELECT TOP 5 
	Id
FROM [identity].StudentProfiles
ORDER BY NEWID()

--5.3  مش فاهمها 
SELECT Id, Email
FROM [identity].Users
WHERE LEFT(Email, 1)  IN (N' ', NCHAR(9), NCHAR(10), NCHAR(13), NCHAR(160))
   OR RIGHT(Email, 1) IN (N' ', NCHAR(9), NCHAR(10), NCHAR(13), NCHAR(160));

--5.4
SELECT Id, Email
FROM [identity].Users
WHERE Email COLLATE LATIN1_GENERAL_CS_AS<> LOWER(Email) COLLATE LATIN1_GENERAL_CS_AS

---5.5
SELECT Id, Email
FROM [identity].Users
WHERE Email LIKE N'[@]%' OR Email NOT LIKE N'%@%' OR Email NOT LIKE N'%@%.%' 

--5.6
SELECT DISTINCT 
	SUBSTRING(Email,CHARINDEX('@',Email)+1,LEN(Email)-CHARINDEX('@',Email))	AS Provider
FROM [identity].Users
ORDER BY Provider ASC;

--5.7
SELECT 
	ID,
	EMAIL
FROM [identity].Users
ORDER BY 
	CASE
	WHEN LastLoginAtUtc IS NULL THEN 1
	ELSE 0
	END,
	LastLoginAtUtc DESC;

--5.8
SELECT 
	Id,
	CurrencyCode
FROM finance.Payments
WHERE CreatedAtUtc >='2026-10-01' AND CreatedAtUtc <'2026-11-01'

--5.9

SELECT * 
FROM finance.Payments
WHERE CAST(DATEADD(HOUR, 2, CreatedAtUtc) AS TIME)>='00:00:00' AND CAST(DATEADD(HOUR, 2, CreatedAtUtc) AS TIME)<'05:00:00'

-- دي انا فهمتها ومش بيفرق معاها التوقيت صيفي ولا شتوي
SELECT *
FROM finance.Payments
WHERE CAST(CreatedAtUtc AT TIME ZONE 'UTC'
						AT TIME ZONE 'EGYPT STANDARD TIME'
			AS TIME)>='00:00:00'
AND
	  CAST(CreatedAtUtc AT TIME ZONE 'UTC'
						AT TIME ZONE 'EGYPT STANDARD TIME'
			AS TIME)<'06:00:00'

---5.10
SELECT *
FROM attendance.AttendanceSessions 
WHERE DATENAME(WEEKDAY,SessionDate)='FRIDAY'

--5.11
SELECT id, PhoneNumber
FROM [identity].[Users]
WHERE PhoneNumber LIKE '+201[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'
	  OR PhoneNumber LIKE '01[0125][0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]'

--5.12
SELECT
    CONCAT(
        LEFT(PhoneNumber, 3),
        REPLICATE('*', LEN(PhoneNumber) - 5),
        RIGHT(PhoneNumber, 2)
    ) AS MaskedPhoneNumber
FROM [identity].[Users];
--5.13
SELECT
    InvoiceNumber,
    TRY_CAST(
        RIGHT(
            InvoiceNumber,
            CHARINDEX('-', REVERSE(InvoiceNumber)) - 1
        ) AS INT
    ) AS RunningNumber
FROM finance.Invoices
ORDER BY RunningNumber;

--5.14
SELECT
    Title,
    CASE
        WHEN EstimatedMinutes IS NULL THEN 'Not Set'
        ELSE CONCAT(
            EstimatedMinutes / 60,
            ' h ',
            EstimatedMinutes % 60,
            ' min'
        )
    END AS LessonDuration
FROM content.Lessons;
--5.15
SELECT *
FROM communication.Announcements
WHERE Title LIKE '%[%]%'
   OR Body LIKE '%[%]%';
--5.16
SELECT TOP 5 WITH TIES 
*
FROM finance.Invoices
ORDER BY TotalAmount DESC;

--5.17
SELECT TOP 10 PERCENT 
*
FROM finance.Payments
ORDER BY Amount DESC;
--5.18
SELECT *
FROM delivery.Sections
WHERE Location <> 'Hall A'
   OR Location IS NULL;
--5.19
SELECT 
    InvoiceNumber,
    CASE 
    WHEN PaidAmount=0 THEN 'Not Paid'
    ELSE 'Partially Paid'
    end as owedamount,
    CASE 
    WHEN DueAtUtc < SYSUTCDATETIME() THEN 'Overdue' 
    ELSE 'Not overdue'
    END AS OverdueStatus,
    CAST(100.0 * PaidAmount / NULLIF(TotalAmount, 0) AS decimal(5,1)) as percentag
    
FROM finance.Invoices
WHERE PaidAmount<TotalAmount 
    AND TotalAmount<>0
ORDER BY (TotalAmount-PaidAmount) DESC;

--5.20
SELECT * 
FROM [identity].Users
ORDER BY Id
OFFSET 40 ROWS
FETCH NEXT 20 ROW ONLY

--5.21
DECLARE @LastId bigint = 50;
SELECT  TOP 50 Id
FROM operations.AuditLogs
WHERE Id>@LastId
ORDER BY Id ;

--5.22
SELECT TOP 10 ID,CreatedAtUtc 
FROM finance.Payments
ORDER BY CreatedAtUtc DESC,ID;

--5.23