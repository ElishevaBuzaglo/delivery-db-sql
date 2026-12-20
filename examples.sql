--דוגמאות הרצה לאובייקטים שב-project.sql
--להריץ אחרי ScriptDataBaseDelivery.sql ו-project.sql, כל שורה בנפרד
use [delivery]
go
exec priceByweightP 2
select * from notCollectedYet
exec discountPrice
--ממלא תורים להיום לכל הסניפים והשירותים
exec runingAcursorHours
select * from schedulesDay (getdate())
print dbo.isTimeUnAvai(10)
exec apeared 2
--מסמן שהלקוח הופיע, והטריגר checkTimeAvailable מוחק את התור
update appointments set appeared=1 where id=1
select * from appointments
select * from allEmails()
go
/*---------------------clear----------------------*/
--מנקה טבלת תורים - מוחק את כל התורים!
--delete from appointments
--dbcc checkident(appointments,RESEED,0)
