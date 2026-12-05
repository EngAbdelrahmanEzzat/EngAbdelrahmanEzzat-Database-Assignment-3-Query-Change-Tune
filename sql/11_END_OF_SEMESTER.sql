-- TASK 11
--11.1
UPDATE academic.Courses
SET PassingScore = 65
WHERE Code = 'DSAI';
--11.2
UPDATE delivery.Enrollments
SET FinalGrade = 
CASE 
	WHEN FinalScore>=90 THEN 'A'
	WHEN FinalScore>=80 THEN 'B'
	WHEN FinalScore>=70 THEN 'C'
	WHEN FinalScore>=60 THEN 'D'
	ELSE 'F'
END
WHERE FinalScore IS NOT NULL;


--11.3
DELETE FROM [identity].Roles
WHERE ID=6;
--11.4
CREATE TABLE finance.PaymentsStaging (
    StagingId         bigint IDENTITY(1,1) NOT NULL,
    InvoiceId         bigint        NOT NULL,
    PaymentMethodId   tinyint       NOT NULL,
    Amount            decimal(18,2) NOT NULL,
    CurrencyCode      char(3)       NOT NULL,
    ExternalReference nvarchar(200) NULL,
    PaidAtUtc         datetime2     NULL,
    LoadedAtUtc       datetime2     NOT NULL DEFAULT SYSUTCDATETIME()
);
INSERT INTO finance.PaymentsStaging
    (InvoiceId, PaymentMethodId, Amount, CurrencyCode, ExternalReference, PaidAtUtc)
VALUES
    (1, 1, 1500.00, 'EGP', N'PAY-INV-2026-00001', '2026-11-28 08:15:00'),
    (2, 2,  750.50, 'EGP', N'PAY-INV-2026-00003', '2026-11-28 09:40:00'),
    (3, 1, 3200.00, 'EGP', N'BANK-20261128-003', '2026-11-28 11:05:00');
--لان ال TRUNCATE اسرع في التفريغ 
TRUNCATE TABLE finance.PaymentsStaging;


--11.5
DROP TABLE  dbo.BigEnrollments;          
DROP TABLE  finance.PaymentsStaging;