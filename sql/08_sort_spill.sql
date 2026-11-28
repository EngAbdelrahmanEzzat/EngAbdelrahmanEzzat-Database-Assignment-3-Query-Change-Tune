SET STATISTICS IO, TIME ON;

DECLARE @e TABLE (
    Id bigint,
    StudentId bigint,
    SectionId bigint,
    EnrolledAtUtc datetime2,
    FinalScore decimal(5,2),
    FinalGrade varchar(5),
    Padding char(500)
);

INSERT INTO @e (Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade, Padding)
SELECT Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade,
       CONVERT(char(500), NEWID())
FROM delivery.Enrollments;

SELECT Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade, Padding
FROM @e
ORDER BY FinalScore DESC
OPTION (USE HINT('QUERY_OPTIMIZER_COMPATIBILITY_LEVEL_140'));



SET STATISTICS IO, TIME ON;

CREATE TABLE #e (
    Id bigint,
    StudentId bigint,
    SectionId bigint,
    EnrolledAtUtc datetime2,
    FinalScore decimal(5,2),
    FinalGrade varchar(5),
    Padding char(500)
);

INSERT INTO #e (Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade, Padding)
SELECT Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade,
       CONVERT(char(500), NEWID())
FROM delivery.Enrollments;

SELECT Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade, Padding
FROM #e
ORDER BY FinalScore DESC;

DROP TABLE #e;

SET STATISTICS IO, TIME OFF;