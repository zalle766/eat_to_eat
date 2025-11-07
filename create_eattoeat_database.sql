-- إنشاء قاعدة البيانات eattoeat
CREATE DATABASE IF NOT EXISTS `eattoeat` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- استخدام قاعدة البيانات
USE `eattoeat`;

-- عرض رسالة النجاح
SELECT 'تم إنشاء قاعدة البيانات eattoeat بنجاح!' as message;
SELECT 'الآن يمكنك تشغيل Laravel مع MySQL!' as message;
