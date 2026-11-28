## TASK 6 : 
اولا نا يعتبر جبت معظم ال OPERATORS زي اولا هيحصل NESTED LOOPده لي لان اولا عندنا INNER JOIN ثانيا انا قولت ان جدول ال STUDENT PROFILE عليه INDEX فكدا 
هو هيكون مرتب على عمود ال PK ثانيا INDEX SEEK , CLUSTERED INDEX SCAN , SORT ,TOP ده برضو انا عرفته قبل ما انفز ال QUERY 
واللي تهت عني هي COMPUTE SCALAR لان المفوض في فانكشنز هتشتغل 

تعالى نعرف عدد الصفوف المتوقعه والحقيقيه لكل Operator ?
1. clustered index scan (invoices) : Estimated:43532 , Actual:50427
2. sort : Estimated: 15, Actual : 159 كده فيه مشكله ان التوقع اصغر بكتير من الحقيقي ولازم نحدث ال statistics 
3. clustered index seek : Estimated:16 , Actual:159 برضو نفس الكلام هنا في توقع غلط 
4. Nested Loops: Estimated:15, Actual:159 برضو التوقع غلط
5. top : Estimated : 15 , Actual:15 

 قراءة الـ STATISTICS IO و TIME
 الاستعلام رجّع 15 صف في 247 ملي ثانية، وأغلب الشغل كان على جدول `Invoices`
 
  **CPU time = 404 ms**
- **Elapsed time = 247 ms**
               scancount logical reads
StudentProfiles	0	       477
Worktable       0	        0
Invoices	   13	       2674
Worktable    	0	         0
كل ال physical reads =0 معناها انه مراحش خالص للديسك 


## task 7 :
7.1 : before : Logical reads=> 1006
      after :  Logical reads=>13

7.2: before: logical reads=>577
     after:  logical reads => 76

7.3: before: logical reads=>1267
     after:  logical reads => 20

7.4: before: logical reads=>130937
     after:  logical reads => 4

7.5: before: logical reads=>728
     after:  logical reads => 6

7.5: before: logical reads=>728
     after:  logical reads => 6


7.6: before: logical reads=>1009
     after:  logical reads => 3

7.6: before: logical reads=>1267
7.6:  after:  logical reads => 18

7.6: before: logical reads=>1267
     after:  logical reads => 18

