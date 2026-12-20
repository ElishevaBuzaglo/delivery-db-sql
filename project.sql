use [delivery]
go
/*---------------------procedure----------------------*/
--1
--חישוב מחיר לפי משקל
go
create or alter procedure priceByweightP(@id smallint)
as
begin
declare @weight smallint
select @weight=weight from [dbo].[DeliveringPackage]
where @id=id
declare @price smallint
select @price = @weight*0.5 from [dbo].[DeliveringPackage]
update [dbo].[DeliveringPackage]
set price=@price where id=@id
end
go
/*-----------------------TRIGGER----------------------*/
--1
----טריגר שמפעיל את הפרוצדורה הנ"ל
--טריגר שכל פעם שמכניסים שליחת מוצר-הפרוצדורה של המחיר תופעל
create or alter trigger tPrice
on [dbo].[DeliveringPackage]
after insert --אם עדכון זה אחרי הוספה גם?
as
begin
--מעבר על כל השורות שנוספו, כי בהוספה של כמה חבילות יחד inserted מכיל כמה שורות
declare @id smallint
declare insertedPackages cursor local
for select [Id] from inserted
open insertedPackages
fetch next from insertedPackages into @id
while @@FETCH_STATUS=0
begin
exec dbo.priceByweightP @id
fetch next from insertedPackages into @id
end
close insertedPackages
deallocate insertedPackages
end
go
/*---------------------cursor----------------------*/
--להפעיל את הפרוצדורה ששולחת מייל
--צריך להיות CURSOR שיעבור על הVIEW
--לא נעשה סמן זה כרגע
/*---------------------view----------------------*/
--טבלה שמאגדת את מי שלא אסף עדיין את החבילות עד 7 ימים מקבלת המוצר לסניףוכו
go
create or alter view notCollectedYet as
select [collectedPackage],[receiveName],[recivEmail],[reciveAddress]
from [dbo].[RecivesPackage] left join [dbo].[DeliveringPackage]
on [dbo].[DeliveringPackage].Id=[dbo].[RecivesPackage].packegeId
where [collectedPackage]='false' and GETDATE() <= dateadd(dd,7,[recivedDate])
go
/*---------------------procedure----------------------*/
--3
--ללקוחות שעדיין לא לקחו את החבילה להם הוא ישלח את הפרוצדורה
--שליחת מייל לתזכורת ביום בו החבילה הגיעה לסניף וגם שלושה ימים לאחר מכן
go
create or alter procedure sendingEmail(@id smallint)
as
begin
declare @groupMail varchar(30)
--התנאי על עמודת recivedDate ולא על המשתנה, שעדיין ריק בזמן הבדיקה
--cast ל-date כי GETDATE() כולל שעה ולא יהיה שווה לתאריך בלבד
select @groupMail=[recivEmail] from [dbo].[RecivesPackage]
join [dbo].[DeliveringPackage] on [dbo].[RecivesPackage].packegeId=[dbo].[DeliveringPackage].Id
where @id=[packegeId] and isnull([collectedPackage],0)=0
and ([recivedDate]=cast(GETDATE() as date) or [recivedDate]=cast(dateadd(dd,-3,GETDATE()) as date))
--שולחים רק אם החבילה עומדת בתנאי ויש לה מייל
if @groupMail is not null
begin
--send now the email
exec msdb.dbo.sp_send_dbmail
@profile_name = 'Do_not_reply',
@recipients = @groupMail,
@subject ='Your package has arrived at the branch - החבילה שלך הגיעה אל הסניף',
@body ='Your package has arrived at the branch.
Please come and pick it up within a week of reciving the noficiation.
Otherwise, the package will be returned to the sender.
החבילה שלך הגיעה אל הסניף.
נא לבוא לאסוף אותה תוך שבוע מיום קבלת ההודעה- אחרת החבילה תוחזר לשולח'
end
end
go
/*---------------------procedure----------------------*/
--4
--פרוצדורה שמוחקת תור לפי קוד-השימוש הוא ע"י הסמן שמוחק את התורים של אתמול
go
create or alter procedure delIdapp(@id smallint)
as
begin
delete [dbo].[appointments]
where id=@id
end
go
/*---------------------cursor----------------------*/
--1
--מוחקת מטבלת תורים
/*---------------------procedure----------------------*/
--פרוצדורה להפעלת הסמן
create or alter procedure runingAcursor
as
begin
declare @delIdapp smallint
declare crs cursor
--השוואה לתאריך המלא של אתמול, כי day() לבד מתעלם מהחודש ובאחד בחודש יוצא 0
for select [Id] from [dbo].[appointments]
where [date]=cast(dateadd(dd,-1,getdate()) as date)
open crs
--שולף רשומה ראשונה
fetch next from crs into @delIdapp
while @@FETCH_STATUS=0
begin
--הפעלת הפרוצדורה של המחיקה
exec delIdapp @delIdapp
fetch next from crs into  @delIdapp
end
close crs
deallocate crs
end
go
/*---------------------procedure----------------------*/
/*--פרוצדורה שעושה 5% הנחה
--יתכן שימוש בעתיד
go
alter procedure discount(@id smallint)
as
begin
update [dbo].[DeliveringPackage]
set [discountPrice]=[price]*0.95
where id=@id
end
go*/
/*---------------------row number----------------------*/
--פרוצדורה שעושה הנחה של 5 אחוז למי ששלח הכי הרבה מוצרים בחודש המסויים שבו אני מפעילה את הפרוצדורה
go
create or alter procedure discountPrice
as
begin
--רק משלוחים של החודש הנוכחי נספרים ומקבלים הנחה
with q1
as
(select ROW_NUMBER() over(partition by [deliversId]order by [deliversId] ) as sumDelivers,*
from [dbo].[DeliveringPackage]
where year([deliverDate])=year(getdate()) and month([deliverDate])=month(getdate()))
--select * from q1
--where sumDelivers =(select max(sumDelivers) from q1)
update q1
set [discountPrice]=[price]*0.95
where [deliversId] in(select [deliversId] from q1 where sumDelivers in
(select max(sumDelivers) from q1))
end
go
/*---------------------procedure----------------------*/
--פרוצדורה מקבלת סניף וקוד שירות ועליו ממלאה את השעות ליום אחד
go
create or alter procedure fillTime(@idBranch smallint,@idService smallint)
as
begin
declare @openTime time--הבאנו את זמן פתיחה לפי הקוד סניף
select @openTime=[openTime] from [dbo].[Branches] where @idBranch=Id
declare @closeTime time--הבאנו את זמן סגירה לפי הקוד סניף
select @closeTime=[closeTime] from [dbo].[Branches] where @idBranch=Id
declare @serviceTime time--הבאנו את זמן שירות לפי הקוד שירות
select @serviceTime=[serviceTime] from [dbo].[ServicesType]where @idService=Id
declare @temp time=@serviceTime
insert into [dbo].[appointments]([idBranch],[time],[date],[idService])
values (@idBranch,@openTime,GETDATE(),@idService)
while  @closeTime>DATEADD(second,datediff(second,0,@openTime),@serviceTime)
begin
insert into [dbo].[appointments]([idBranch],[time],[date],[idService])
values (@idBranch,DATEADD(second,datediff(second,0,@openTime),@serviceTime),GETDATE(),@idService)
set @serviceTime=DATEADD(second,datediff(second,0,@serviceTime),@temp)
end
end
go
/*---------------------cursor----------------------*/
--הסמן שעובר על כל הסניפים ושירותים ומסדר להם את השעות של התורים
create or alter procedure runingAcursorHours
as
begin
declare @idBranch smallint
declare @idService smallint
select @idBranch=idBranch from ServicesBanch
select @idService=idService from ServicesBanch
declare @uppDay smallint
--print 'aaaaa'
declare passBranch cursor
for select[idService],[idBranch]  from [dbo].[ServicesBanch]
group by [idBranch],[idService]
open passBranch
--שולף רשומה ראשונה
fetch next from passBranch into @idService,@idBranch
while @@FETCH_STATUS=0
begin
--print @idBranch
--print @idService
--הפעלת הפרוצדורה של מילוי השעות
exec fillTime @idBranch,@idService
fetch next from passBranch into  @idService,@idBranch
end
close passBranch
deallocate passBranch
end
go
/*---------------------function----------------------*/
--table--
--פונקציה שמוציאה טבלה עם השעות והתאריך לאותו יום -תורים
go
create or alter function schedulesDay(@date date)
returns @schTable
table ([idBranch] smallint,[branchesName] varchar(20),[idService] smallint,[name] varchar(20),appoDate date,appoTime time)
as
begin
--מוציאה רק את השעות שיש בהן שם, כלומר תורים שנקבעו
insert into @schTable select[idBranch],Branches.[name],
[idService],[dbo].[appointments].[name],@date,[time]
from[dbo].[appointments] join[dbo].[Branches]
on [dbo].[appointments].idBranch=[dbo].[Branches].Id
where date=@date and [appointments].[name] is not null
 return
end
go
/*---------------------trigger----------------------*/
--כשרוצים לקבוע תור בודק האם התור- השעה תפוסה
--וגם אם הלקוח הופיע מוחקים אותו מטבלת התורים
go
create or alter trigger checkTimeAvailable
on [dbo].[appointments]
after update
as
begin
--בדיקה על כל השורות שעודכנו, ולא רק על אחת מהן
if update(name) and exists(select * from deleted where [name] is not null)
begin
print 'התור תפוס'
rollback transaction
return
end
if update (appeared)
begin
delete [dbo].[appointments]
where id in(select id from inserted where appeared=1)
end
end
go
/*---------------------function----------------------*/
--2
--בודקת האם השם השורה (התור) תפוס/ה
--בסוף לא השתמשנו אך אנו רוצות שישאר כדי שאם נרצה לבדוק לגבי תור ספציפי-בקרה
go
create or alter function isTimeUnAvai(@id smallint) returns bit
as
begin
declare @name varchar(20)
if exists( select * from [dbo].[appointments]
where Id=@id and [name] is null)
return 0
return 1
end
go
/*---------------------procedure----------------------*/
--7
--פרוצדורה שממלאת מראש על הופעה של אדם FALSE
go
create or alter procedure apeared(@id smallint)
as
begin
update [dbo].[appointments]
set appeared='False'
where Id=@id
end
go
/*---------------------trigger----------------------*/
--כאשר מעדכנים שאספו את החבילה מעדכן את התאריך- בעת עדכון
go
create or alter trigger collectedDate
on [dbo].[RecivesPackage]
after update
as
begin
if update([collectedPackage])
begin
--רק לחבילות שעכשיו סומנו כנאספו, כדי לא לשנות תאריך של חבילות שנאספו קודם
update [dbo].[RecivesPackage]
set [collectionDate]=GETDATE()
where Id in(select inserted.Id from inserted join deleted on inserted.Id=deleted.Id
where inserted.[collectedPackage]=1 and isnull(deleted.[collectedPackage],0)=0)
end
end
go
/*---------------------trigger----------------------*/
--ברגע שהחבילה הגיע לסניף תאריך קבלת מוצר יתעדכן לתאריך של היום עובד בעת הוספה בלבד
go
create or alter trigger recivedDate
on [dbo].[RecivesPackage]
after insert
as
begin
--בהוספה השורות החדשות נמצאות ב-inserted (הטבלה deleted ריקה)
update [dbo].[RecivesPackage]
set [recivedDate]=GETDATE()
where Id in(select Id from inserted where [recivedPackage]=1)
end
go
/*---------------------procedure----------------------*/
--בודק אם האדם הופיע ואם כן מוחק אותו מטבלת תורים
--פרוצדורה ולא פונקציה, כי פונקציה לא יכולה למחוק או להפעיל פרוצדורה
--בסוף לא השתמשנו אולי בעתיד
go
create or alter procedure delAppeared(@id smallint)
as
begin
delete [dbo].[appointments]
where id=@id and appeared=1
end
go
/*---------------------function----------------------*/
--union
--מאגד את המיילים של כל הלקוחות שולחים ומקבלים
--ובעתיד אם נרצה לשלוח הודעה לכולם כגון פרסומת
--או שסניף מסויים עתיד להסגר שיהיה לנו רשימת תפוצה
go
create or alter function allEmails() returns table
as
return
select distinct [dbo].[delivers].[name] as 'שם לקוח',[email] as 'כתובת מייל'
from [dbo].[delivers]
union
select distinct[receiveName] ,[recivEmail]from [dbo].[DeliveringPackage]
go
/*/*---------------------procedure----------------------*/
--2
--מוחק את האדם שהופיע בתורים
go
alter procedure deleteAppeared(@id smallint)
as
begin
delete [dbo].[appointments]
where id=@id
end
go
/*---------------------trigger----------------------*/
--2
--כאשר הלקוח הופיע מוחק אותו מטבלת תורים כדי לא להעמיס
go
alter trigger appeared
on [dbo].[appointments]
after update
as
begin
declare @id int
select @id=id from inserted
declare @appeared bit =(select appeared from appointments where id=@id)
if(@appeared=1)
exec deleteAppeared @id
end*/
