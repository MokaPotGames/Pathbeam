# Favorites

Favourites are the files, folders and apps you use all the time. Pathbeam puts them first in search and keeps them a middle click away in the folder menu.

## Add a favourite from search

The quickest way:

1. Search for the file, folder or app.
2. Right-click it in the results.
3. Choose **Add to favorites**.

Pathbeam says **Added** *name* **to favorites.** It's saved straight away. Favourites have a small star in the results, and the preview marks them **Favorite** too.

To undo it, right-click it again and choose **Remove from favorites**.

> [!NOTE]
> Browser bookmarks can't be favourites. They're already saved in your browser.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-context-menu.webp">
  <img src="../images/light/search-context-menu.webp" alt="The right-click menu on a search result, with Add to favorites" width="916">
</picture>

## Add a favourite from a folder

In File Explorer, on the desktop or in an Open or Save dialog:

1. Middle-click empty space in the folder.
2. Choose **Add folder to favorites**.

See [The folder menu](../windows/folder-menu.md).

## Manage favourites in Settings

Open **Settings → Favorites** to see them all, add several at once, or tidy up.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-favorites.webp">
  <img src="../images/light/settings-favorites.webp" alt="Settings → Favorites with a few favourites listed" width="1156">
</picture>

### Add one

Under **Add a favorite**, either:

- select **Browse folder…** and choose a folder, or
- select **Browse file or app…** and choose a file or a program, or
- type a full path in the box and select **Add path**.

Paths can use environment variables, such as `%USERPROFILE%\Documents` or `%OneDrive%\Work`. Pathbeam fills in the real path when you add it.

Then select **Apply** to save. **Cancel** throws away additions and removals you haven't applied.

If a path can't be added, Pathbeam tells you why:

| Message | What to do |
| --- | --- |
| **Enter a full file or folder path, or choose one with Browse.** | Type the whole path, starting with the drive, such as `D:\Projects`. |
| **This path is already in favorites.** | Nothing to do: it's already there. Capital letters and a trailing `\` don't make it different. |
| **That file or folder is unavailable. Choose an existing path.** | Check the path, or connect the drive it's on. |

### Remove one

1. Select it under **Your favorites**.
2. Select **Remove selected favorite**.
3. Select **Apply**.

**Removing a favorite never deletes the file or folder.**

### Favourites that have gone away

If a favourite's file or folder is moved, deleted, or on a drive that isn't connected, it stays in the list marked **Unavailable · kept until you remove it**. That way a favourite on a USB drive or network share comes back when the drive does.

> [!TIP]
> Type in **Search this list** above **Your favorites** to find one quickly.

Changes you apply show up in search and in the folder menu straight away. Favourites you added from search while Settings was open are kept too.

## Where favourites appear

| Where | How |
| --- | --- |
| The main search window | A favourite whose name contains every word you type comes first, above apps and everything else. One that matches less closely, for example only through its folder's name, still gets a small lift. |
| [Search in File Explorer](../windows/file-explorer.md) | The folder you're in always comes first. Within each group, favourites come before other matches. |
| [The folder menu](../windows/folder-menu.md) | The **Favorites** submenu lists them all. Choosing one opens it, or takes a dialog there. |

In the folder menu:

- A **folder** opens in the File Explorer window or dialog you're in. From the desktop, it opens in a new File Explorer window.
- A **file** opens in its app. In an **Open** or **Save** dialog, its path goes into the **File name** box instead.
- An **app** starts.

---

[← What Pathbeam searches](search-locations.md) · [Contents](../README.md) · [Custom commands →](commands.md)
