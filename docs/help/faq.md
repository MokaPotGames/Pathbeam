# FAQ

Short answers to the questions people ask most, with links to the pages that say more.

## Is Pathbeam free?

Yes, for personal, non-commercial use, with no time limit. [Pathbeam Pro](../pro/pathbeam-pro.md) is a one-time purchase that adds more themes and integrations, and covers using Pathbeam within a business or for paid work.

## What does Pathbeam Pro add?

- ★ The Pearl, Ocean, Rose and Midnight themes, and custom themes of your own.
- ★ [File managers](../pro/file-managers.md): Directory Opus, Total Commander, XYplorer, Files and WinSCP.
- ★ [Game engines](../pro/game-engines.md): Unity, Godot and Unreal Engine.
- Commercial use.

Everything else is in the free version. See [Pathbeam Pro](../pro/pathbeam-pro.md).

## Does it go online or collect data?

No. Pathbeam has no account and no telemetry, and makes no network requests of its own. Your index, settings and tags stay on your PC, and the AI model that reads plain-language searches runs on your PC too.

Your browser opens only when you ask for something online: a web search with `?` or a web search keyword, a bookmark or web address, or **Buy Pro** and **Activate**. AI assistants can search with Pathbeam only after you turn that on. See [Privacy and your data](privacy.md).

## Is Pathbeam open source?

No. Pathbeam is closed-source, made by Moka Pot Games. Its [GitHub repository](https://github.com/MokaPotGames/Pathbeam) holds its releases and takes bug reports, ideas and questions. **Credits**, in **Settings → About**, names the open-source parts Pathbeam is built with.

## Why does Windows warn me when I open the download?

Pathbeam isn't code-signed yet, so Windows doesn't recognise it and may say it protected your PC. Select **More info**, then **Run anyway**.

To check your download is the real one, compare its SHA-256 with the one listed on the [release page](https://github.com/MokaPotGames/Pathbeam/releases/latest). In PowerShell, run `Get-FileHash .\Pathbeam.exe`. Once installed, Windows doesn't warn again. See [Install, update and uninstall](../getting-started/install.md).

## Why is the download about 500 MB?

Most of it is the AI model that reads plain-language searches on your PC, about 300 MB, and the engine that runs it on your processor or graphics card. The rest is everything else Pathbeam needs, in one file, so there's nothing else to install.

## Does it need administrator rights?

No. Pathbeam installs just for you, in your own user folder, with no service and no shell extension.

You can choose to run it as administrator, with **Run Pathbeam as administrator** in **Settings → General**. That's only needed for Pathbeam to work with apps that themselves run as administrator. See [Troubleshooting](troubleshooting.md#typing-or-the-folder-menu-doesnt-work-in-an-app).

## Can it replace Windows search or the Windows key?

It can take over the Windows key. Turn on **Open search with the Windows key** in **Settings → General**. Pressed on its own, the Windows key then opens Pathbeam instead of Start. Shortcuts with it, such as <kbd>Win</kbd>+<kbd>E</kbd>, still work, and it works in gaming mode too.

- To open Start, select the Start button, or press <kbd>Ctrl</kbd>+<kbd>Esc</kbd>.
- <kbd>Win</kbd>+<kbd>S</kbd> still opens Windows' own search.
- While an app running as administrator is in front, Windows keeps the Windows key for itself. See [Troubleshooting](troubleshooting.md#the-shortcut-doesnt-open-search).

Pathbeam doesn't turn off or remove Windows Search. The two run side by side.

## Does it use Windows Search's index?

No. Pathbeam keeps its own index of the names of your files and folders, on your PC. It doesn't need the Windows Search service. On NTFS drives, it catches up on changes made while it was closed from the drive's own record of changes, so starting up is quick.

## How much memory and processor does it use?

- **Memory:** mostly for its index, so it depends on how many files you have. With a few million files and folders indexed, expect roughly 400 MB.
- **While search is open:** the plain-language model takes about 0.5 GB more on the processor, or about 0.2 GB plus 0.4 GB of graphics memory on the graphics card. It stops 30 seconds after search closes.
- **Video themes:** a theme with a video background takes about 100 MB more.
- **Processor:** next to nothing while you aren't searching. Each search takes a fraction of a second. Reading inside files runs in the background at the lowest priority, never takes more than half a processor core, and pauses in gaming mode.

## Does it search network drives or OneDrive?

Yes.

- **Network drives:** drives mapped when Pathbeam first starts are included. Add a network folder (such as `\\server\share`) with **Add folder or network path** in **Settings → File Search → Index**, and choose how often Pathbeam reads it again. If the share goes offline, its files stay in search, and Settings shows when Pathbeam last reached it.
- **OneDrive and other synced folders:** they're folders on your drive, so they're searched like any other. Files that are only in the cloud are found by name. **Inside files** doesn't read those, since reading them would download them.

See [What Pathbeam searches](../customize/search-locations.md).

## Which languages does it speak?

Pathbeam's menus, settings and messages are in English, Spanish, French, German, Brazilian Portuguese, Italian, Japanese, Korean and Simplified Chinese. It uses Windows' language when it can. To choose another, open **Settings → General** and pick a **Display language**.

Plain-language search reads sentences in all nine, whatever language Pathbeam is in. Filters such as `ext:` and `modified:` are the same in every language. See [Languages](../customize/languages.md).

## How do I uninstall it?

Use either of these:

- Windows **Settings → Apps → Installed apps** (**Apps & features** on Windows 10), then **Pathbeam → Uninstall**.
- In Pathbeam, **Settings → General → Uninstall Pathbeam**, then **Uninstall…**.

Your settings, tags and licence are kept in case you come back. To remove them too, tick **Also remove my settings, tags and license** in the uninstall window. If you installed with winget, Scoop or Chocolatey, you can uninstall with it too. See [Install, update and uninstall](../getting-started/install.md).

## Where are my settings?

In `%LOCALAPPDATA%\Pathbeam`, together with your tags, licence, index, My themes and problem reports. Pathbeam itself is installed in `%LOCALAPPDATA%\Programs\Pathbeam`.

> [!TIP]
> Paste `%LOCALAPPDATA%\Pathbeam` into Pathbeam's search and press <kbd>Enter</kbd> to open the folder.

## How does it compare with Everything, PowerToys Run or Listary?

They overlap with Pathbeam in different ways:

- **Everything** is known for very fast file-name search across your drives. Pathbeam also searches names across all your drives as you type, from its own index.
- **PowerToys Run**, part of Microsoft PowerToys, is a launcher for apps, files and more. Pathbeam's search window does a similar job.
- **Listary** is the closest. It also searches as you type in File Explorer, and makes Open and Save dialogs go to your folders.

What Pathbeam brings together in one app: plain-language search that runs on your PC, search inside files, tags and colours, saved searches, the folder menu, commands, a calculator, and support for AI assistants, all without going online.

You can run Pathbeam alongside any of them. If two apps want the same shortcut, change Pathbeam's in **Settings → Shortcuts**. See [Keyboard shortcuts](../getting-started/keyboard-shortcuts.md).

---

[← Game engines](../pro/game-engines.md) · [Contents](../README.md) · [Troubleshooting →](troubleshooting.md)
