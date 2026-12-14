@echo off
setlocal enableextensions
pushd "%~dp0"

REM Disable QuickEdit Mode in this console window so accidental mouse clicks do not pause execution
powershell -NoProfile -ExecutionPolicy Bypass -Command "try { $t = Add-Type -MemberDefinition '[DllImport(\"kernel32.dll\")] public static extern IntPtr GetStdHandle(int n); [DllImport(\"kernel32.dll\")] public static extern bool GetConsoleMode(IntPtr h, out uint m); [DllImport(\"kernel32.dll\")] public static extern bool SetConsoleMode(IntPtr h, uint m);' -Name Con -Namespace Win32 -PassThru; $h = $t::GetStdHandle(-10); $m = 0; if ($t::GetConsoleMode($h, [ref]$m)) { $t::SetConsoleMode($h, ($m -band (-bnot 0x0040)) -bor 0x0080) | Out-Null } } catch {}" >nul 2>&1

echo ========================================================================
echo   Download Manager - Video / Audio Support Installer
echo ========================================================================
echo.
echo   This file needs to be installed before downloading Video/Audio
echo   from the internet (YouTube, TikTok, Vimeo, etc.).
echo.
echo   It will download and install into ".\bin\":
echo     - .\bin\yt-dlp.exe
echo     - .\bin\ffmpeg-download.zip
echo     - .\bin\ffmpeg-extract-tmp (ffmpeg.exe ^& ffprobe.exe)
echo.
echo ========================================================================
echo.

if not exist ".\bin" mkdir ".\bin"
if not exist ".\bin\ffmpeg-extract-tmp" mkdir ".\bin\ffmpeg-extract-tmp"

echo [1/3] Downloading .\bin\yt-dlp.exe ...
where curl.exe >nul 2>&1
if not errorlevel 1 (
    curl.exe -fL --progress-bar -o ".\bin\yt-dlp.exe" "https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe"
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe' -OutFile '.\bin\yt-dlp.exe' -UseBasicParsing"
)
if errorlevel 1 (
    echo [ERROR] Failed to download yt-dlp.exe. Please check your internet connection.
    popd
    pause
    exit /b 1
)
echo       Done: .\bin\yt-dlp.exe

echo.
echo [2/3] Downloading .\bin\ffmpeg-download.zip ...
where curl.exe >nul 2>&1
if not errorlevel 1 (
    curl.exe -fL --progress-bar -o ".\bin\ffmpeg-download.zip" "https://github.com/yt-dlp/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip"
) else (
    powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri 'https://github.com/yt-dlp/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip' -OutFile '.\bin\ffmpeg-download.zip' -UseBasicParsing"
)
if errorlevel 1 (
    echo [ERROR] Failed to download ffmpeg-download.zip. Please check your internet connection.
    popd
    pause
    exit /b 1
)
echo       Done: .\bin\ffmpeg-download.zip

echo.
echo [3/3] Extracting into .\bin\ffmpeg-extract-tmp and installing ffmpeg.exe ^& ffprobe.exe ...
tar -xf ".\bin\ffmpeg-download.zip" -C ".\bin\ffmpeg-extract-tmp"
if errorlevel 1 (
    echo [ERROR] Failed to extract ffmpeg-download.zip.
    popd
    pause
    exit /b 1
)

for /r ".\bin\ffmpeg-extract-tmp" %%F in (ffmpeg.exe ffprobe.exe) do (
    if exist "%%F" copy /Y "%%F" ".\bin\" >nul
)

echo.
echo ========================================================================
echo   Installation Complete!
echo   - .\bin\yt-dlp.exe
echo   - .\bin\ffmpeg-download.zip
echo   - .\bin\ffmpeg-extract-tmp
echo   - .\bin\ffmpeg.exe ^& .\bin\ffprobe.exe
echo   You can now download Video/Audio with Download Manager.exe!
echo ========================================================================
echo.
popd
pause
