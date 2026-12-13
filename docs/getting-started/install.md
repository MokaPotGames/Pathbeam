# Install, update and uninstall

Pathbeam comes as a single download that installs itself, just for you, with no administrator rights needed. This page covers installing it, keeping it up to date, and removing it.

## What you need

- Windows 10 (version 1809 or later) or Windows 11
- 64-bit Windows

You don't need an account, administrator rights or an internet connection to use Pathbeam.

## Install from the download

1. Download `Pathbeam.exe` from the [latest release](https://github.com/MokaPotGames/Pathbeam/releases/latest).
2. Open it. If Windows says it protected your PC, see [If Windows says it protected your PC](#if-windows-says-it-protected-your-pc).
3. The **Install Pathbeam** window offers two choices:
   - **Start Pathbeam when you sign in** is on, so Pathbeam is ready whenever you use your PC.
   - **Move this download to the Recycle Bin** is on when the download is in your Downloads folder. You won't need it once Pathbeam is installed.
4. Select **Install**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/install-window.webp">
  <img src="../images/light/install-window.webp" alt="The Install Pathbeam window with its two choices" width="620">
</picture>

Pathbeam copies itself into your apps, adds itself to Start and to Windows' list of installed apps, and starts. Because it keeps its own copy, it keeps working after you clear your Downloads folder. The first time it starts, it shows the welcome tour: see [Your first search](first-search.md).

**Not now** runs Pathbeam from where it is this once, without installing it. The next time you open the download, it offers to install again. You can also install it later from **Settings → General**, with **Install…** under **Startup**.

### If Windows says it protected your PC

Pathbeam isn't code-signed yet, so Windows SmartScreen may stop the download the first time you open it, saying it protected your PC from an unrecognised app.

1. Select **More info**.
2. Select **Run anyway**.

The installed copy doesn't carry the download's "came from the internet" mark, so Windows doesn't warn you again each time you sign in.

> [!TIP]
> To check your download, run `Get-FileHash .\Pathbeam.exe` in PowerShell, in the folder you saved it to. The result should match the SHA-256 listed on the release page.

## Install from the command line

Each of these installs the same `Pathbeam.exe` from the [GitHub releases](https://github.com/MokaPotGames/Pathbeam/releases), checked against its published SHA-256. Any of them can update a Pathbeam you installed another way.

| Tool | Command |
|---|---|
| PowerShell | `irm https://pathbeam.app/install.ps1 \| iex` |
| winget | `winget install Pathbeam.Pathbeam` |
| Scoop | `scoop bucket add pathbeam https://github.com/MokaPotGames/Pathbeam`, then `scoop install pathbeam` |
| Chocolatey | `choco install pathbeam` |

None of them asks any questions, and **Start Pathbeam when you sign in** is on. The PowerShell command and winget show the install's progress and then start Pathbeam. Scoop and Chocolatey install without a window: open Pathbeam from Start, or it starts the next time you sign in.

> [!NOTE]
> Pathbeam installs for the Windows account that runs the command. Chocolatey runs as an administrator, so on a standard account it installs Pathbeam for that administrator rather than for you. On a standard account, use winget, Scoop or the PowerShell command instead.

## Start Pathbeam when you sign in

Turn this on or off with **Start Pathbeam when you sign in** in **Settings → General**, under **Startup**. When you sign in, Pathbeam starts quietly in the notification area, without opening search.

Windows' own list of startup apps, under **Startup apps** in Task Manager, can turn Pathbeam off too, and Pathbeam respects that. If it's off there, Settings says "Startup is turned off in Windows' Startup apps. Turn Pathbeam on there."

If you run Pathbeam as administrator, Windows asks for permission each time it starts, including when you sign in. If you say no, Pathbeam starts normally. See [Settings](../customize/settings.md#administrator-apps).

## Update Pathbeam

Pathbeam never goes online on its own, only when you click **Check for updates** or **Update**. It never updates itself in the background.

### From Settings

1. Open **Settings → About**. Under **Updates**, **Update with** shows the way you installed Pathbeam: winget, Scoop, Chocolatey, PowerShell's install command, or GitHub for the download. You can pick another.
2. Select **Check for updates**. Pathbeam asks that way for its newest version and says, for example, "Up to date · 1.2.0 is the newest on winget" or "Update available · 1.2.0 is out on winget, you have 1.1.2".
3. When there's a newer version, the button becomes **Update**. Select it:
   - winget, Scoop, Chocolatey and PowerShell update Pathbeam in a PowerShell window you can watch. Chocolatey's asks for administrator permission.
   - GitHub opens the releases page in your browser. Download the newer `Pathbeam.exe` there and open it.

### From search

Type `> update` and press <kbd>Enter</kbd> to update the way you installed Pathbeam. To use another, type its name after it: `> update winget`, `> update scoop`, `> update chocolatey`, `> update powershell` or `> update github`. Pathbeam checks first, and only updates when there's a newer version.

### By hand

1. Download the newer `Pathbeam.exe` from the [latest release](https://github.com/MokaPotGames/Pathbeam/releases/latest).
2. Open it. The **Update Pathbeam** window shows the version you have and the one it installs.
3. Select **Update**.

Pathbeam closes, is replaced, and opens again. Your settings, tags, license and search index stay as they are.

If you installed from the command line, you can also run the same tool yourself:

| Tool | Command |
|---|---|
| PowerShell | Run `irm https://pathbeam.app/install.ps1 \| iex` again |
| winget | `winget upgrade Pathbeam.Pathbeam` |
| Scoop | `scoop update pathbeam` |
| Chocolatey | `choco upgrade pathbeam` |

If you open a download that's the same version as the one installed, or older, Pathbeam says so and offers **Open Pathbeam** instead. **Settings → About** shows which version you have.

> [!TIP]
> To hear about new versions, open the [Pathbeam repository](https://github.com/MokaPotGames/Pathbeam) on GitHub, select **Watch**, then **Custom**, and tick **Releases**.

If a Pathbeam running as administrator can't be closed for an update, the window shows "Waiting for Pathbeam to close…". Right-click Pathbeam's icon in the notification area and choose **Exit**, and the update carries on by itself.

## Uninstall Pathbeam

Uninstall it either way:

- In Windows Settings, go to **Apps → Installed apps** (on Windows 10, **Apps & features**), find Pathbeam, and choose **Uninstall**.
- In Pathbeam, go to **Settings → General** and select **Uninstall…** under **Startup**.

The **Uninstall Pathbeam** window removes Pathbeam from your apps and from Start, and stops it starting when you sign in. Tick **Also remove my settings, tags and license** if you want everything gone, then select **Uninstall**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/uninstall-window.webp">
  <img src="../images/light/uninstall-window.webp" alt="The Uninstall Pathbeam window with &quot;Also remove my settings, tags and license&quot;" width="616">
</picture>

| | Without the box ticked | With the box ticked |
|---|---|---|
| Pathbeam, its Start shortcut and its startup entry | Removed | Removed |
| Pathbeam in AI assistant apps you added it to | Removed | Removed |
| The search index, the AI engine, and other things Pathbeam can rebuild | Removed | Removed |
| Your settings, tags and license | Kept, so you can carry on where you left off if you come back | Removed |

If something still has one of Pathbeam's files open, the window lists what it couldn't remove, so you can delete it later.

Uninstalling with winget, Scoop or Chocolatey keeps your settings too:

| Tool | Command |
|---|---|
| winget | `winget uninstall Pathbeam.Pathbeam` |
| Scoop | `scoop uninstall pathbeam` |
| Chocolatey | `choco uninstall pathbeam` |

## Where Pathbeam keeps things

| What | Where |
|---|---|
| Pathbeam itself | `%LOCALAPPDATA%\Programs\Pathbeam` |
| Your settings, tags, license, themes, search index and problem reports | `%LOCALAPPDATA%\Pathbeam` |

To open either folder, paste its path into File Explorer's address bar. Everything stays on your PC. For what Pathbeam keeps and why, see [Privacy and your data](../help/privacy.md).

> [!NOTE]
> **For IT and scripted installs:** `Pathbeam.exe --install --silent` installs or updates without a window, with starting at sign-in on. It never replaces a newer installed version. A silent update starts Pathbeam again in the notification area if it was running; a silent first install leaves it to start at the next sign-in. Without `--silent`, `--install` shows only its progress and closes by itself. `Pathbeam.exe --uninstall --silent` uninstalls without a window and keeps settings. The PowerShell script takes `-Silent` and `-Version` when run as a script block: `& ([scriptblock]::Create((irm https://pathbeam.app/install.ps1))) -Silent`. Pathbeam installs per user, so run these as the person who will use it, not as SYSTEM.

---

[Contents](../README.md) · [Your first search →](first-search.md)
