# sql-server-database-exercises
SQL Server exercises covering tables, queries, joins, stored procedures, and triggers.
1. الفرق بين DELETE وTRUNCATE
    DELETE يقدر يمسح صفوف معيّنة بشرط WHERE، ولو من غير شرط بيمسح كل الصفوف. TRUNCATE بيفضّي الجدول كله وبيسيب الجدول نفسه موجود.
2. يعني إيه Transaction Log Backup؟
    دي نسخة احتياطية من سجلّ التغييرات اللي حصلت في قاعدة البيانات. بنستخدمها مع النسخة الاحتياطية الكاملة علشان نقدر نرجّع البيانات لوقت معيّن.
3. يعني إيه Database Job؟
    دي مهمة بتحدد خطواتها، وSQL Server Agent يقدر ينفّذها تلقائيًا في ميعاد تختاره، زي إنه يعمل نسخة احتياطية كل يوم
