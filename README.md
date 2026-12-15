# Debloat Pro Max

Set up a Windows 11 PC, remove preinstalled apps you don’t use, and install your favorite programs in one place.

**[Download Debloat Pro Max for Windows 11 (.zip)](https://github.com/koptii/Debloat-Pro-Max/archive/refs/heads/master.zip)** · [How to start](#getting-started)

## Which option should I choose?

| I want to… | Choose |
| --- | --- |
| Install apps like VLC or 7-Zip and leave my Windows settings alone | **Install apps** |
| Pick which apps to remove or change what I see in Start and the taskbar | **Custom setup** |
| Apply a preset of Windows changes | **Default mode** |

**First time?** Start with **Install apps** if you only want software. Use **Custom setup** if you want to review each Windows change yourself.

## Getting started

The tool needs administrator access. Back up important files before making changes. The app installer is in preview, so try it on a test PC or virtual machine first.

1. Download the ZIP above. Right-click it, choose **Extract All**, then open the extracted folder.
2. Review the scripts. If you trust them, double-click **Run.bat** and approve the Windows administrator prompt.
3. Choose an option from the table above. Read the selections carefully before applying changes.

## How do I install a few apps?

Choose **Install apps**, then search for the programs you want. For example, pick **VLC** to play videos and **7-Zip** to open archives. Choose **Review selection** to see everything you picked, including apps hidden by your current search.

**Essentials** selects seven programs at once. You can uncheck any you don’t want.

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

## Common questions

### Can I use the same list on another PC?

Yes. Click **Save profile**, copy the saved file to the other PC, then choose **Load profile** and review the list. The file remembers your app choices. Windows settings and personal app preferences stay separate.

### What if an installation fails?

Update [Microsoft App Installer](https://learn.microsoft.com/windows/package-manager/winget/), which provides the Windows package manager (WinGet). Check the results and retry only the apps that failed. **Cancel remaining** lets the current installation finish and skips the rest. Browser extensions need your approval in the browser’s own store.

### Can I undo changes?

Backups can [restore supported Windows settings](https://github.com/Raphire/Win11Debloat/wiki/Reverting-Changes). You may need to reinstall removed apps or uninstall programs you added yourself. Some changes take effect after you sign out or restart.

<details>
<summary>Installation details and developer checks</summary>

The launcher runs `Win11Debloat.ps1`. WinGet processes one package at a time using exact IDs from the [app catalog](Config/InstallApps.json). Existing versions are kept. Check each program’s license terms, especially for commercial use.

Installations apply to the active session or computer, even if you selected a different user for app removal. Keep WinGet installed to use the app picker again.

[Installer checks](Tests/CheckInstallApps.ps1) validate profiles, package arguments and simulated WinGet results offline. The [Win11Debloat guide](https://github.com/Raphire/Win11Debloat/wiki) covers the original settings and command-line options.

</details>

## Credits and license

Debloat Pro Max adds the app installer to [Win11Debloat by Raphire and contributors](https://github.com/Raphire/Win11Debloat). See the [MIT license](LICENSE).
