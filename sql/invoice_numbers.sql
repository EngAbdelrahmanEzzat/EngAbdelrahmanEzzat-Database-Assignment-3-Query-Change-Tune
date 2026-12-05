--TASK 3
--3.1
CREATE SEQUENCE [finance].[InvoiceNumberSeq]
AS BIGINT START WITH 1 INCREMENT BY 1;

ALTER TABLE [finance].[Invoices]
ADD CONSTRAINT DF_Invoices_InvoiceNumber
DEFAULT (
    'LAB-INV-'
    + CAST(YEAR(SYSUTCDATETIME()) AS VARCHAR(4))
    + '-'
    + RIGHT('000000' + CAST(NEXT VALUE FOR [finance].[InvoiceNumberSeq] AS VARCHAR(20)), 6)
) FOR InvoiceNumber;

ALTER TABLE [finance].[Invoices]
ADD CONSTRAINT UQ_Invoices_InvoiceNumber UNIQUE (InvoiceNumber)
--3.2
--SELECT TOP 1 * FROM [finance].[Invoices] ORDER BY Id DESC;  84939

DECLARE @Issued DATETIME2(0) = SYSUTCDATETIME();

INSERT INTO [finance].[Invoices]
    (StudentId, TermId, TotalAmount, PaidAmount, IssuedAtUtc, DueAtUtc)
VALUES
    (84939, 5, 4500, 0, @Issued, DATEADD(DAY, 30, @Issued));
---3.3
SELECT NEXT VALUE FOR [finance].[InvoiceNumberSeq] AS Before_tran;

BEGIN TRANSACTION 
SELECT NEXT VALUE FOR [finance].[InvoiceNumberSeq];
ROLLBACK TRANSACTION;

SELECT NEXT VALUE FOR [finance].[InvoiceNumberSeq] AS After_tran;

/* 
اللي حصل هنا انه خد قيمه معينه جوا الترانزاكشن والمشكله ان ال seguance مش بيرجع بالارقام فحصل فجوه حتى لو انت عملت رول باك 
عشان كدا القيمه بعك الترانزاكشن اتغيرت */