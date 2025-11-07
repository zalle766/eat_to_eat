@echo off
echo ========================================
echo إعداد نظام Eat to Eat مع Laravel و MySQL
echo ========================================

echo الخطوة 1: إنشاء قاعدة البيانات...
mysql -u root -p < create_mysql_database.sql

echo الخطوة 2: تثبيت تبعيات Laravel...
cd backend
composer install

echo الخطوة 3: إعداد Laravel...
php artisan key:generate
php artisan migrate --force
php artisan db:seed --force
php artisan storage:link

echo الخطوة 4: تثبيت تبعيات Frontend...
cd ..\frontend
npm install

echo ========================================
echo تم إعداد النظام بنجاح!
echo ========================================

echo تشغيل النظام...
cd ..
start_complete_system.bat
