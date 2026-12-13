免安裝 Android Studio：透過 GitHub Actions 編譯 APK
==================================================

先說明：這個方式可讓 GitHub 的雲端建置機器編譯 APK，你的電腦不必安裝 Android Studio。
但仍需使用 GitHub 帳號上傳專案並啟動一次建置；本包不是已編譯 APK。

步驟：
1. 登入 https://github.com/ 並建立新 Repository，名稱例如 expense-report-app。
2. 將本 ZIP 解壓縮。
3. 把解壓縮後所有檔案與 .github 資料夾一起上傳到 Repository 根目錄。
   注意：.github 是隱藏資料夾，務必確認它有上傳，路徑需為 .github/workflows/build-apk.yml。
4. 上傳完成後，進入 Repository 的 Actions 分頁。
5. 左側選擇「Build Android APK」。
6. 按「Run workflow」，再按綠色的「Run workflow」確認。
7. 等待工作流程完成（綠色勾勾）。
8. 點開完成的工作流程，在 Artifacts 區下載 expense-report-debug-apk。
9. 解壓縮後取得 app-debug.apk，傳到 Android 手機安裝。

注意：
- GitHub 帳號需允許 Actions 執行。
- 第一次建置會下載 Android Gradle 依賴，需等待數分鐘。
- 這是 debug APK，適合個人測試與側載安裝，不是 Google Play 正式發布簽署版。
- APK 尚未經真機測試；安裝後請先新增測試紀錄、備份、還原、列印確認。
- APP 資料僅存在本機；解除安裝或清除 APP 資料可能造成資料遺失，請定期備份 JSON。
