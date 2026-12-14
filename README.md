# Debloat Pro max

A Windows setup assistant based on [Raphire’s Win11Debloat](https://github.com/Raphire/Win11Debloat). This fork adds an optional application installer to the original removal, customization and recovery tools. The upstream MIT license and credits are preserved.

## Start here

1. Download this fork with **Code → Download ZIP** and extract the entire folder.
2. Review the scripts and run **Run.bat** on Windows 11. The original launcher requests administrator access. The entry point remains `Win11Debloat.ps1` for compatibility.
3. Choose **Install apps** on the home screen. This opens a separate selection and review window. Default Mode applies system tweaks and is unnecessary for installing apps.

Use current Microsoft App Installer (WinGet). **Essentials** selects Everything, WizTree, SumatraPDF, ShareX, VLC, 7-Zip and Bulk Crap Uninstaller. Other choices include PDFgear, OBS Studio, mpv, NanaZip and Revo Uninstaller. Search retains hidden selections. Application profiles are JSON arrays of catalog IDs and are separate from tweak profiles.

Review agreements before confirming. WinGet installs exact IDs from its community source without upgrading installed versions. Cancel skips remaining packages after the current installer finishes. Check each result and uncheck successful entries before retrying. Installs affect the active session or computer, including when a different removal target is selected. WinGet must remain installed.

Browser extensions open in Mozilla Add-ons or Chrome Web Store for manual approval. Choose default apps in Windows Settings. This preview leaves Windows Search and app preferences alone. Tweak backups do not undo third-party installs. Check commercial licenses, especially for WizTree. Test in a disposable Windows VM first.

## Upstream features

The following documentation and screenshot describe the original Win11Debloat functionality. Upstream links and donations credit Raphire.

![Upstream interface](Assets/Images/menu.png)

## Features

Below is an overview of the key features and functionality offered by Win11Debloat. You can visit the [the wiki](https://github.com/Raphire/Win11Debloat/wiki) for more details.

> [!Tip]
> All of the changes made by Win11Debloat can easily be reverted and almost all of the apps can be reinstalled through the Microsoft Store. You can visit [the wiki](https://github.com/Raphire/Win11Debloat/wiki/Reverting-Changes) for more information on reverting changes.

#### App Removal

- Remove a wide variety of preinstalled apps. Click [here](https://github.com/Raphire/Win11Debloat/wiki/App-Removal) for more info.

#### Privacy & Suggested Content

- Disable telemetry, diagnostic data, activity history, app-launch tracking & targeted ads.
- Disable tips, tricks, suggestions & ads across Windows, the lock screen and Microsoft Edge.
- Disable Windows location services, app location access and Find My Device location tracking.
- Hide Microsoft 365 ads on the Settings 'Home' page, or hide the 'Home' page entirely.

#### AI Features

- Disable & remove Microsoft Copilot and Windows Recall.
- Prevent AI service (WSAIFabricSvc) from starting automatically.
- Disable AI Features in Edge, Chrome, Paint and Notepad.

#### System

- Restore the old Windows 10 style context menu.
- Turn off Enhance Pointer Precision (mouse acceleration).
- Disable the Sticky Keys keyboard shortcut.
- Disable Storage Sense automatic disk cleanup.
- Disable the delay before startup apps run after signing in.
- Disable fast start-up to ensure a full shutdown.
- Disable the lock screen and go straight to the sign-in screen.
- Disable BitLocker automatic device encryption.
- Disable network connectivity during Modern Standby to reduce battery drain.

#### Windows Update

- Prevent Windows from getting updates as soon as they're available.
- Prevent automatic restarts after updates while signed in.
- Disable driver updates through Windows Update.
- Disable sharing of downloaded updates with other PCs, also known as Delivery Optimization.
- Prevent automatic installation of device companion apps and PC manufacturer software, like LG Monitor App, Alienware Command Center, Armoury Crate, Lenovo Vantage and more.

#### Appearance

- Enable dark mode for system and apps.
- Disable transparency, animations and visual effects.
- Hide the 'Learn about this picture' shortcut for desktop spotlight, or disable the Windows spotlight background option entirely.

#### Start Menu & Search

- Customize the start menu by removing pinned apps, hiding recommendations, and customizing the 'All Apps' section.
- Disable the Phone Link mobile devices integration in the start menu.
- Disable Bing web search & Copilot integration and Microsoft Store app suggestions in Windows search.
- Optimize Windows search memory usage by disabling WebView2-based rendering.

#### Taskbar

- Change taskbar alignment.
- Customize or hide taskbar buttons like the search bar, taskview and more.
- Disable widgets on the taskbar & lock screen.
- Enable the 'End Task' option in the taskbar right click menu to quickly force-close apps.
- Enable the 'Last Active Click' behavior in the taskbar app area. This allows you to repeatedly click on an application's icon in the taskbar to switch focus between the open windows of that application.
- Customize how app buttons are shown on the taskbar.

#### File Explorer

- Change the default location that File Explorer opens to.
- Show file extensions for known file types.
- Show hidden files, folders and drives.
- Hide the Home, Gallery or OneDrive section from the File Explorer navigation pane.
- Hide duplicate removable drive entries from the File Explorer navigation pane, so only the entry under 'This PC' remains.
- Add all common folders (Desktop, Downloads, etc.) back to 'This PC' in File Explorer.
- Change drive letter position or visibility in File Explorer.

#### Multi-tasking

- Disable window snapping.
- Disable Snap Assist and Snap Layout suggestions when dragging or snapping windows.
- Change whether tabs are shown when snapping windows or pressing Alt+Tab.

#### Optional Windows Features

- Enable Windows Sandbox, a lightweight desktop environment for safely running applications in isolation.
- Enable Windows Subsystem for Linux which allows you to run a Linux environment directly on Windows.

#### Other

- Disable Xbox Game Bar integration & game/screen recording. This also disables `ms-gamingoverlay`/`ms-gamebar` popups if you uninstall the Xbox Game Bar.
- Disable bloat in Brave browser (AI, Crypto, News, etc.)

#### Advanced Features

- Ability to [apply changes to a different user](https://github.com/Raphire/Win11Debloat/wiki/Advanced-Features#running-as-another-user), instead of the currently logged in user.
- [Sysprep mode](https://github.com/Raphire/Win11Debloat/wiki/Advanced-Features#sysprep-mode) to apply changes to the Windows Default user profile. Which ensures, all new users will have the changes automatically applied to them.

## Contributing

We welcome contributions of all kinds! Please see our [Contributing Guidelines](https://github.com/Raphire/Win11Debloat/blob/master/.github/CONTRIBUTING.md) for detailed instructions on how to get started and best practices for contributing.

## License

Win11Debloat is licensed under the MIT license. See the LICENSE file for more information.
