<div dir="rtl">

[English](README.md) | **עברית**

# Delivery DB — SQL Server

מסד נתונים ב-SQL Server לחברת משלוחים: סניפים, שליחים, חבילות, איסוף חבילות מהסניף, וקביעת תורים לפי סניף ושירות.

## קבצים

| קובץ | מה יש בו |
|---|---|
| [ScriptDataBaseDelivery.sql](ScriptDataBaseDelivery.sql) | מבנה המסד (7 טבלאות, מפתחות ראשיים וזרים, ערכי ברירת מחדל) ונתוני דוגמה |
| [project.sql](project.sql) | הלוגיקה: פרוצדורות, טריגרים, view, פונקציות וסמנים (cursors) |
| [examples.sql](examples.sql) | דוגמאות הרצה לאובייקטים שב-`project.sql` |

## הטבלאות

| טבלה | תפקיד |
|---|---|
| `Branches` | שם הסניף, הכתובת ושעות הפתיחה |
| `ServicesType` | סוגי השירות, וכמה זמן לוקח כל תור |
| `ServicesBanch` | אילו שירותים כל סניף נותן |
| `appointments` | תורים לפי סניף, שירות, תאריך ושעה |
| `delivers` | השליחים |
| `DeliveringPackage` | החבילות: משקל, יעד, נמען, מחיר והנחה |
| `RecivesPackage` | הגעת החבילה לסניף ואיסוף שלה על ידי הנמען |

## מה `project.sql` מדגים

- **פרוצדורות** — חישוב מחיר לפי משקל (`priceByweightP`), מילוי התורים של סניף ליום אחד לפי שעות הפתיחה (`fillTime`), הנחה של 5% על החבילות של החודש הנוכחי לשליח ששלח הכי הרבה החודש (`discountPrice`), ומייל תזכורת דרך Database Mail על חבילות שעוד לא נאספו (`sendingEmail`).
- **טריגרים** — חישוב מחיר אוטומטי בהוספת חבילה (`tPrice`), חסימה של תור שכבר תפוס (`checkTimeAvailable`), ורישום תאריך ההגעה לסניף ותאריך האיסוף (`recivedDate`, `collectedDate`).
- **סמנים (cursors)** — יצירת תורים לכל הסניפים והשירותים (`runingAcursorHours`), ומחיקת התורים של אתמול (`runingAcursor`).
- ‏**View** — חבילות שעוד לא נאספו, בתוך 7 ימים מההגעה לסניף (`notCollectedYet`).
- **פונקציות** — פונקציה שמחזירה טבלה עם התורים של יום מסוים (`schedulesDay`), פונקציה שבודקת אם תור תפוס (`isTimeUnAvai`), ופונקציה שמאחדת עם `UNION` את המיילים של השליחים והנמענים (`allEmails`).
- **פונקציות חלון (window functions)** — `ROW_NUMBER() OVER (PARTITION BY ...)` בתוך CTE.

## הרצה

1. יוצרים את המסד. הטקסט בעברית נשמר בעמודות `varchar`, לכן צריך collation (הגדרת שפה ומיון) של עברית:
   ```sql
   CREATE DATABASE delivery COLLATE Hebrew_CI_AS;
   ```
2. מריצים ב-SSMS את `ScriptDataBaseDelivery.sql`. הוא יוצר את הטבלאות וטוען את נתוני הדוגמה.
3. מריצים את `project.sql`. הוא יוצר את כל האובייקטים עם `CREATE OR ALTER`, ולכן אפשר להריץ אותו שוב בלי בעיה. נדרש SQL Server 2016 SP1 ומעלה.
4. מנסים את האובייקטים עם `examples.sql`.
5. כדי ש-`sendingEmail` תעבוד, צריך להגדיר Database Mail עם פרופיל בשם `Do_not_reply`.

כל פרטי הקשר בנתוני הדוגמה הם פרטים פיקטיביים.

</div>
