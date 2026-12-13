@echo off
setlocal enableextensions
pushd "%~dp0"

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
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri 'https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp.exe' -OutFile '.\bin\yt-dlp.exe' -UseBasicParsing"
if errorlevel 1 (
    echo [ERROR] Failed to download yt-dlp.exe. Please check your internet connection.
    popd
    pause
    exit /b 1
)
echo       Done: .\bin\yt-dlp.exe

echo.
echo [2/3] Downloading .\bin\ffmpeg-download.zip ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; $ProgressPreference = 'SilentlyContinue'; Invoke-WebRequest -Uri 'https://github.com/yt-dlp/FFmpeg-Builds/releases/download/latest/ffmpeg-master-latest-win64-gpl.zip' -OutFile '.\bin\ffmpeg-download.zip' -UseBasicParsing"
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
