# The folder menu

Middle-click an empty spot in a folder to get a menu of your favourite places, recent folders and handy commands. Choose a folder and the window you're in goes straight there.

## Open the folder menu

Middle-click (press the scroll wheel) on empty space in a file list:

- in a File Explorer folder,
- on the desktop,
- in an **Open** or **Save** dialog, or a modern folder picker.

The menu opens at the pointer. It works in every view, including **Details**.

Middle-clicking a file or folder, a column header or a scrollbar does what it normally does, so aim for empty space between or below the files. If the window wasn't in front, the menu opens once your click has brought it forward.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/folder-menu.webp">
  <img src="../images/light/folder-menu.webp" alt="The folder menu open in File Explorer, with the Favorites submenu showing" width="1088">
</picture>

## What's in it

Out of the box, the menu has these items, from top to bottom:

| Item | What it does |
| --- | --- |
| **Add folder to favorites** | Adds the folder you're in to your [favourites](../customize/favorites.md). If it's already one, this reads **Remove folder from favorites**. |
| **Favorites** | Your favourite folders, files and apps. |
| **Recent folders** | Folders you've visited since Pathbeam started, newest first. The folder you're in isn't listed. |
| **Currently opened folders** | The folders open in your File Explorer windows right now. |
| **PowerShell** | Opens PowerShell in the folder you're in. |
| **Commands** | Your [commands](../customize/commands.md) from **Settings → Commands**, run in the folder you're in. |
| **Options** | Opens Pathbeam's Settings. |

What happens when you choose something:

- A **folder** opens in the same File Explorer window, or in a dialog, the dialog goes there. From the desktop, it opens in a new File Explorer window.
- A **file** opens in its app. In an **Open** or **Save** dialog, its path goes into the **File name** box instead, and you confirm.
- An **app** starts.

Use the arrow keys to move through the menu, <kbd>Enter</kbd> to choose, and <kbd>Esc</kbd> to close it.

## Add the current folder to your favourites

1. Middle-click empty space in the folder.
2. Choose **Add folder to favorites**.

It's saved straight away and appears in **Favorites** in this menu and in search. To remove it, do the same in that folder: the item now reads **Remove folder from favorites**. Removing a favourite never deletes the folder.

## Use another gesture

If middle-click doesn't suit you, change it:

1. Open **Settings → Shortcuts**.
2. Under **Advanced gestures**, click the binding next to **Folder action menu**.
3. Press the key or mouse button you want, such as a double-click or a double-tap of <kbd>Ctrl</kbd>.

**Reset** brings back the middle click, and **Disable** turns the menu off. Select **Apply** to save.

With a mouse gesture, the menu only opens in empty space in a file list. With a keyboard gesture, the file list needs the keyboard, and the menu opens at the mouse pointer.

## Make it your own: Settings → Menu

Open **Settings → Menu** to arrange the menu. The **Menu structure** list on the left shows every item. Select one to change its details on the right.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-menu.webp">
  <img src="../images/light/settings-menu.webp" alt="Settings → Menu, with a folder shortcut selected and its details on the right" width="1156">
</picture>

### Add items

Select **Add** and choose what to add. A new item goes after the one you've selected, or inside it if it's a submenu.

| Item | What it is |
| --- | --- |
| **Folder** | A shortcut to a folder. Enter its **Folder path**, or browse for it. |
| **Submenu** | A group that opens to the side, with its own items. |
| **Separator** | A thin line between groups of items. |
| **Command** | A link to one command from **Settings → Commands**. Create the command there first. |
| **Favorites**, **Recent folders**, **Currently opened folders** | Lists that fill themselves in, as described above. |
| **Commands submenu** | All your enabled commands, in the order they have on the **Commands** page. |
| **Add / remove current favorite** | The item that adds or removes the folder you're in. |
| **Options** | Opens Pathbeam's Settings. |

A folder path can be a full path such as `D:\Projects`, use environment variables such as `%USERPROFILE%\Downloads`, or use these placeholders:

| Placeholder | Means |
| --- | --- |
| `{current_folder}` | The folder you opened the menu in. |
| `{parent_folder}` | The folder above it. |
| `{user_profile}` | Your user folder, such as `C:\Users\Sam`. |

For example, `{current_folder}\Backup` goes to the **Backup** folder inside whatever folder you're in.

### Change an item

- **Title** is the name shown in the menu. Leave **Add / remove current favorite** without your own title to keep it switching between **Add folder to favorites** and **Remove folder from favorites**.
- Clear **Show this item in the menu** to hide an item without deleting it.
- **Duplicate** makes a copy of the selected item, or of a whole submenu with everything in it.
- **Remove** deletes the item from the menu.
- **Restore defaults** puts back the menu Pathbeam started with.

A command you turn off on the **Commands** page disappears from the folder menu too.

### Move items around

Drag an item up or down. The other items make room to show where it will land.

- To put an item in a submenu, hold it over the submenu for a moment.
- To make a new submenu, hold one item over another. Both go into a new submenu, ready for you to name.
- While dragging, move sideways to choose whether the item lands inside a submenu or just after it.
- Press <kbd>Esc</kbd> to cancel a drag.

With the keyboard:

| Keys | What they do |
| --- | --- |
| <kbd>↑</kbd> <kbd>↓</kbd> | Select an item. |
| <kbd>→</kbd> <kbd>←</kbd> | Open or close a submenu. |
| <kbd>Alt</kbd>+<kbd>↑</kbd> <kbd>Alt</kbd>+<kbd>↓</kbd> | Move the selected item up or down. |
| <kbd>Alt</kbd>+<kbd>→</kbd> | Move it into the submenu just above it. |
| <kbd>Alt</kbd>+<kbd>←</kbd> | Move it out of its submenu. |

Select **Apply** to save your changes, or **Cancel** to throw them away. Changes show the next time you open the menu.

### Limits

| Limit | |
| --- | --- |
| Items in the whole menu | 200 |
| Submenus inside submenus | 8 levels |
| Entries in **Favorites** and **Currently opened folders** | 30 each |
| Entries in **Recent folders** | 15 |

If you hide or remove everything, the menu still shows **Options**, so you can always get back to Settings.

## Turn it off

- To turn the menu off everywhere, select **Disable** next to **Folder action menu** in **Settings → Shortcuts**.
- To turn off everything Pathbeam does in one place, use the switches under **Settings → General → Search where you work**: **File Explorer**, **Desktop** and **Standard Open, Save, and folder dialogs**.
- [Gaming mode](gaming-mode.md) pauses the folder menu while it's on.

★ [Pathbeam Pro](../pro/pathbeam-pro.md): the folder menu also opens in Directory Opus, Total Commander, XYplorer and Files, and their folders can show in **Recent folders** and **Currently opened folders**. See [File managers](../pro/file-managers.md).

---

[← Open and Save dialogs](open-save-dialogs.md) · [Contents](../README.md) · [Gaming mode →](gaming-mode.md)
