# Debloat Pro Max Plus

Set up Windows 11 in one place. Remove unwanted preinstalled apps, customize Windows settings, install your favorite tools with WinGet, and save your app list for the next PC.

This fork adds **Install apps** to [Raphire’s Win11Debloat](https://github.com/Raphire/Win11Debloat). You can install software without applying a single Windows tweak. If you already use Win11Debloat, the familiar removal, customization and recovery tools are still here.

## Getting started

1. [Download the ZIP](https://github.com/koptii/Debloat-Pro-Max-Plus/archive/refs/heads/master.zip) and extract the entire folder.
2. Review the scripts, then run **Run.bat**. The launcher requests administrator access and uses the original `Win11Debloat.ps1` entry point.
3. Choose **Install apps** to install software, or **Custom setup** to review app removals and Windows settings. **Default mode** applies a preset of system changes.

Use a current version of [Microsoft App Installer](https://learn.microsoft.com/windows/package-manager/winget/) for WinGet. The installer is a preview. Test it in a disposable Windows VM before using it on your main PC.

## Install your apps

Start with **Essentials** to select seven tools, or pick individual apps. Hover over an app for details. Search filters the list and keeps your selections, including hidden ones. **Review selection** shows the full list before anything runs.

| Category | Essentials | Other choices |
| --- | --- | --- |
| File search | Everything | |
| Disk space | WizTree | |
| PDF documents | SumatraPDF | PDFgear |
| Screen capture | ShareX | OBS Studio |
| Media playback | VLC | mpv |
| Archives | 7-Zip | NanaZip |
| Software removal | Bulk Crap Uninstaller | Revo Uninstaller |
| Browser extensions | | uBlock Origin for Firefox, uBlock Origin Lite for Chrome |

**Save profile** exports your selection as a JSON list of application IDs. Use **Load profile** on another PC to review and reuse it. Profiles store app choices only. Windows tweaks and individual program preferences are separate.

### What happens when you confirm

- WinGet processes one desktop package at a time using exact IDs from the [catalog](Config/InstallApps.json). Existing versions are kept. Check package terms before accepting, especially for commercial use.
- **Cancel remaining** lets the current installer finish and skips the rest. Review the result for each package. To retry, go back and select only the failed items.
- Browser extensions require your approval in the official browser store. The results screen also links to Windows default app settings. Everything leaves Windows Search available.
- Installs apply to the active session or computer, even if you selected another user for app removal. Keep WinGet installed if you plan to use the picker again.

## Customize Windows

Use the original setup screens to review preinstalled apps, privacy settings, suggested content, Start menu recommendations, taskbar layout, File Explorer preferences and more. Read each option before applying it. Some changes take effect after signing out or restarting.

Back up important data first. The recovery tools can restore supported settings from backups. They do not undo third-party installations. Removed apps may require manual reinstallation.

## Documentation and credits

- [Upstream documentation](https://github.com/Raphire/Win11Debloat/wiki) covers the original tweaks, command-line options and deployment modes.
- [Reverting changes](https://github.com/Raphire/Win11Debloat/wiki/Reverting-Changes) explains recovery for the original Windows tweaks.
- [Installer checks](Tests/CheckInstallApps.ps1) validate profiles, package arguments and simulated WinGet results offline.

Debloat Pro Max Plus builds on [Win11Debloat by Raphire and contributors](https://github.com/Raphire/Win11Debloat). The original copyright notice and [MIT license](LICENSE) are preserved.
