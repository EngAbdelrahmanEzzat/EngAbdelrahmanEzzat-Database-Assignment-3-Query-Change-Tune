INSERT INTO [academic].[Departments] (Code, Name)
VALUES ('DSAI', 'Data Science & Artificial Intelligence');

DECLARE @DeptId INT = SCOPE_IDENTITY();

INSERT INTO [academic].[Courses]
    (DepartmentId, Code, Title, CreditHours, PassingScore)
VALUES
    (@DeptId, 'DSAI-101', 'Introduction to Data Analysis', 3.00, 60.00);

INSERT INTO [delivery].[AcademicTerms]
    (AcademicYear, TermCode, Name, StartDate, EndDate, RegistrationStartDate, RegistrationEndDate)
VALUES
    (2027, 'Summer', 'Summer 2027', '20270615', '20270831', '20270501', '20270610');

INSERT INTO [communication].[Announcements]
    (SectionId, Title, Body, PublishedAtUtc, ExpiresAtUtc, CreatedByUserId, CreatedAtUtc, UpdatedAtUtc, Status)
VALUES
    (NULL,
     'Summer 2027 Registration Opens on 1 May',
     'Welcome to Data Science & Artificial Intelligence. Please review the syllabus, weekly modules, office hours, and assessment deadlines before the first class.',
     '20270501',
     '20270610',
     1,
     SYSUTCDATETIME(),
     SYSUTCDATETIME(),
     2);

INSERT INTO [identity].[Roles]
    (Code, Name, Description)
VALUES
    ('TEACHING_ASSISTANT',
     'Teaching Assistant',
     'Supports instructors with course delivery, grading, and student assistance.');