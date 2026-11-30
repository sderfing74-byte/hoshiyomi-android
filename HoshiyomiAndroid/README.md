# 星詠み Android APP（WebView + GPS）

此專案是 Android Studio 專案骨架，載入官方粉絲俱樂部網站，並在網站呼叫 HTML5 Geolocation 時請求 Android 定位權限。

## 手機雲端建置
請依照 [README-MOBILE-TW.md](README-MOBILE-TW.md)，使用 GitHub Actions 雲端編譯 debug APK。Workflow 位於 `.github/workflows/android.yml`。

## 本機建置
1. 使用 Android Studio 開啟此資料夾 `HoshiyomiAndroid`。
2. 安裝 Android SDK Platform 35。
3. 使用 Gradle 8.9 / JDK 17 同步並執行 `gradle assembleDebug`。
4. APK 輸出於 `app/build/outputs/apk/debug/app-debug.apk`。

## GPS 行為
- 不在啟動時索取定位；只有網站頁面實際呼叫定位時才詢問。
- 只接受 `hoshimachi-suisei-fc.jp` 及其子網域的 WebView 地理位置請求。
- 使用者可選擇精確或大約位置；Android 12+ 的系統選擇由使用者決定。
- 不要求背景定位，也不持續追蹤位置。

## 重要限制
這是網站容器 APP，不是官方原生重製。Digital Stamp 是否可成功集章仍取決於官方網站會員狀態、活動規則、定位精度/範圍、伺服器驗證，以及官方是否允許 WebView 環境。請用測試帳號及實際活動地點驗證。請勿將此非官方 APP 冒充官方發行版本。
