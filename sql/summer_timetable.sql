---TASK 4
/*
select * from [delivery].AcademicTerms;
select * from delivery.Sections
fall 2026 اخر ترم حصل 
summer 2027 ده اللي هننسخ فيه ال fall بس مع تغيير رقم الترم 
*/

DECLARE @LASTTERMID INT =(SELECT TOP 1 Id FROM delivery.AcademicTerms where StartDate<CAST(SYSUTCDATETIME() AS DATE) ORDER BY StartDate DESC);

DECLARE @NEWTERMID INT=(SELECT TOP 1 Id FROM delivery.AcademicTerms WHERE AcademicYear='2027' AND TermCode='SUMMER');

INSERT INTO delivery.Sections
	(CourseId,TermId,SectionCode,Capacity,DeliveryMode,Status)
SELECT 
	CourseId,@NEWTERMID,SectionCode,Capacity,DeliveryMode,1
FROM delivery.Sections
WHERE TermId=@LASTTERMID;

