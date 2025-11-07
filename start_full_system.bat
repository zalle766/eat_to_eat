@echo off
echo ========================================
echo    تشغيل النظام الكامل - Eat to Eat
echo ========================================
echo.

echo Step 1: Starting Backend Server...
cd backend
start "Backend Server" cmd /k "php artisan serve --host=127.0.0.1 --port=8000"

echo.
echo Step 2: Waiting for backend to start...
timeout /t 3 /nobreak > nul

echo.
echo Step 3: Starting Frontend Server...
cd ..\frontend
start "Frontend Server" cmd /k "npm run dev"

echo.
echo Step 4: Waiting for frontend to start...
timeout /t 5 /nobreak > nul

echo.
echo ========================================
echo    النظام يعمل الآن!
echo ========================================
echo.
echo ✓ Backend: http://localhost:8000
echo ✓ Frontend: http://localhost:3000
echo.
echo To test:
echo 1. Go to http://localhost:3000
echo 2. Should see the home page with restaurants
echo 3. Check both server windows for any errors
echo.
echo Features:
echo - Full system running
echo - Backend API available
echo - Frontend React app running
echo - Restaurants should load properly
echo.
echo Press any key to open the application...
pause > nul

start http://localhost:3000

echo.
echo Application opened in browser!
echo Check both server windows for any errors.
echo.
pause