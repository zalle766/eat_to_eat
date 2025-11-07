@echo off
echo ========================================
echo تشغيل نظام Eat to Eat مع Laravel و MySQL
echo ========================================

echo تأكد من تشغيل MySQL أولاً!

echo تشغيل Laravel Backend...
start "Laravel Backend" cmd /k "cd backend && php artisan serve --host=0.0.0.0 --port=8000"

timeout /t 3 /nobreak >nul

echo تشغيل React Frontend...
start "React Frontend" cmd /k "cd frontend && npm run dev"

echo ========================================
echo تم تشغيل النظام بنجاح!
echo ========================================
echo Laravel Backend: http://localhost:8000
echo React Frontend: http://localhost:3000
echo ========================================

pause
