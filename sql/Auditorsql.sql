--TASK 12
--12.1
CREATE TABLE academic.CoursePassMarkHistory (
    Id            bigint IDENTITY(1,1) PRIMARY KEY,
    CourseId      int          NOT NULL,
    OldPassMark   decimal(5,2) NOT NULL,
    NewPassMark   decimal(5,2) NOT NULL,
    ChangedAtUtc  datetime2    NOT NULL,
    ChangedBy     nvarchar(128) NOT NULL
);

DECLARE @DepartmentId int = 1;        
DECLARE @NewMark decimal(5,2) = 65;   



UPDATE academic.Courses
SET PassingScore = @NewMark
OUTPUT
    inserted.Id,
    deleted.PassingScore,
    inserted.PassingScore,
    SYSUTCDATETIME(),
    ORIGINAL_LOGIN() ---دي انا كنت مش عارفها بس هي بتسجلي اسم الجهاز اللي انت مسجل منه 
INTO academic.CoursePassMarkHistory
     (CourseId, OldPassMark, NewPassMark, ChangedAtUtc, ChangedBy)
WHERE DepartmentId = @DepartmentId
  AND PassingScore <> @NewMark;
select * from academic.CoursePassMarkHistory


-- 12.2
CREATE TABLE communication.AnnouncementsArchive (
    Id              bigint         NOT NULL PRIMARY KEY,
    SectionId       bigint         NULL,
    Title           nvarchar(200)  NOT NULL,
    Body            nvarchar(max)  NOT NULL,
    PublishedAtUtc  datetime2      NULL,
    ExpiresAtUtc    datetime2      NULL,
    CreatedByUserId bigint         NOT NULL,
    CreatedAtUtc    datetime2      NOT NULL,
    UpdatedAtUtc    datetime2      NOT NULL,
    Status          tinyint        NOT NULL,
    ArchivedAtUtc   datetime2      NOT NULL DEFAULT SYSUTCDATETIME()
);

DELETE FROM communication.Announcements
OUTPUT deleted.Id,
       deleted.SectionId,
       deleted.Title,
       deleted.Body,
       deleted.PublishedAtUtc,
       deleted.ExpiresAtUtc,
       deleted.CreatedByUserId,
       deleted.CreatedAtUtc,
       deleted.UpdatedAtUtc,
       deleted.Status
INTO communication.AnnouncementsArchive
     (Id, SectionId, Title, Body, PublishedAtUtc, ExpiresAtUtc,
      CreatedByUserId, CreatedAtUtc, UpdatedAtUtc, Status)
WHERE SYSUTCDATETIME() > DATEADD(MONTH, 6, ExpiresAtUtc);

