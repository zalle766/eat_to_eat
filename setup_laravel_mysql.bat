@echo off
echo ========================================
echo إعداد Laravel للاتصال مع MySQL
echo ========================================

cd backend

echo إنشاء مفتاح التطبيق...
php artisan key:generate

echo تشغيل migrations...
php artisan migrate --force

echo تشغيل seeders...
php artisan db:seed --force

echo إنشاء رابط التخزين...
php artisan storage:link

echo ========================================
echo تم إعداد Laravel بنجاح!
echo ========================================

echo تشغيل خادم Laravel...
php artisan serve --host=0.0.0.0 --port=8000
