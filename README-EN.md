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

## 👨‍💻 Author

Developed and maintained by **Emerson Teles** (**Emertels**).  
GitHub: [@Emertels](https://github.com/Emertels)
