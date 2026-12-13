<p align="center">
  <img src="images/banner.png" width="100%" alt="Pathbeam: search files, folders and apps">
</p>

<p align="center">
  <a href="../../releases/latest"><img src="https://img.shields.io/github/v/release/MokaPotGames/Pathbeam?label=release&color=0a7bbf" alt="Latest release"></a>
  <a href="../../releases"><img src="https://img.shields.io/github/v/release/MokaPotGames/Pathbeam?include_prereleases&label=beta&color=e08a1e" alt="Latest beta"></a>
</p>

**Pathbeam is a free search bar for Windows 10 and 11.** It finds any file, folder or app on your PC as you type, and understands searches in plain language with a small AI model that runs on your PC. Nothing leaves your computer: no account, no telemetry, no internet needed.

This repository hosts Pathbeam's releases, and takes bug reports and feature requests. Pathbeam is closed-source software: this repository **does not** contain its source code.

## What it does

- **Instant search** across every drive, from the first run: files, folders, apps and browser bookmarks.
- **Plain-language search:** "PDFs I changed last week" or "satellite images over 100 MB" become real filters, offline, in nine languages.
- **Filters, tags and saved searches:** `size:>1gb`, `ext:pdf`, `modified:week`, `tag:travel`. Save a search with Ctrl+S and it runs afresh each time.
- **Search inside files**, once you turn it on: documents, PDFs and Office files, and with Windows' text recognition, screenshots and scans.
- **Works where you are:** type in a File Explorer folder to search it, Open and Save dialogs follow your Explorer folder, and a middle-click in a folder opens a menu of favorites, recent folders and commands.
- **Commands and windows:** type `>` for commands, such as a new folder or PowerShell in the folder you're in, and `<` to switch to an open window.
- **AI assistants:** Pathbeam's MCP server lets Claude, ChatGPT, Cursor, VS Code and other assistants search your PC in one call. Off until you turn it on.
- **Themes:** Light, Dark or follow Windows. With Pathbeam Pro, custom themes: your own colours, font, and a picture or looping video behind the search window.
- **Pathbeam Pro**, a one-time purchase, adds custom themes, integration with Directory Opus, Total Commander, XYplorer, Files, WinSCP, Unity, Godot and Unreal Engine, and commercial use.

More at [pathbeam.app](https://pathbeam.app).

## Download

Get `Pathbeam.exe` from the [latest release](../../releases/latest). Open it and it installs itself, for you alone and without administrator rights.

**Try the beta:** test versions of what's coming next are on the [releases page](../../releases), marked *Pre-release*. They install the same way, and any later release installs over them.

Each release lists the SHA-256 of `Pathbeam.exe`. To check a download, compare it with `Get-FileHash .\Pathbeam.exe`.

<!-- Remove once Pathbeam.exe is code-signed. -->
Pathbeam isn't code-signed yet, so Windows may say it protected your PC from an unrecognised app. Choose **More info**, then **Run anyway**.

Windows 10 (version 1809 or later) or Windows 11, 64-bit.

### From the command line

Each of these installs the same `Pathbeam.exe` from these releases, checked against its SHA-256. Any of them can update a Pathbeam installed another way.

| | |
|---|---|
| PowerShell | `irm https://pathbeam.app/install.ps1 \| iex` |
| winget | `winget install Pathbeam.Pathbeam` |
| Scoop | `scoop bucket add pathbeam https://github.com/MokaPotGames/Pathbeam`<br>`scoop install pathbeam` |
| Chocolatey | `choco install pathbeam` |

## Questions

**Is Pathbeam free?**
Yes, for personal, non-commercial use. Commercial use, including use within a business or for paid work, needs a [Pathbeam Pro](https://pathbeam.app/pro/) licence for each user.

**Does it send anything over the internet?**
Only when you ask it to update. Pathbeam never goes online on its own: it connects only when you click **Check for updates** or **Update**, to look for or fetch a newer version, the same way you installed Pathbeam. Your files, index and settings never leave your PC: they stay in `%LOCALAPPDATA%\Pathbeam`, and the AI model runs offline.

**Does it need administrator rights?**
No. It installs just for you, with no service and no shell extension.

**Can the Windows key open it?**
Yes. Turn on **Open search with the Windows key** in Settings → General. Shortcuts such as Win+E still work.

**How do I uninstall it?**
Like any app: Windows Settings → Apps → Installed apps → Pathbeam → Uninstall.

## Issues and help

The [help pages](docs/README.md) explain everything Pathbeam does, from your first search to themes and Pathbeam Pro.

Found a bug, have an idea, or spotted a bad translation? [Open an issue](../../issues/new/choose); [how to report one](.github/CONTRIBUTING.md) explains the forms and labels. Please search the existing issues first, and don't post anything private. For private questions, licences and payments, email [support@pathbeam.app](mailto:support@pathbeam.app). For security problems, see [SECURITY.md](SECURITY.md).

## Themes

Browse and download community themes, or share your own, at [MokaPotGames/pathbeam-themes](https://github.com/MokaPotGames/pathbeam-themes). Custom themes need [Pathbeam Pro](https://pathbeam.app/pro/).

## License

Pathbeam is proprietary software, free to download and use under its [terms](https://pathbeam.app/legal/terms/). See also the [privacy policy](https://pathbeam.app/legal/privacy/).

Pathbeam © 2026 Moka Pot Games
