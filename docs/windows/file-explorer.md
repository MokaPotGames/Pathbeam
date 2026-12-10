# Search in File Explorer

Click in a folder and start typing. Pathbeam searches that folder first, then everything else it knows about, without opening a separate window.

## Start typing

1. Open a folder in File Explorer and click an empty spot or a file in its list.
2. Type a few letters of a name, such as `invoice`.
3. A search panel opens in the bottom-right corner of the window, with your letters already in it.
4. Press <kbd>Enter</kbd> to open the top result, or pick another one first.

Typing works in these places:

| Where | What happens |
| --- | --- |
| A File Explorer folder | The panel opens in the bottom-right corner of the window and searches that folder first. |
| The desktop | The panel opens in the bottom-right corner of the screen and searches the Desktop folder first. |
| An Open or Save dialog, or a folder picker | The panel searches the folder the dialog shows. See [Open and Save dialogs](open-save-dialogs.md). |

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/explorer-panel.webp">
  <img src="../images/light/explorer-panel.webp" alt="The search panel in the bottom-right corner of a File Explorer window, with a few results" width="1060">
</picture>

## How results are ordered

The panel puts results in three groups, always in this order:

1. Files and folders directly in the folder you're in.
2. Files and folders in its subfolders, however deep.
3. Apps, and files and folders anywhere else Pathbeam searches.

Within each group, [favourites](../customize/favorites.md) whose name matches come first, then the closest matches, with things you open often getting a lift. Among equally good matches, recently changed files come first. The panel shows up to 50 results, each with the folder it's in.

The folder you're in is read fresh each time, so its own files are found even if it isn't in [what Pathbeam searches](../customize/search-locations.md).

Everything you can type in the main search window works here too: [filters](../search/filters.md) such as `ext:pdf`, [sentences](../search/plain-language.md) such as *photos from last week*, `/` for the list of filters, and `>` for [your commands](../search/commands-and-windows.md), run in this folder.

## Keys in the panel

| Keys | What they do |
| --- | --- |
| <kbd>↑</kbd> <kbd>↓</kbd> | Select a result. You can keep typing while you do. |
| <kbd>Enter</kbd> | Open the selected result. In File Explorer, a folder opens in the same window. A file opens in its app, and an app starts. |
| <kbd>Ctrl</kbd>+<kbd>1</kbd> to <kbd>Ctrl</kbd>+<kbd>9</kbd> | Open the first to ninth result straight away. The number pad works too. |
| <kbd>→</kbd> or <kbd>Ctrl</kbd>+<kbd>O</kbd> | Show what you can do with the selected file or folder (see below). |
| <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> | Copy the selected result's full path. |
| <kbd>Ctrl</kbd>+<kbd>T</kbd> | Give the selected result [tags and a colour](../search/tags-and-colours.md). |
| <kbd>Ctrl</kbd>+<kbd>F</kbd> | Go back to the search box with its text selected, ready to type over. |
| <kbd>Esc</kbd> | Close the panel. |

<kbd>→</kbd> opens the actions only when the cursor is at the end of what you typed and no text is selected. Otherwise it moves the cursor as usual. Double-clicking a result opens it too.

You can change most of these keys in **Settings → Shortcuts**. See [Keyboard shortcuts](../getting-started/keyboard-shortcuts.md).

## File Explorer selects the match as you type

While you type, File Explorer selects the best match in the folder and scrolls to it. As you move through the results with the arrow keys, the selection in File Explorer follows. Nothing opens, and the keyboard stays in the search box.

This only happens for files and folders directly in the folder you're in, and only in File Explorer, not on the desktop or in dialogs.

## Do more with a result: the actions list

Select a file or folder in the panel and press <kbd>→</kbd> or <kbd>Ctrl</kbd>+<kbd>O</kbd>, or right-click it. The panel shows what you can do with it. While a file or folder is selected, the right of the search box reminds you: **→ or Ctrl+O actions**.

| Action | What it does |
| --- | --- |
| **Open Containing Folder** | Takes the window you typed in to the folder the item is in, and selects the item there. |
| **Copy** and **Cut** | Put the item on the clipboard. Paste it in File Explorer to copy or move it. |
| **Copy Path to Clipboard** | Copies the item's full path. |
| **Tags and color…** | Opens the tag editor for the item. |
| Edit or VS Code | Shown when your PC has an editor set up for that kind of file. |
| **Context Menu** | The real Windows right-click entries for the item, such as Open with, Send to and Properties, including ones added by other apps. |

In the list, use <kbd>↑</kbd> and <kbd>↓</kbd> to select, <kbd>→</kbd> or <kbd>Enter</kbd> to choose or open a submenu, and <kbd>←</kbd> or <kbd>Esc</kbd> to go back. Going back from the top of the list returns you to your search as you left it. Choosing an action closes search.

The actions list is for files and folders in File Explorer. Bookmarks, and apps with no file behind them, have no Windows actions, and the list isn't offered on the desktop or in dialogs. To change <kbd>Ctrl</kbd>+<kbd>O</kbd>, go to **Settings → Shortcuts → Windows actions for Explorer result**.

> [!NOTE]
> A few entries that other apps add to the right-click menu draw themselves in a way Pathbeam can't show. They appear greyed out with a reason. Use File Explorer's own right-click menu for those.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/explorer-actions.webp">
  <img src="../images/light/explorer-actions.webp" alt="The actions list for a file, showing Open Containing Folder, Copy, Cut, Copy Path to Clipboard and the Context Menu section" width="1060">
</picture>

## Double-tap Ctrl for search in that folder

Tap <kbd>Ctrl</kbd> twice quickly while a File Explorer window, the desktop or a file dialog is in front. The same panel opens with nothing typed, ready to search that folder. Elsewhere, double-tapping <kbd>Ctrl</kbd> opens the main search window instead.

However you open it, the panel has four buttons along its top:

| Button | What it does |
| --- | --- |
| **Parent** | Goes up one folder. |
| **New folder** | Puts `mkdir ` in the search box. Type the new folder's name and press <kbd>Enter</kbd>. |
| **Terminal** | Opens Command Prompt in this folder. |
| **Settings** | Opens Pathbeam's Settings. |

To use another gesture, go to **Settings → Shortcuts → Advanced gestures → Open search · global**. You can record a key combination, a double-tap of <kbd>Ctrl</kbd>, <kbd>Alt</kbd> or <kbd>Shift</kbd>, or a held key.

## File Explorer tabs

In a File Explorer window with several tabs, Pathbeam always uses the tab you're looking at. That goes for typing, the selection that follows your results, the [folder menu](folder-menu.md), and [dialogs following your folder](open-save-dialogs.md). Letters you type straight after switching tabs search the new tab.

## Where typing is left alone

Pathbeam only starts a search when the keyboard is in a file list. Everything else keeps working as usual:

- The address bar, the search box and renaming a file all take your typing normally.
- Shortcuts with <kbd>Ctrl</kbd>, <kbd>Alt</kbd> or the Windows key, and keys such as <kbd>Space</kbd>, <kbd>Enter</kbd>, <kbd>Delete</kbd> and the arrows, still go to File Explorer.
- In [gaming mode](gaming-mode.md), typing never opens search.

> [!TIP]
> Typing in a file list replaces File Explorer's own "type to jump to a file". If you prefer that, turn off **Type in a file list to search**.

## Turn it on or off

These switches are in **Settings → General**, and all of them start on:

| Switch | Section | What it controls |
| --- | --- | --- |
| **File Explorer** | **Search where you work** | Typing search and the folder menu in File Explorer. |
| **Desktop** | **Search where you work** | Typing search and the folder menu on the desktop. |
| **Standard Open, Save, and folder dialogs** | **Search where you work** | Everything Pathbeam does in file dialogs. |
| **Type in a file list to search** | **Typing and folder switching** | Whether typing opens search at all. Double-tap <kbd>Ctrl</kbd> still works with it off. |

Select **Apply** to save your changes.

---

[← Calculator and conversions](../search/calculator.md) · [Contents](../README.md) · [Open and Save dialogs →](open-save-dialogs.md)
