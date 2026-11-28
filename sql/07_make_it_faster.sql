CREATE INDEX IX_Users_Email        ON [identity].Users (Email)        INCLUDE (FirstName, LastName);
CREATE INDEX IX_Users_LastName     ON [identity].Users (LastName)     INCLUDE (FirstName, Email);
CREATE INDEX IX_Users_CreatedAtUtc ON [identity].Users (CreatedAtUtc) INCLUDE (Email);
CREATE INDEX IX_Payments_PaidAtUtc ON finance.Payments (PaidAtUtc) INCLUDE (InvoiceId, Amount);
CREATE INDEX IX_Invoices_Number    ON finance.Invoices (InvoiceNumber);
-- query 1(before)
set statistics io , time on;
SELECT Id, Email
FROM [identity].Users
WHERE YEAR(CreatedAtUtc) = 2026
AND MONTH(CreatedAtUtc) = 3;
set statistics io , time off;
--guery 1(after)
set statistics io , time on;
SELECT Id, Email
FROM [identity].Users
WHERE CreatedAtUtc>='2026-03-01' and CreatedAtUtc<'2026-04-01'
set statistics io , time off;

-------------------------------------
--query 2(before)
set statistics io , time on;
SELECT Id, InvoiceId, Amount
FROM finance.Payments
WHERE DATEDIFF(DAY, PaidAtUtc,
               SYSUTCDATETIME()) <= 30;
set statistics io , time off;
--query 2 (after)
SET STATISTICS IO, TIME ON;
SELECT Id, InvoiceId, Amount
FROM finance.Payments
WHERE PaidAtUtc >= DATEADD(DAY, -30, CAST(CAST(SYSUTCDATETIME() AS date) AS datetime2));
SET STATISTICS IO, TIME OFF;

---------------------------------------------
--query 3 (before)
set statistics io , time on;
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE LEFT(LastName, 3) = N'Abd';
set statistics io , time off
--query 3 (after)
set statistics io , time on;
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE LastName like 'Abd%';
set statistics io , time off

---------------------------------------
--query 4(before)
set statistics io , time on;
 SELECT *
FROM operations.AuditLogs
WHERE Id + 1 = 50001;
set statistics io , time off
--query 4(after)
set statistics io , time on;
 SELECT *
FROM operations.AuditLogs
WHERE Id = 50000;
set statistics io , time off
-------------------------------------
--query 5(before)
set statistics io , time on;
 SELECT Id, TotalAmount, PaidAmount
FROM finance.Invoices
WHERE InvoiceNumber
      = N'LAB-INV-2026-000001';
set statistics io , time off
--query 5(after)
set statistics io , time on;
 SELECT Id, TotalAmount, PaidAmount
FROM finance.Invoices
WHERE InvoiceNumber
      = 'LAB-INV-2026-000001';
set statistics io , time off
-------------------------------------
--query 6(before)
set statistics io , time on;
DECLARE @Email NVARCHAR(320) = N'academic.office@northbridge.edu';
SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE UPPER(Email) = UPPER(@Email);
set statistics io , time off
--query 6(after)
set statistics io , time on;

SELECT Id, FirstName, LastName
FROM [identity].Users
WHERE (Email) = (@Email);
set statistics io , time off
---------------------------------------------------------
--query 7(before)
DECLARE @LastName NVARCHAR(100) = N'Hassan';
SELECT Id, FirstName, Email
FROM [identity].Users
WHERE (@LastName IS NULL
OR LastName = @LastName);
set statistics io , time off
--query 7(after)
set statistics io , time on;
SELECT Id, FirstName, Email
FROM [identity].Users
WHERE (@LastName IS NULL
OR LastName = @LastName)
OPTION(RECOMPILE)--ده وظيفته انه بيتشك على المتغير الاول لو لقاه NULLهيتجاهل الشرط 
set statistics io , time off
---------------------------------------------------------

