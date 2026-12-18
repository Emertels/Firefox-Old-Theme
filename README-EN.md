# 🦊 Firefox Old Theme (Proton Anti-Nova Manager) 🇺🇸

<div align="center">

**🌐 Languages / Idiomas:**  
[![Documentação PT-BR](https://img.shields.io/badge/Documenta%C3%A7%C3%A3o-Portugu%C3%AAs%20(Brasil)-green?style=for-the-badge)](README.md)
[![Documentation EN](https://img.shields.io/badge/Documentation-English-0070F3?style=for-the-badge)](README-EN.md)

![Version](https://img.shields.io/badge/Version-v1.0.0-blue?style=for-the-badge)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)
![Platform](https://img.shields.io/badge/Platform-Windows%2010%20%7C%2011-0078D4?style=for-the-badge)
![Languages](https://img.shields.io/badge/Languages-PT%20%7C%20EN-2ea44f?style=for-the-badge)

</div>

---

Interactive PowerShell manager to install, update, or remove the classic [**firefox-proton-anti-nova-theme**](https://github.com/JibsouX/firefox-proton-anti-nova-theme) (by **JibsouX**) on Mozilla Firefox for Windows — reverting the **Nova** redesign introduced in **Firefox 157**.

<div align="center">
  <img src="Screenshot_20261218201639.png" alt="Firefox Old Theme Preview" width="90%" />
</div>

---

## 🎯 Why This Project?

Starting with **Firefox 157** (September 2026), Mozilla rolled out the **Nova** UI redesign with heavily rounded pill-shaped elements, pastel accents, and updated iconography. `firefox-proton-anti-nova-theme` restores the classic **Proton** look using `userChrome.css` and `userContent.css`.

This script automates the entire workflow on Windows with no manual file editing or `about:config` tweaking required.

---

## 🚀 Key Features

- **🌐 Automatic Language Detection (PT / EN):** Detects Windows display language (`CurrentUICulture`). Uses **Portuguese** for `pt*` cultures and **English** for everything else.
- **🔎 Full Profile Discovery:** Detects both standard (EXE/MSI) and **Microsoft Store (MSIX)** Firefox profiles via `profiles.ini` and the `Profiles` directory.
- **📊 Live Profile Status:** Displays `[Theme Installed]` or `[Default]` for each detected profile.
- **🛑 Safe Firefox Shutdown:** Gracefully closes Firefox (waits up to 5s before terminating remaining background processes) and offers to reopen it when done.
- **🗂️ Organized Backups:** Stores backups inside `_proton_theme_backups` in each profile and provides a cleanup option for old/legacy backups.
- **⚡ `startupCache` Clearing:** Automatically clears Firefox's startup cache so changes apply immediately.
- **↩️ Clean Full Restore:** Removes the `chrome` folder, strips only the theme's managed keys from `user.js` (keeping other custom settings intact), and resets `prefs.js`.

---

## 📦 Usage

1. Download `Firefox-Old-Theme-Manager.ps1` (or clone this repository).
2. Right-click the script and choose **"Run with PowerShell"** — or run from a terminal:

```powershell
powershell -ExecutionPolicy Bypass -File .\Firefox-Old-Theme-Manager.ps1
```

3. Select an option from the menu:
   - `[1]` Install or update the classic theme (Proton Anti-Nova)
   - `[2]` Fully restore Firefox's original default look
   - `[3]` Clean up old backups created by this script
   - `[0]` Exit

### 💡 Force Language Override (Optional)

You can force English or Portuguese via parameter or environment variable:

```powershell
# By parameter
.\Firefox-Old-Theme-Manager.ps1 -Lang en
.\Firefox-Old-Theme-Manager.ps1 -Lang pt

# By environment variable
$env:FIREFOX_OLD_THEME_LANG = "en"
.\Firefox-Old-Theme-Manager.ps1
```

---

## 🙏 Credits

- Original theme: [**JibsouX/firefox-proton-anti-nova-theme**](https://github.com/JibsouX/firefox-proton-anti-nova-theme)
- PowerShell manager & automation: **Emerson Teles (Emertels)**

---

## 👨‍💻 About the Author

Developed and maintained by **Emerson Teles** (known in the community as **Emertels**).

Technology, computing, gaming, and system maintenance enthusiast dedicated to software localization into Brazilian Portuguese (PT-BR). Developer focused on practical utilities, productivity tools, intelligent PowerShell automation, and complete technical localization solutions that make modern software accessible to Brazilian users.

### 🛠️ Projects & Contributions

- [AI-Chat-Vault](https://github.com/Emertels/AI-Chat-Vault) — Portable backup and recovery tool for local chat histories across 20+ AI assistants.
- [Antigravity — PT-BR Translation](https://github.com/Emertels/Antigravity-Traducao-PTBR) — Complete Brazilian Portuguese localization package for Google Antigravity Desktop.
- [Codex Router — PT-BR Translation](https://github.com/Emertels/CodexRouter-Traducao-PTBR) — Portable translation and localization package for Codex Router Control Center in PT-BR.
- [Cursor AI — PT-BR Translation](https://github.com/Emertels/Cursor-Traducao-PTBR) — Deep Brazilian Portuguese localization and update suite for Cursor AI.
- [GPU Tweak III — PT-BR Translation](https://github.com/Emertels/GPU-Tweak-III-Traducao-PTBR) — Full PT-BR translation and automated installer for ASUS GPU Tweak III.
- [Microsoft Photos Fix](https://github.com/Emertels/Microsoft-Photos-Fix) — Advanced PowerShell & C# solution fixing fast route startup and photo viewing on Windows.
- [PSBBN-Translator](https://github.com/Emertels/PSBBN-Translator) — Enterprise translation and localization suite for the PS2 PSBBN Definitive Project in 40 languages.
- [Silent Hill: Homecoming — PT-BR Translation](https://github.com/Emertels/Silent-Hill-Homecoming-Traducao-PTBR) — Complete Brazilian Portuguese translation and revision for PC.
- [Suite-Emuladores](https://github.com/Emertels/Suite-Emuladores) — Intelligent PowerShell suite for automated downloads and updates of 56 game emulators & frontends on Windows.
- [ZCode — PT-BR Translation](https://github.com/Emertels/ZCode-Traducao-PTBR) — Full Brazilian Portuguese visual translation and localization for ZCode Desktop.

### 🌐 Connect with Me & Official Communities

<div align="left">

[![GitHub](https://img.shields.io/badge/GitHub-Emertels-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/emertels)
[![Website](https://img.shields.io/badge/Website-Emerson_Teles-0070F3?style=for-the-badge&logo=googlechrome&logoColor=white)](https://emertels.github.io)
[![Discord](https://img.shields.io/badge/Discord-Emertels%20Server-5865F2?style=for-the-badge&logo=discord&logoColor=white)](https://emertels.github.io/discord)
[![X / Twitter](https://img.shields.io/badge/X_Twitter-@emertels-000000?style=for-the-badge&logo=x&logoColor=white)](https://x.com/emertels)
[![YouTube](https://img.shields.io/badge/YouTube-Emerson_Teles-FF0000?style=for-the-badge&logo=youtube&logoColor=white)](https://www.youtube.com/@emersonteles2379)
[![Telegram](https://img.shields.io/badge/Telegram-Aplicativos%20Mods-2CA5E0?style=for-the-badge&logo=telegram&logoColor=white)](https://t.me/apksmodsandroid)
[![Ko-fi](https://img.shields.io/badge/Ko--fi-Support%20Project-FF5E5B?style=for-the-badge&logo=kofi&logoColor=white)](https://ko-fi.com/emertels)

</div>
