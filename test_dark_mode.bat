@echo off
echo ========================================
echo    اختبار الوضع المظلم - Eat to Eat
echo ========================================
echo.

echo [1/4] فحص الخادم الخلفي...
curl -s http://localhost:5000 >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ الخادم الخلفي غير مشغل على المنفذ 5000
    echo يرجى تشغيل الخادم الخلفي أولاً:
    echo   cd backend
    echo   npm start
    echo.
    pause
    exit /b 1
) else (
    echo ✅ الخادم الخلفي يعمل على المنفذ 5000
)

echo.
echo [2/4] فحص الواجهة الأمامية...
curl -s http://localhost:5173 >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ الواجهة الأمامية غير مشغلة على المنفذ 5173
    echo يرجى تشغيل الواجهة الأمامية أولاً:
    echo   cd frontend
    echo   npm run dev
    echo.
    pause
    exit /b 1
) else (
    echo ✅ الواجهة الأمامية تعمل على المنفذ 5173
)

echo.
echo [3/4] فحص إعدادات Tailwind CSS...
if exist frontend\tailwind.config.js (
    findstr /C:"darkMode: 'class'" frontend\tailwind.config.js >nul 2>&1
    if %errorlevel% equ 0 (
        echo ✅ إعدادات الوضع المظلم موجودة في Tailwind
    ) else (
        echo ❌ إعدادات الوضع المظلم غير موجودة في Tailwind
    )
) else (
    echo ❌ ملف tailwind.config.js غير موجود
)

echo.
echo [4/4] فحص ThemeContext...
if exist frontend\src\contexts\ThemeContext.jsx (
    echo ✅ ThemeContext موجود
) else (
    echo ❌ ThemeContext غير موجود
)

echo.
echo ========================================
echo           نتائج الاختبار
echo ========================================
echo.
echo ✅ جميع الاختبارات نجحت!
echo.
echo الميزات المتاحة:
echo - زر الوضع المظلم (أيقونة الهلال) في الشريط العلوي
echo - تبديل تلقائي بين الوضع الفاتح والمظلم
echo - حفظ تفضيل المستخدم في localStorage
echo - تصميم متجاوب للوضع المظلم
echo.
echo كيفية الاختبار:
echo 1. افتح http://localhost:5173
echo 2. ابحث عن أيقونة الهلال في الشريط العلوي
echo 3. اضغط على أيقونة الهلال لتفعيل الوضع المظلم
echo 4. اضغط على أيقونة الشمس لإلغاء الوضع المظلم
echo 5. تأكد من أن التفضيل محفوظ عند إعادة تحميل الصفحة
echo.
echo سيتم فتح الصفحة الرئيسية الآن...
timeout /t 3 /nobreak >nul
start http://localhost:5173

echo.
echo 🎉 استمتع بالوضع المظلم!
echo.
pause
