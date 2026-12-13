報帳管理 Android 本機版（含完整備份／還原）
============================================

本版本不使用 Firebase、Google 登入或雲端同步。
資料僅存放於安裝 APP 的手機本機空間。

一、Windows 電腦先安裝
1. Node.js LTS：https://nodejs.org/
2. Android Studio：https://developer.android.com/studio
3. 在 Android Studio > SDK Manager 安裝 Android SDK Platform、Build-Tools 與 Platform-Tools。
4. 首次啟動 Android Studio，完成 Android SDK 與授權設定。

二、建立 Android 專案
1. 解壓縮整個 ZIP 到電腦資料夾（不要只抽出 www）。
2. 雙擊「Windows_建立Android專案.bat」。
3. 等候 npm 安裝套件、Capacitor 建立 Android 專案並開啟 Android Studio。
4. Android Studio 首次開啟會下載 Gradle 與 Android 依賴，請等待完成。

三、編譯 APK
Android Studio 選單：
Build > Build Bundle(s) / APK(s) > Build APK(s)

完成後通常可在：
android/app/build/outputs/apk/debug/app-debug.apk
找到測試版 APK。

四、更新網頁功能後
再次執行：
  npx cap sync android
再回 Android Studio 重新 Build APK。

五、資料安全
- 所有資料只存手機本機，不會同步到其他手機。
- 解除安裝或清除 APP 資料可能造成資料遺失。
- 請使用 APP 內「完整備份」下載 JSON，並另外保存到電腦或雲端硬碟。
- 還原會取代手機目前資料，請先備份現有帳本。

注意：此交付是 Android Studio 專案原始碼，非已編譯／簽署 APK。
