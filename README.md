<p align="center">
  <img src="images/banner.png" width="100%" alt="Pathbeam: search files, folders and apps">
</p>

## About this repository

This repository hosts the public releases of [Pathbeam](https://pathbeam.app), the search bar for Windows that finds any file, folder or app as you type.

Pathbeam is closed-source software. This repository **does not** contain its source code.

## Download

Get `Pathbeam.exe` from the [latest release](../../releases/latest). Open it and it installs itself, for you alone and without administrator rights.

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

## Themes

Browse and download community themes, or share your own, at [MokaPotGames/pathbeam-themes](https://github.com/MokaPotGames/pathbeam-themes). Custom themes need [Pathbeam Pro](https://pathbeam.app/pro/).

## Help

This repository doesn't take issues. For help or feedback, email [support@pathbeam.app](mailto:support@pathbeam.app) or visit [pathbeam.app](https://pathbeam.app).

## License

Pathbeam is proprietary software, free to download and use under its [terms](https://pathbeam.app/legal/terms/). See also the [privacy policy](https://pathbeam.app/legal/privacy/).

Pathbeam © 2026 Moka Pot Games
