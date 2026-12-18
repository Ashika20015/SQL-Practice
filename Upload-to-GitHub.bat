
@echo off
title SQL Practice - GitHub Upload

cd /d "%~dp0"

echo.
echo ==================================
echo      SQL PRACTICE GITHUB UPLOAD
echo ==================================
echo.

git add .

git diff --cached --quiet
if not errorlevel 1 goto push

git commit -m "Update SQL practice"
if errorlevel 1 goto error

:push
git push
if errorlevel 1 goto error

echo.
echo ==================================
echo       UPLOAD SUCCESSFUL!
echo ==================================
pause
exit /b

:error
echo.
echo Upload failed. Please check the error above.
pause
