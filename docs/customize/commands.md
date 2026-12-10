# Custom commands

Commands start programs, scripts and Pathbeam's own actions from a keyword typed in search, a hotkey, or the folder menu. In **Settings → Commands** you can change the built-in ones and add your own.

To run commands, see [Commands, windows and themes](../search/commands-and-windows.md).

## The Commands page

Open **Settings → Commands**. The list shows each command's **Keyword**, **Title** and whether it's **Enabled**. Select a command to edit it in the fields below the list. Type in **Search this list** to find one.

Below the list are four buttons:

| Button | What it does |
| --- | --- |
| **Add command** | Adds a new command of your own, to run a program, script or file. |
| **Add built-in alias** | Adds another keyword for one of Pathbeam's built-in actions. Choose the action under **Action**. |
| **Duplicate** | Copies the selected command, to make a similar one. Its keyword gets a number on the end, such as `psh2`, and its hotkey is left empty. |
| **Remove** | Removes the selected command. A built-in you remove stays removed. |

Turn a command off by clearing its **Enabled** switch. A command that's off can't be typed, has no hotkey, and is hidden from the `>` list and the folder menu.

Changes are saved when you select **Apply** or **Done**. **Cancel** throws away what you changed since you last applied. Editing a command never runs it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-commands.webp">
  <img src="../images/light/settings-commands.webp" alt="Settings → Commands with a custom command selected and its fields showing" width="1156">
</picture>

## Add a command

1. Select **Add command**. A row called **New command** appears, with the keyword `command`.
2. Fill in its fields, described below. **Path** is the one you must fill in.
3. Select **Apply**.
4. Try it: type the keyword in search and press <kbd>Enter</kbd>.

## The fields

| Field | What it's for |
| --- | --- |
| **Keyword** | What you type at the start of a search to run the command. |
| **Title** | Its name in search, the `>` list and the folder menu. Up to 120 characters. |
| **Action** | Built-in commands only: which of Pathbeam's actions it runs. |
| **Hotkey / scope** | An optional key combination to run it, and where that works. See [Hotkeys](#hotkeys). |
| **Path** | Your own commands: the program, script or file to run. |
| **Parameters** | Your own commands: what's passed to the program, as on a command line. |
| **Working folder** | Your own commands: the folder it starts in. Leave it empty to use the current folder. |
| **Silent** | Your own commands: asks for the program's window to be hidden. A program can still show windows of its own. |
| **Run as administrator** | Your own commands: runs it as administrator. Windows asks for permission each time. |

Built-in commands keep their normal behaviour, whatever you call them. Shut down and restart always ask before they do anything.

### Keyword

- One word with no spaces. It starts with a letter and can have letters, digits, `-` and `_`, in any alphabet.
- Each keyword must be different, and not the same as a web search provider's keyword.
- `settings`, `folders` and `reindex` are kept for opening Settings and rebuilding the index.

> [!TIP]
> When the first word you type is a keyword, search shows that command instead of files. Choose keywords you won't want to search for. To search for files named like a keyword, put the word in quotes: `"note"`.

### Path

- Use a full path, such as `C:\Tools\backup.exe`, or start it with an environment variable or placeholder: `%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe`.
- Don't put quotes round it, even when it has spaces.
- **Browse…** lets you pick the file.
- The file is only checked when the command runs, so you can save a command for a drive that isn't connected yet.

### Parameters

Type them as you would on a command line. Quotes group words with spaces into one parameter: `--title "Weekly report"`.

## Placeholders

Placeholders are replaced with real values when the command runs.

| Placeholder | Becomes | Works in |
| --- | --- | --- |
| `{current_folder}` | The folder the command runs in (see below). | Path, Parameters, Working folder |
| `{parent_folder}` | The folder above it. | Path, Parameters, Working folder |
| `{user_profile}` | Your user folder, such as `C:\Users\you`. | Path, Parameters, Working folder |
| `{arguments}` | Whatever you type after the keyword. | Parameters |
| `%NAME%` | Any Windows environment variable, such as `%USERPROFILE%`, `%LOCALAPPDATA%` or `%SystemRoot%`. | Path, Parameters, Working folder |

- A placeholder in **Parameters** always stays one parameter, even when the folder or text has spaces or quotes in it. Quoting it, as in `"{current_folder}"`, is fine but not needed.
- `{arguments}` is passed as a single parameter. Typing `note buy milk` passes `buy milk` as one value.

### Which folder a command runs in

| Run from | Current folder |
| --- | --- |
| A keyword or `>` in the search window | The File Explorer window you opened search from; otherwise usually your user folder. The row shows it: **Runs in …** |
| A keyword or `>` in the File Explorer search panel | That window's folder. |
| The folder menu | The folder you opened the menu in. |
| A hotkey | Depends on its scope; see [Hotkeys](#hotkeys). |

## How files run

| The path is | Pathbeam runs it |
| --- | --- |
| A program (`.exe`) | Directly. |
| A batch file (`.bat` or `.cmd`) | With Command Prompt. The path and parameter values can't contain quotes, percent signs or control characters; use a program or a PowerShell script for those. |
| A PowerShell script (`.ps1`) | With Windows PowerShell, without your PowerShell profile, under your PC's script execution policy. |
| Anything else | With the app Windows opens it with, as a double-click would. |

> [!NOTE]
> On most PCs, Windows doesn't let PowerShell run scripts until you allow it. If your script doesn't run, allow scripts you've written yourself by running `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` in PowerShell.

## Hotkeys

A hotkey runs a command with a key combination, without opening search. Built-in commands can have hotkeys too.

1. Select the command, then **Record hotkey**.
2. Press the combination. It must include <kbd>Ctrl</kbd>, <kbd>Alt</kbd>, <kbd>Shift</kbd> or <kbd>Win</kbd>. <kbd>Esc</kbd> cancels.
3. Choose where it works in the list beside it.
4. Select **Apply**.

**Clear** removes the hotkey.

| Scope | The hotkey works | And runs in |
| --- | --- | --- |
| **Pathbeam** | While the search window or the File Explorer search panel is in front. | Their current folder. |
| **File Explorer** | While a File Explorer window is in front. Elsewhere, the keys do what they normally do. | That window's folder, in its active tab. |
| **Any app** | Everywhere. | The folder of the File Explorer window in front, or else your user folder. |

- The scope only affects the hotkey. Keywords always work in search.
- Apply refuses a hotkey that's already one of Pathbeam's shortcuts, or another command's in the same scope. An **Any app** hotkey can't match any other command's. <kbd>F12</kbd> is kept by Windows.
- Holding the keys down runs the command once.
- Hotkeys pause in [gaming mode](../windows/gaming-mode.md), while you record a shortcut, and while the Settings window is in front.
- Some windows, such as apps running as administrator, don't let a hotkey through. The keyword still works.
- With a hotkey, **Create folder** and **Create file** open search with their keyword typed, for you to add the name.

## Commands in the folder menu

To begin with, the [folder menu](../windows/folder-menu.md) has a **Commands** submenu that lists every enabled command, so a command you add shows up there by itself. To put one command straight in the menu, go to **Settings → Menu**, select **Add**, then **Command**, and choose it.

A command run from the folder menu runs in the folder you opened the menu in. Commands that are off are hidden from the menu.

## Examples

### Open VS Code in this folder

| Field | Value |
| --- | --- |
| **Keyword** | `vsc` |
| **Title** | `Open in VS Code` |
| **Path** | `%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe` |
| **Parameters** | `"{current_folder}"` |
| **Hotkey / scope** | <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>V</kbd>, **File Explorer** |

In any File Explorer window, press <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>V</kbd>, or type `vsc` and press <kbd>Enter</kbd>, to open that folder in VS Code.

If VS Code was installed for everyone on the PC, its path is `C:\Program Files\Microsoft VS Code\Code.exe`. **Browse…** finds it either way.

### Git status in a window that stays open

| Field | Value |
| --- | --- |
| **Keyword** | `gst` |
| **Title** | `Git status` |
| **Path** | `%SystemRoot%\System32\cmd.exe` |
| **Parameters** | `/k git status` |
| **Working folder** | (empty) |

Type `gst` in a File Explorer window that shows a Git repository. Command Prompt opens there, runs `git status`, and stays open so you can read it. Change `status` to `pull` or `log --oneline -10` for other Git commands. This needs [Git](https://git-scm.com/) installed.

### Add a note from search

Save this as `Add-Note.ps1` in a `Scripts` folder in your user folder:

```powershell
param([string]$Text)
Add-Content -Path "$env:USERPROFILE\Notes.txt" -Value $Text
```

| Field | Value |
| --- | --- |
| **Keyword** | `note` |
| **Title** | `Add a note` |
| **Path** | `%USERPROFILE%\Scripts\Add-Note.ps1` |
| **Parameters** | `{arguments}` |
| **Silent** | On |

Type `note call the dentist on Monday` and press <kbd>Enter</kbd>. The line is added to `Notes.txt` in your user folder. **Silent** asks Windows to hide PowerShell's window while it works.

### Another keyword for a built-in

1. Select **Add built-in alias**. A new row appears, with the keyword `powershell`.
2. Under **Action**, choose **Go to parent folder**.
3. Set **Keyword** to `up` and **Title** to `Go up a folder`.
4. Select **Apply**.

Now `up` works like `..`. The original keyword keeps working too.

---

[← Favorites](favorites.md) · [Contents](../README.md) · [Web search providers →](web-search.md)
