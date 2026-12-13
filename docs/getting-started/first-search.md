# Your first search

Press <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Space</kbd> in any app, type a few letters of a name, and press <kbd>Enter</kbd>. This page shows the search window and what you can do with its results.

## The welcome tour

The first time Pathbeam starts after you install it, it shows **Welcome to Pathbeam** instead of search. It starts getting to know your files straight away, and search works while it does.

- **Show me around** starts a tour of about three minutes. You try each thing for real: opening search, filters, a search in plain language, searching inside a File Explorer folder, the folder menu, and a Save dialog that follows File Explorer. Each step ticks itself off when you've done it.
- **Skip for now** closes the welcome and leaves you to it.

The tour works on a practice folder, **Pathbeam practice** in your user folder, which Pathbeam removes when the tour ends. Any step can be skipped with **Skip this step**, or the whole tour with **End the tour**. Its last page, **You're ready**, lists your keys and can turn on opening search with the Windows key.

To take the tour again, go to **Settings → About → Welcome tour** and select **Take the tour**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/welcome.webp">
  <img src="../images/light/welcome.webp" alt="The Welcome to Pathbeam window with &quot;Show me around&quot; and &quot;Skip for now&quot;" width="672">
</picture>

## Open search

| How | Notes |
|---|---|
| <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Space</kbd> | Works in any app. You can [change it](keyboard-shortcuts.md#change-a-shortcut). |
| The Windows key | Once you turn on **Settings → General → Open search with the Windows key**. Pressed on its own, it opens Pathbeam instead of Start. Shortcuts such as <kbd>Win</kbd>+<kbd>E</kbd> still work. |
| Double-click Pathbeam's icon in the notification area | Right-click the icon for its menu: **Open Pathbeam**, **Settings**, **Rebuild index**, **Gaming mode**, **Automatic gaming mode** and **Exit**. |
| Open Pathbeam from Start | While Pathbeam is running, this brings search forward. |

Double-tapping <kbd>Ctrl</kbd> opens search too. In a File Explorer folder, it searches that folder instead: see [Search in File Explorer](../windows/file-explorer.md).

> [!TIP]
> Nothing happens when you press the keys? Another app may be using them. Choose new ones in **Settings → Shortcuts**, or check that [gaming mode](../windows/gaming-mode.md) isn't on: it pauses Pathbeam's shortcuts.

## Compact and enlarged search

Search opens as a single bar, called compact search. Results drop down below it as you type, and go away when you clear the box.

Enlarged search is a bigger window with more in it:

| | Compact | Enlarged |
|---|---|---|
| Results | As you type | Always, with suggestions before you type |
| Tabs | No | **All**, **Files**, **Folders**, **Apps**, **Bookmarks** and **Recent** |
| Preview of the selected result | No | Yes, with **Open** and **Copy path** |
| **Save search** and **Settings** buttons | No | Yes |
| Indexing progress | No | While Pathbeam builds or updates its index |
| Resize by dragging its edges | No | Yes |

To switch, select **Enlarge** at the right of the search bar, or press <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Space</kbd> again while search is open. **Collapse** goes back to compact search and keeps what you typed. Search opens the way you last left it, even after a restart.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-budget.webp">
  <img src="../images/light/search-budget.webp" alt="Compact search with results for &quot;budget&quot;" width="916">
</picture>

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-enlarged.webp">
  <img src="../images/light/search-enlarged.webp" alt="Enlarged search with the tabs, results and preview" width="1148">
</picture>

## Type and open

1. Type part of a name, such as `budget`. Pathbeam searches files, folders, apps and browser bookmarks, and the best match is selected.
2. Press <kbd>↓</kbd> and <kbd>↑</kbd> to choose another result.
3. Press <kbd>Enter</kbd>, or double-click the result. Files open in their app, folders open in File Explorer, and apps start.

Pathbeam learns from what you open, so things you use often rise to the top. Next time you open search, what you typed last is still there, selected, so you can type over it.

You can also:

- Type a sentence such as `photos from last week in Downloads`. A small AI model on your PC reads it as a search. See [Search in plain language](../search/plain-language.md).
- Type `/` to choose from every filter, such as `ext:` for file types and `modified:` for dates. See [Filters and search syntax](../search/filters.md).
- Paste a whole path, such as `C:\Users\Public\Pictures`, and press <kbd>Enter</kbd> to open it.

## Finish names with Tab

Type the start of a name and press <kbd>Tab</kbd>. Pathbeam finishes it from the names of your files, folders and apps, with the rest shown faded after what you typed, as a terminal does.

- Press <kbd>Tab</kbd> again to go through the other names, and <kbd>Shift</kbd>+<kbd>Tab</kbd> to go back.
- Press <kbd>Enter</kbd> or <kbd>→</kbd> to take the name shown.
- After a folder's name, type <kbd>\</kbd> or <kbd>/</kbd> to go into it. The next <kbd>Tab</kbd> lists what's inside.
- Start with a drive, such as `C:\Us` or `D:/Projects/`, to finish a full path from what's on the drive, even in folders Pathbeam doesn't search. The path stays as you typed it, and search shows just what it names.
- Press <kbd>Esc</kbd>, or keep typing, to leave the name as you typed it.

While Pathbeam builds its index for the first time, results appear as it scans each location. By default it searches every drive on your PC: see [What Pathbeam searches](../customize/search-locations.md).

## The tabs

Enlarged search has tabs above the results. Press <kbd>Ctrl</kbd>+<kbd>Tab</kbd> and <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Tab</kbd> to move between them, or click one. You can change these keys in **Settings → Shortcuts**.

| Tab | Shows |
|---|---|
| **All** | Everything |
| **Files** | Files only |
| **Folders** | Folders only |
| **Apps** | Apps from Start |
| **Bookmarks** | Bookmarks from your browsers. Shown while **Browser bookmarks** is on in **Settings → File Search → Index**. |
| **Recent** | What you opened lately, newest first. See [Recent and saved searches](../search/recent-and-saved.md). |

Compact search always searches everything, so collapsing search goes back to **All**.

## Right-click a result

| Menu item | What it does |
|---|---|
| **Open** | Opens it, as <kbd>Enter</kbd> does. |
| **Show in Explorer** | Opens its folder in File Explorer, with it selected. |
| **Copy path** | Copies its full path. |
| **Add to favorites** | Pins it, so it comes first in search. **Remove from favorites** unpins it. |
| **Tags and color…** | Gives it tags and a colour. See [Tags and colours](../search/tags-and-colours.md). |

Some results offer other items: a bookmark has **Copy link**, an open window has **Switch to window** and **Close window**, and a calculator answer has **Copy answer**.

## Show a result in File Explorer

Press <kbd>Ctrl</kbd>+<kbd>Enter</kbd> to show the selected file or folder in File Explorer, selected in its folder, instead of opening it. Search closes as Explorer opens. Apps from Start, bookmarks and web addresses have no folder to show.

To change this key, or turn it off, use **Show selection in Explorer** in **Settings → Shortcuts**.

## Copy a path

Press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd>, choose **Copy path** from the result's right-click menu, or select **Copy path** in enlarged search's preview. "Path copied to clipboard" shows for a moment below the search window. For a bookmark, its web address is copied instead.

## Pin your favourites

Right-click a file, folder or app and choose **Add to favorites**. A favourite comes first whenever its name contains what you type, so typing `pro` can put your Projects folder at the top. Favourites also appear in the [folder menu](../windows/folder-menu.md), and you can manage them in **Settings → Favorites**. Bookmarks can't be favourites. See [Favorites](../customize/favorites.md).

## Move search and choose its screen

Drag the empty space around the search box, or the search icon, to move search. Pathbeam remembers where you put it on each screen, even after a restart. Compact and enlarged search share that place.

Search opens on the screen with the mouse pointer. To change that, go to **Settings → General → Open search on** and choose **Screen with the active window**, **Main screen**, or one particular screen. If a chosen screen isn't connected, search opens on the main screen.

## The footer

Once there are results, the bottom of the search window shows:

- **How many items:** all of them with nothing typed ("3,692,652 items"), or how many match what you typed and the tab you chose ("1,204 of 3,692,652 items"). It counts every match, not only the ones shown.
- **Messages,** such as gaming mode turning on, in the same place.
- **Keys:** <kbd>↑</kbd> <kbd>↓</kbd> **Navigate**, <kbd>Enter</kbd> **Open**, <kbd>Ctrl</kbd>+<kbd>Enter</kbd> **Show in folder**, <kbd>Esc</kbd> **Hide**, <kbd>Ctrl</kbd>+<kbd>Tab</kbd> **Tabs** in enlarged search, and <kbd>/</kbd> **Filters**. They show your own keys if you change them. Those that don't fit are left out.

## Close search

Press <kbd>Esc</kbd> or click anywhere else. Pathbeam keeps running in the notification area, ready for next time. To quit it completely, right-click its icon and choose **Exit**.

## Next steps

- [Keyboard shortcuts](keyboard-shortcuts.md)
- [Filters and search syntax](../search/filters.md)
- [Search in plain language](../search/plain-language.md)
- [Search in File Explorer](../windows/file-explorer.md)
- [Settings](../customize/settings.md)

---

[← Install, update and uninstall](install.md) · [Contents](../README.md) · [Keyboard shortcuts →](keyboard-shortcuts.md)
