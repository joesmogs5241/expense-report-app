@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==========================================
echo 報帳管理 - Android 本機版建置
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo 找不到 Node.js。請先安裝 Node.js LTS。
  pause
  exit /b 1
)

where npm >nul 2>nul
if errorlevel 1 (
  echo 找不到 npm，請重新安裝 Node.js LTS。
  pause
  exit /b 1
)

echo [1/3] 安裝專案套件...
call npm install
if errorlevel 1 goto fail

if not exist "android" (
  echo [2/3] 建立 Android 專案...
  call npx cap add android
  if errorlevel 1 goto fail
) else (
  echo [2/3] Android 專案已存在，略過建立。
)

echo [3/3] 同步網頁與 Android 專案...
call npx cap sync android
if errorlevel 1 goto fail

echo.
echo 建置準備完成，正在開啟 Android Studio...
call npx cap open android
if errorlevel 1 (
  echo.
  echo 無法自動開啟 Android Studio。請確認已安裝 Android Studio，
  echo 並手動開啟本資料夾內的 android 資料夾。
  pause
  exit /b 1
)
exit /b 0

:fail
echo.
echo 建置過程發生錯誤，請確認網路、Node.js 與 Android Studio 安裝狀態。
pause
exit /b 1
