# 用手機透過 GitHub Actions 建置 APK

## 你需要
- 一個 GitHub 帳號
- Android 手機與網路
- 這份專案 ZIP

## 建置步驟
1. 在瀏覽器開啟 https://github.com/new ，登入 GitHub，建立一個新的 **Public** repository（例如 `hoshiyomi-android`）。不要勾選 Add a README。
2. 下載本 ZIP 到手機，使用「我的檔案」解壓縮。
3. 在 GitHub repository 頁面選 **Add file → Upload files**。從解壓後的 `HoshiyomiAndroid` 資料夾選取所有檔案與資料夾內容上傳。務必保留 `.github/workflows/android.yml` 路徑。若手機瀏覽器無法一次選取整個資料夾，請使用 GitHub 網頁版桌面模式，或改用 Termux 的 git push 流程。
4. 按 **Commit changes**。
5. 打開 repository 的 **Actions** 頁籤，選 **Build Android APK**，按 **Run workflow** → 再按綠色 **Run workflow**。
6. 等待工作流程完成（綠色勾勾）。打開該次執行頁面，在 **Artifacts** 區域下載 `Hoshiyomi-debug-apk`。
7. 用「我的檔案」解壓 Artifact ZIP，取得 `app-debug.apk`，點擊安裝。

## 安全與限制
- 建議建立專門的 Public repository，因 GitHub Actions 的免費額度與可用性會依帳戶方案及設定而異。Public 專案會公開原始碼；此專案不應包含會員密碼、Cookie、Token 或個資。
- 這是 debug 測試 APK，不是 Play Store release 簽署版。
- 首次安裝可能需要允許瀏覽器或「我的檔案」安裝未知應用程式。只安裝自己建立且來源可信的 APK。
- Digital Stamp 能否成功仍需在官方允許的活動地點、有效會員登入及活動期間實機測試。APP 不會繞過官方位置或會員驗證。
