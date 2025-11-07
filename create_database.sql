-- إعدادات قاعدة البيانات لتطبيق Eat to Eat
-- استخدم هذا الملف في phpMyAdmin لإنشاء قاعدة البيانات

-- إنشاء قاعدة البيانات
CREATE DATABASE IF NOT EXISTS `eattoeat` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- استخدام قاعدة البيانات
USE `eattoeat`;

-- عرض رسالة النجاح
SELECT 'تم إنشاء قاعدة البيانات بنجاح!' as message;
