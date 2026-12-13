# Commands, windows and themes

A character at the start of a search turns it into something else: `>` runs commands, `<` switches between open windows, and `> theme` changes how Pathbeam looks.

## Run a command with `>`

1. Open search and type `>`.
2. Pathbeam lists your commands, the ones you run most first. Each row shows the command's name, its keyword and the folder it runs in.
3. Type after the `>` to narrow the list by keyword or name: `>power` leaves PowerShell and PowerShell (Admin).
4. Choose one with <kbd>↑</kbd> and <kbd>↓</kbd>, and press <kbd>Enter</kbd> (or double-click it).

**Create folder** and **Create file** need a name, so <kbd>Enter</kbd> puts their keyword in the box instead. Type the name after it and press <kbd>Enter</kbd> again.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-commands.webp">
  <img src="../images/light/search-commands.webp" alt="> listing commands, with the keyword and &quot;runs in&quot; folder on each row" width="916">
</picture>

### Or type the keyword

If you know a command's keyword, type it at the start of the search and press <kbd>Enter</kbd>: `cmd`, `mkdir Reports` or `touch notes.txt`. Search shows one row saying what <kbd>Enter</kbd> will do, instead of files.

### Where commands run

Commands that work on a folder, such as Create folder or Command Prompt, run in the File Explorer window you opened search from. Otherwise they usually run in your user folder. Each row says which folder: **Runs in C:\Users\you**.

In the [File Explorer search panel](../windows/file-explorer.md), `>` and keywords work the same way, in that window's folder. Commands are in the [folder menu](../windows/folder-menu.md) too.

## Built-in commands

| Keyword | Title | What it does |
| --- | --- | --- |
| `opt` | Options | Opens Pathbeam's Settings. |
| `rebuild` | Rebuild index | Rebuilds Pathbeam's index from scratch, reading every search location again. |
| `..` | Go to parent folder | Takes the File Explorer window (or Open or Save dialog) you searched from up one folder. Elsewhere, opens the folder above in File Explorer. |
| `mkdir` | Create folder | Makes a folder: `mkdir Reports`. A name like `2026\Invoices` makes the folders inside each other. |
| `touch` | Create file | Makes an empty file: `touch notes.txt`. |
| `cmd` | Command Prompt | Opens Command Prompt in the folder. |
| `cmda` | Command Prompt (Admin) | Opens Command Prompt as administrator, in the folder. Windows asks for permission. |
| `psh` | PowerShell | Opens Windows PowerShell in the folder. |
| `psha` | PowerShell (Admin) | Opens Windows PowerShell as administrator, in the folder. Windows asks for permission. |
| `shutdown` | Shut down computer · confirmation required | Asks first, then shuts down the PC. |
| `reboot` | Restart computer · confirmation required | Asks first, then restarts the PC. |
| `uninstall` | Uninstall a program | Opens Windows' list of installed apps. |
| `connections` | Network connections | Opens Control Panel's Network Connections. |
| `hosts` | Edit Hosts (Admin) | Opens Windows' hosts file in Notepad as administrator. Windows asks for permission. |
| `getthemes` | Get themes | Opens the community themes on GitHub in your browser. `> themes` finds it too. |
| `update` | Update Pathbeam | Checks for a newer Pathbeam the way you installed it, and updates when there is one. `> update winget` (or `scoop`, `chocolatey`, `powershell`, `github`) uses another way. See [Update Pathbeam](../getting-started/install.md#update-pathbeam). |

- Create folder and Create file never replace something that's already there. If the name is taken, Pathbeam says so.
- Typing `settings` also opens Settings, and `reindex` also rebuilds the index, while those commands are turned on.

> [!TIP]
> You can change any keyword, turn commands off, and add your own commands for programs and scripts. See [Custom commands](../customize/commands.md).

## Switch to a window with `<`

1. Open search and type `<`. Your open windows are listed in the same order as <kbd>Alt</kbd>+<kbd>Tab</kbd>, most recent first.
2. Type after the `<` to narrow them by window title or app name: `< mail`. The letters only need to be in order, as for files, so `< vsc` finds Visual Studio Code.
3. Press <kbd>Enter</kbd> to switch to the window. A minimized window is restored.

Right-click a window for **Switch to window** or **Close window**. Closing asks the window to close, as its own close button does, so the app may still ask you to save.

Pathbeam's own windows aren't listed, and nor are windows on other virtual desktops, because Windows hides them from other programs. `<` works in the search window, not in the File Explorer search panel.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-windows.webp">
  <img src="../images/light/search-windows.webp" alt="< listing open windows with app icons" width="916">
</picture>

## Change the theme with `> theme`

1. Open search and type `> theme`. Pathbeam lists its themes: Follow Windows, Light and Dark, then Pearl, Ocean, Rose and Midnight, your custom theme, and the themes in **My themes**.
2. To find one by name, type it instead: `> dark` or `> ocean`.
3. Move through the list with <kbd>↓</kbd> and <kbd>↑</kbd>. Each theme shows as you reach it, so you can see it before you choose.
4. Press <kbd>Enter</kbd> to keep the theme shown. It's saved straight away, and search stays open so you can see it. To go back to the theme you had, move away from the themes or close search.

The theme in use is marked **In use**. Themes are listed in the search window, not in the File Explorer search panel.

★ Pearl, Ocean, Rose, Midnight, your custom theme and My themes need [Pathbeam Pro](../pro/pathbeam-pro.md). Without it they're still listed, marked **Pathbeam Pro**, but choosing one just says it needs Pathbeam Pro.

When you choose a theme from My themes, it takes your custom theme's place. If your custom theme isn't in My themes yet, Pathbeam saves it there first, so nothing is lost, and tells you the name it saved it under.

To make or download themes, see [Themes](../customize/themes.md).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-themes.webp">
  <img src="../images/light/search-themes.webp" alt="> theme listing the themes, with one marked In use" width="916">
</picture>

---

[← Apps, bookmarks and the web](apps-bookmarks-web.md) · [Contents](../README.md) · [Calculator and conversions →](calculator.md)
