@echo off
echo ========================================
echo    Eat to Eat - Backend Setup Script
echo ========================================
echo.

echo [1/4] Installing Node.js dependencies...
cd backend
call npm install
if %errorlevel% neq 0 (
    echo ERROR: Failed to install backend dependencies
    pause
    exit /b 1
)

echo.
echo [2/4] Creating uploads directory...
if not exist "uploads" mkdir uploads

echo.
echo [3/4] Creating .env file...
if not exist ".env" (
    copy "env.example" ".env"
    echo Created .env file from template
) else (
    echo .env file already exists
)

echo.
echo [4/4] Starting MySQL database setup...
echo Please run the following SQL script in MySQL:
echo.
echo 1. Open MySQL command line or phpMyAdmin
echo 2. Run the script: database\schema.sql
echo 3. Make sure MySQL is running on localhost:3306
echo 4. Default credentials: root with no password
echo.

echo ========================================
echo    Backend Setup Complete!
echo ========================================
echo.
echo Next steps:
echo 1. Make sure MySQL is running
echo 2. Run database\schema.sql in MySQL
echo 3. Start the backend server: npm run dev
echo 4. Start the frontend: cd ..\frontend && npm run dev
echo.
pause
