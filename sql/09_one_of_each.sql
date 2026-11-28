--عملت ده عشان يبقى جدول داءم عندي 
SELECT Id, StudentId, SectionId, EnrolledAtUtc, FinalScore, FinalGrade,
       CONVERT(char(500), NEWID()) AS Padding
INTO dbo.BigEnrollments
FROM delivery.Enrollments;--هو ده الجدول 


SET STATISTICS IO, TIME ON;
--هنا جبت ال distinct من غير اي اندكس او ترتيب 
SELECT DISTINCT FinalGrade
FROM dbo.BigEnrollments;

CREATE INDEX IX_BigEnrollments_FinalGrade
ON dbo.BigEnrollments (FinalGrade);
--هنا بعد ما عملت ال index
SELECT DISTINCT FinalGrade
FROM dbo.BigEnrollments;

--هنا اصلا id unique 
SELECT DISTINCT Id
FROM delivery.Enrollments;