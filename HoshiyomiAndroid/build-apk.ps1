$ErrorActionPreference = 'Stop'
$ProjectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$GradleVersion = '8.9'
$ToolsDir = Join-Path $env:LOCALAPPDATA 'HoshiyomiBuildTools'
$GradleHome = Join-Path $ToolsDir "gradle-$GradleVersion"
$GradleExe = Join-Path $GradleHome "gradle-$GradleVersion\bin\gradle.bat"
$ZipPath = Join-Path $ToolsDir "gradle-$GradleVersion-bin.zip"

Write-Host '=== Hoshiyomi Android APK builder ===' -ForegroundColor Cyan

# Find Android SDK installed by Android Studio.
$Sdk = $env:ANDROID_HOME
if (-not $Sdk) { $Sdk = $env:ANDROID_SDK_ROOT }
if (-not $Sdk) { $Sdk = Join-Path $env:LOCALAPPDATA 'Android\Sdk' }
if (-not (Test-Path (Join-Path $Sdk 'platforms\android-35'))) {
    throw "找不到 Android SDK Platform 35：$Sdk`n請先安裝 Android Studio，並在 SDK Manager 安裝 Android SDK Platform 35 與 Build-Tools。"
}
$env:ANDROID_HOME = $Sdk
$env:ANDROID_SDK_ROOT = $Sdk

# Use Android Studio's bundled JDK when JAVA_HOME is not configured.
if (-not $env:JAVA_HOME) {
    $StudioJbr = Join-Path $env:ProgramFiles 'Android\Android Studio\jbr'
    if (Test-Path $StudioJbr) { $env:JAVA_HOME = $StudioJbr }
}
if (-not $env:JAVA_HOME -or -not (Test-Path (Join-Path $env:JAVA_HOME 'bin\java.exe'))) {
    throw '找不到 JDK。請安裝 Android Studio（內含 JDK），或設定 JAVA_HOME。'
}

New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
if (-not (Test-Path $GradleExe)) {
    Write-Host "正在下載 Gradle $GradleVersion（首次執行需要網路）..." -ForegroundColor Yellow
    $Url = "https://services.gradle.org/distributions/gradle-$GradleVersion-bin.zip"
    Invoke-WebRequest -Uri $Url -OutFile $ZipPath
    Expand-Archive -Path $ZipPath -DestinationPath $ToolsDir -Force
}

Push-Location $ProjectRoot
try {
    & $GradleExe --no-daemon assembleDebug
    if ($LASTEXITCODE -ne 0) { throw "Gradle 建置失敗，結束碼：$LASTEXITCODE" }
} finally {
    Pop-Location
}

$Apk = Join-Path $ProjectRoot 'app\build\outputs\apk\debug\app-debug.apk'
if (-not (Test-Path $Apk)) { throw '建置命令結束，但找不到 APK 輸出檔。' }
$Out = Join-Path $ProjectRoot 'Hoshiyomi-debug.apk'
Copy-Item $Apk $Out -Force
Write-Host "`nAPK 建置成功：$Out" -ForegroundColor Green
Write-Host '請將 Hoshiyomi-debug.apk 傳送到 Galaxy S24 Ultra 安裝。'
