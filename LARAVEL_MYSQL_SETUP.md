# Eat to Eat - نظام توصيل الطعام مع Laravel و MySQL

نظام شامل لتوصيل الطعام مبني باستخدام Laravel كـ Backend و React كـ Frontend مع قاعدة بيانات MySQL.

## المميزات

### للمستخدمين:
- ✅ تسجيل حساب جديد مع تحديد الموقع بدقة
- ✅ تسجيل الدخول والخروج باستخدام Laravel Sanctum
- ✅ عرض المطاعم المتاحة
- ✅ البحث والتصفية حسب نوع المطبخ
- ✅ لوحة تحكم المستخدم
- ✅ تحديث الملف الشخصي

### لأصحاب المطاعم:
- ✅ تسجيل المطعم مع جميع التفاصيل
- ✅ رفع الصور والوثائق
- ✅ إدارة معلومات المطعم
- ✅ انتظار موافقة الإدارة

### للإدارة:
- ✅ مراجعة طلبات تسجيل المطاعم
- ✅ الموافقة أو الرفض مع الأسباب
- ✅ إدارة المستخدمين والمطاعم

## التقنيات المستخدمة

### Backend:
- **Laravel 12** - إطار عمل PHP
- **MySQL 8.0** - قاعدة البيانات
- **Laravel Sanctum** - للمصادقة
- **Laravel Migrations** - لإدارة قاعدة البيانات
- **Laravel Seeders** - لإدراج البيانات التجريبية

### Frontend:
- **React 18** - مكتبة JavaScript
- **React Router DOM** - للتنقل
- **Tailwind CSS** - للتصميم
- **Heroicons** - للأيقونات
- **Context API** - لإدارة الحالة

## التثبيت والتشغيل

### 1. متطلبات النظام:
- PHP 8.2 أو أحدث
- Composer
- Node.js (الإصدار 18 أو أحدث)
- MySQL 8.0 أو أحدث
- XAMPP (اختياري)

### 2. إعداد قاعدة البيانات:

```sql
-- تشغيل هذا السكريبت في MySQL
CREATE DATABASE IF NOT EXISTS `eattoeat` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 3. إعداد Laravel Backend:

```bash
# الانتقال لمجلد Laravel
cd backend

# تثبيت التبعيات
composer install

# نسخ ملف البيئة (تم إنشاؤه مسبقاً)
# الملف .env موجود بالفعل

# إنشاء مفتاح التطبيق
php artisan key:generate

# تشغيل migrations لإنشاء الجداول
php artisan migrate --force

# إدراج البيانات التجريبية
php artisan db:seed --force

# إنشاء رابط التخزين للملفات
php artisan storage:link

# تشغيل خادم Laravel
php artisan serve
```

### 4. إعداد React Frontend:

```bash
# الانتقال لمجلد Frontend
cd frontend

# تثبيت التبعيات
npm install

# تشغيل خادم التطوير
npm run dev
```

### 5. التشغيل السريع:

```bash
# إعداد النظام بالكامل
setup_complete_system.bat

# أو إعداد Laravel فقط
setup_laravel_mysql.bat

# تشغيل النظام الكامل
start_complete_system.bat
```

## هيكل المشروع

```
eattoeat/
├── backend/                 # Laravel Backend
│   ├── app/
│   │   ├── Http/Controllers/Api/  # API Controllers
│   │   ├── Models/                # Eloquent Models
│   │   └── Providers/             # Service Providers
│   ├── database/
│   │   ├── migrations/            # Database Migrations
│   │   └── seeders/               # Database Seeders
│   ├── routes/
│   │   └── api.php                # API Routes
│   ├── .env                       # Environment Variables
│   └── composer.json              # PHP Dependencies
├── frontend/               # React Frontend
│   ├── src/
│   │   ├── components/     # React Components
│   │   ├── pages/          # Application Pages
│   │   ├── contexts/       # Context Providers
│   │   └── services/       # API Services
│   └── package.json        # Node Dependencies
├── complete_database.sql   # Complete Database Schema
├── create_mysql_database.sql  # Database Creation Script
└── README.md              # This File
```

## API Endpoints

### المصادقة (Authentication):
- `POST /api/register` - تسجيل مستخدم جديد
- `POST /api/login` - تسجيل الدخول
- `POST /api/logout` - تسجيل الخروج

### المطاعم (Restaurants):
- `GET /api/restaurants` - الحصول على المطاعم
- `GET /api/restaurants/{id}` - الحصول على مطعم محدد
- `POST /api/restaurants` - إنشاء مطعم جديد (محمي)
- `PUT /api/restaurants/{id}` - تحديث مطعم (محمي)

### المنتجات (Products):
- `GET /api/restaurants/{id}/products` - منتجات مطعم محدد
- `POST /api/products` - إنشاء منتج جديد (محمي)
- `PUT /api/products/{id}` - تحديث منتج (محمي)

### الطلبات (Orders):
- `GET /api/orders` - الحصول على الطلبات
- `POST /api/orders` - إنشاء طلب جديد
- `GET /api/orders/{id}` - الحصول على طلب محدد
- `PUT /api/orders/{id}/status` - تحديث حالة الطلب

### المستخدمين (Users):
- `GET /api/user` - الحصول على الملف الشخصي
- `PUT /api/user` - تحديث الملف الشخصي

## قاعدة البيانات

### الجداول الرئيسية:
- `users` - المستخدمين (admin, restaurant, courier, customer)
- `restaurants` - المطاعم
- `products` - المنتجات
- `couriers` - السائقين
- `orders` - الطلبات
- `order_items` - عناصر الطلبات
- `reviews` - التقييمات
- `notifications` - الإشعارات

### العلاقات:
- User → Restaurant (One to One)
- User → Courier (One to One)
- User → Orders (One to Many)
- Restaurant → Products (One to Many)
- Restaurant → Orders (One to Many)
- Order → OrderItems (One to Many)

## إعدادات قاعدة البيانات

### ملف .env:
```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=eattoeat
DB_USERNAME=root
DB_PASSWORD=
```

### إعدادات Laravel:
- **Connection**: MySQL
- **Charset**: utf8mb4
- **Collation**: utf8mb4_unicode_ci
- **Authentication**: Laravel Sanctum
- **File Storage**: Local Disk

## الأمان

- تشفير كلمات المرور باستخدام bcrypt
- Laravel Sanctum للمصادقة
- التحقق من صحة البيانات باستخدام Laravel Validation
- حماية من SQL Injection (Eloquent ORM)
- CORS للاتصال الآمن
- Middleware للحماية

## التطوير

### إضافة ميزات جديدة:
1. إنشاء Migration جديد في `backend/database/migrations/`
2. إنشاء Model في `backend/app/Models/`
3. إنشاء Controller في `backend/app/Http/Controllers/Api/`
4. إضافة Routes في `backend/routes/api.php`
5. إنشاء Seeder للبيانات التجريبية

### إضافة جداول جديدة:
1. إنشاء Migration: `php artisan make:migration create_table_name`
2. تشغيل Migration: `php artisan migrate`
3. إنشاء Model: `php artisan make:model ModelName`
4. تحديث العلاقات في Models

## استكشاف الأخطاء

### مشاكل شائعة:

1. **خطأ الاتصال بقاعدة البيانات:**
   - تأكد من تشغيل MySQL
   - تحقق من إعدادات `.env`
   - تأكد من إنشاء قاعدة البيانات `eattoeat`

2. **خطأ في Migration:**
   - تأكد من صحة ملفات Migration
   - استخدم `php artisan migrate:rollback` للتراجع
   - استخدم `php artisan migrate:fresh` لإعادة إنشاء الجداول

3. **خطأ في المصادقة:**
   - تحقق من إعدادات Sanctum
   - تأكد من إرسال التوكن في Header
   - تحقق من صلاحيات المستخدم

4. **خطأ في رفع الملفات:**
   - تأكد من وجود مجلد `storage/app/public`
   - تشغيل `php artisan storage:link`
   - تحقق من صلاحيات الكتابة

## المساهمة

1. Fork المشروع
2. إنشاء branch للميزة الجديدة
3. Commit التغييرات
4. Push للـ branch
5. إنشاء Pull Request

## الترخيص

هذا المشروع مرخص تحت رخصة MIT.

## الدعم

للحصول على الدعم، يرجى فتح issue في GitHub أو التواصل عبر البريد الإلكتروني.

---

**ملاحظة:** تأكد من تغيير APP_KEY في الإنتاج واستخدام كلمات مرور قوية لقاعدة البيانات.
