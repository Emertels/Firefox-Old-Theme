# AGENTS-EN.md — Firefox Old Theme

> **Context for AI Agents**:  
> This repository contains a PowerShell 5.1 manager to install, update, and remove the classic `JibsouX/firefox-proton-anti-nova-theme` on Mozilla Firefox (Windows), reverting the Nova redesign introduced in Firefox 157.

## Repository Structure

- `Firefox-Old-Theme-Manager.ps1` — Main script (PowerShell 5.1+, bilingual PT/EN).
- `Screenshot_20261218201639.png` — Preview screenshot shown in the README.
- `README.md` / `README-EN.md` — Portuguese and English documentation.
- `AGENTS.md` / `AGENTS-EN.md` — Guidelines for AI agents.
- `CHANGELOG.md` — Version history.
- `LICENSE` — MIT License.

## Maintenance Guidelines

1. **PowerShell 5.1 Compatibility:** Keep syntax compatible with Windows PowerShell 5.1 (avoid PowerShell 7-only operators such as `??` or ternary `? :`).
2. **Two Languages Only (PT and EN):** All user-facing strings must live in the `$Strings` hashtable with `pt` and `en` keys. Auto-detection checks `[System.Globalization.CultureInfo]::CurrentUICulture.Name`: `pt*` selects Portuguese; everything else selects English.
3. **UTF-8 without BOM:** Always use `$Utf8NoBom` when writing `user.js` and `prefs.js`.
4. **Preserve User Settings:** When installing or restoring, only remove keys listed in `$ManagedPrefs`.
5. **Validation:** Always validate syntax with `[System.Management.Automation.Language.Parser]::ParseFile(...)` after editing the script.
