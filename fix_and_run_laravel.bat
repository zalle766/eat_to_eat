@echo off
echo ========================================
echo إصلاح وإعداد نظام Eat to Eat مع MySQL
echo ========================================

echo الخطوة 1: إصلاح ملف .env...
call fix_env_file.bat

echo.
echo الخطوة 2: الانتقال لمجلد Laravel...
cd backend

echo الخطوة 3: إنشاء مفتاح التطبيق...
php artisan key:generate

echo الخطوة 4: تشغيل migrations...
php artisan migrate --force

echo الخطوة 5: إدراج البيانات التجريبية...
php artisan db:seed --force

echo الخطوة 6: إنشاء رابط التخزين...
php artisan storage:link

echo.
echo ========================================
echo تم إعداد Laravel بنجاح!
echo ========================================

echo تشغيل خادم Laravel...
php artisan serve --host=0.0.0.0 --port=8000
