@echo off
echo ========================================
echo    بدء نظام Eat to Eat - تسجيل المستخدم
echo ========================================
echo.

echo [1/5] فحص Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Node.js غير مثبت
    echo يرجى تثبيت Node.js من https://nodejs.org/
    pause
    exit /b 1
) else (
    echo ✅ Node.js مثبت
)

echo.
echo [2/5] تثبيت تبعيات الخادم الخلفي...
cd backend
if not exist node_modules (
    echo تثبيت تبعيات الخادم الخلفي...
    npm install
    if %errorlevel% neq 0 (
        echo ❌ فشل في تثبيت تبعيات الخادم الخلفي
        pause
        exit /b 1
    )
) else (
    echo ✅ تبعيات الخادم الخلفي مثبتة
)

echo.
echo [3/5] تثبيت تبعيات الواجهة الأمامية...
cd ..\frontend
if not exist node_modules (
    echo تثبيت تبعيات الواجهة الأمامية...
    npm install
    if %errorlevel% neq 0 (
        echo ❌ فشل في تثبيت تبعيات الواجهة الأمامية
        pause
        exit /b 1
    )
) else (
    echo ✅ تبعيات الواجهة الأمامية مثبتة
)

echo.
echo [4/5] بدء الخادم الخلفي...
cd ..\backend
start "Eat to Eat Backend" cmd /k "echo بدء الخادم الخلفي... && npm start"

echo انتظار بدء الخادم الخلفي...
timeout /t 5 /nobreak >nul

echo.
echo [5/5] بدء الواجهة الأمامية...
cd ..\frontend
start "Eat to Eat Frontend" cmd /k "echo بدء الواجهة الأمامية... && npm run dev"

echo انتظار بدء الواجهة الأمامية...
timeout /t 8 /nobreak >nul

echo.
echo ========================================
echo           تم بدء النظام بنجاح!
echo ========================================
echo.
echo ✅ الخادم الخلفي: http://localhost:5000
echo ✅ الواجهة الأمامية: http://localhost:5173
echo ✅ صفحة التسجيل: http://localhost:5173/user/register
echo ✅ صفحة تسجيل الدخول: http://localhost:5173/user/login
echo.
echo الميزات المتاحة:
echo - نموذج تسجيل متعدد الخطوات
echo - تحديد الموقع التلقائي
echo - التحقق من صحة البيانات
echo - معالجة الأخطاء باللغة العربية
echo - تصميم جميل ومتجاوب
echo.
echo سيتم فتح صفحة التسجيل الآن...
timeout /t 3 /nobreak >nul
start http://localhost:5173/user/register

echo.
echo 🎉 استمتع باستخدام Eat to Eat!
echo.
echo إذا واجهت أي مشاكل، تحقق من:
echo 1. أن MySQL يعمل
echo 2. أن قاعدة البيانات eattoeat موجودة
echo 3. أن المنافذ 5000 و 5173 متاحة
echo.
pause
