# Download Manager Ultra

A fast, modern multi-threaded download accelerator and video/audio downloader for Windows.

---

## Download & Quick Start

### Option 1: Windows Installer (Recommended)

1. Download **`Download Manager Setup.exe`** from this repository.
2. Run **`Download Manager Setup.exe`** to install the application (default folder: `C:\Program Files\Download Manager`).
3. At the end of setup, you will be prompted to download and install **Video/Audio Support** (runs `Install_Video_Audio_Support.bat` to install `yt-dlp.exe` and `ffmpeg.exe` / `ffprobe.exe` into `.\bin\`).
4. Setup automatically adds **Download Manager** to Windows Startup so it starts with Windows (and minimizes to the system tray when closed).

---

### Option 2: Portable Version (No Installation Required)

If you prefer a portable setup without installing:

1. Download **`Download Manager.exe`** (and **`Install_Video_Audio_Support.bat`** if you plan to download Video/Audio) from this repository.
2. Place both files in any folder of your choice (e.g., `C:\Tools\DownloadManager\`).
3. **Recommended for Video/Audio:** Before downloading video or audio for the first time, double-click **`Install_Video_Audio_Support.bat`**. This one-time setup automatically downloads and installs the required files into `.\bin\`:
   - `.\bin\yt-dlp.exe`
   - `.\bin\ffmpeg-download.zip`
   - `.\bin\ffmpeg-extract-tmp` (`ffmpeg.exe` & `ffprobe.exe`)
4. Double-click **`Download Manager.exe`** to launch. Settings and download history are saved automatically, and closing the window minimizes the app to the Windows system tray.

> **Note:** If you skip running `Install_Video_Audio_Support.bat`, `Download Manager.exe` will notify you and automatically download **`yt-dlp.exe`** and **`ffmpeg.exe` / `ffprobe.exe`** into `.\bin\` on your first video or audio download so HD/4K streams (720p, 1080p, 1440p, 4K) and MP3 audio work out of the box.

---

## Key Features

- **Multi-Threaded Acceleration (1–32 Threads):** Splits downloads into parallel HTTP range connections with dynamic work-stealing and on-the-fly thread count adjustment without losing progress.
- **Real-Time Speed & History Graph:** Click any active download's speed readout to view a live chart with current, average, and peak speeds.
- **Dynamic Speed Limiter:** Set per-download or global bandwidth limits in real time.
- **Pause, Resume & Auto-Retry:** Reliable pause/resume support, automatic recovery from network drops, and **Redownload** if a completed file was removed from disk.
- **Multi-Selection & Bulk Actions:** Select multiple downloads to **Resume Selected**, **Pause Selected**, or **Delete Selected** (with an optional *"Delete also the file on disk"* confirmation).
- **Video & Audio Downloader:** Supports 4K, 1440p, 1080p, 720p, 360p, and MP3/M4A audio extraction, automatically tagging filenames with the selected resolution (e.g., `__1080p`).
- **Clipboard Integration:** Auto-detects copied URLs and auto-pastes into **Add New Download**.
- **Themes & Languages:** **Dark** and **Light** themes, plus **English**, **Français**, and **العربية** (with full RTL support).

---

## Browser Integration (Optional)

Download Manager listens locally on `http://127.0.0.1:41718` for the companion **Download Manager Integration Module** extension (Chrome, Edge, and Firefox), which provides:
- Automatic browser download interception (with **Pause on this page** / **Pause on all pages** toggles)
- One-click floating **Download Video** button on web video players
- Right-click context menu integration

  The extension for Chrome and Edge: https://chromewebstore.google.com/detail/hicnjeckgonmdlmchddehlfjfkcidnie?utm_source=item-share-cb

  The Extension for Firefox: https://addons.mozilla.org/en-US/firefox/addon/download-manager-integration/

---

## Credits

Developed by **Mr. Ahmed RASNAAMA**.
