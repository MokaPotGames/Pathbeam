# Open and Save dialogs

When an app asks you to open or save a file, Pathbeam helps you get the dialog to the right folder quickly. Find the folder in File Explorer, or search for it from the dialog itself.

## Quick switch: the dialog follows File Explorer

Say you're saving an attachment and the folder you want is already open in File Explorer.

1. With the app's **Save** dialog open, click over to File Explorer.
2. Go to the folder you want. Take your time: click around, open other folders and switch tabs. The dialog stays where it is while you look.
3. Click back on the dialog.
4. The dialog moves to the folder File Explorer last showed. Check the name and select **Save** yourself.

This works with **Open** and **Save** dialogs, with **Save As**, and with folder pickers such as **Select Folder**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/dialog-follow.webp">
  <img src="../images/light/dialog-follow.webp" alt="A Save dialog that has just moved to the folder shown in a File Explorer window beside it" width="1596">
</picture>

Some details:

- The dialog follows once, when you come back to it. If you then pick another folder in the dialog yourself, Pathbeam doesn't pull it back.
- With several File Explorer tabs, the dialog goes to the tab you were looking at. A tab you only clicked past on the way isn't used.
- Drives work too, such as `D:\`.
- If the dialog is still busy, Pathbeam tries again a moment later.
- Folder pickers move to the folder and stay open, so you can confirm it.

## What quick switch never does

Quick switch only changes the folder. It never clicks **Open** or **Save** for you, so nothing is opened, nothing is saved over, and no "replace the file?" question appears. Any name you've already typed in the **File name** box is kept, and the keyboard goes back to where it was.

## Ctrl+G: go to File Explorer's folder

To skip clicking over to File Explorer, press <kbd>Ctrl</kbd>+<kbd>G</kbd> in an **Open** or **Save** dialog. The dialog goes straight to the folder open in the File Explorer window you used last. Any name you've typed stays.

- It works whether or not **Dialogs follow your Explorer folder** is on, so you can turn that off and use the key instead.
- A File Explorer window opened before Pathbeam started counts too.
- With [Pathbeam Pro](../pro/file-managers.md), file managers that dialogs follow count as well.
- Change the key or turn it off in **Settings → Shortcuts**. Outside Open and Save dialogs, <kbd>Ctrl</kbd>+<kbd>G</kbd> does what it always did.

## Search from the dialog

You can also search right inside the dialog.

1. Click in the dialog's file list.
2. Start typing part of a name. The search panel opens with the dialog's folder first, then everywhere else Pathbeam searches.
3. Select a result and press <kbd>Enter</kbd>.
   - A **folder** takes the dialog there.
   - A **file** fills its full path into the **File name** box.
4. Select **Open** or **Save** in the dialog yourself.

Nothing is opened or saved until you confirm. If an app's dialog won't take the path, Pathbeam says so. Search for the item again, press <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> to copy its path, and paste it into the **File name** box yourself.

[Double-tap Ctrl](file-explorer.md#double-tap-ctrl-for-search-in-that-folder) and the [folder menu](folder-menu.md) work in dialogs too, so your favourite folders are a middle click away.

## Which dialogs work

| Dialog | What works |
| --- | --- |
| Standard **Open** and **Save** dialogs, in their modern and older styles | Quick switch, typing to search, and the folder menu. |
| Modern folder pickers | Quick switch, typing to search, and the folder menu. The picker stays open for you to confirm. |
| The older **Browse For Folder** window with a folder tree | Quick switch only. |

Apps that draw their own file dialogs, rather than using the Windows ones, aren't followed.

## Turn it on or off

Both switches are in **Settings → General**, and both start on:

| Switch | Section | What it controls |
| --- | --- | --- |
| **Standard Open, Save, and folder dialogs** | **Search where you work** | Everything Pathbeam does in file dialogs: quick switch, typing to search and the folder menu. |
| **Dialogs follow your Explorer folder** | **Typing and folder switching** | Quick switch alone. Turn it off to keep searching in dialogs without them following File Explorer. |

Select **Apply** to save your changes. [Gaming mode](gaming-mode.md) pauses quick switch while it's on.

## Apps running as administrator

Some apps run as administrator, such as installers and some admin tools. Windows doesn't let an ordinary app move their dialogs, so quick switch can't reach them while Pathbeam runs normally.

When you click File Explorer while such an app's file dialog is open, a notice appears in the bottom-right corner: **_App_ is running as administrator**. It doesn't take the keyboard from you, and it closes by itself after 20 seconds unless you point at it.

- **Restart as administrator** restarts Pathbeam with administrator rights, so quick switch works in those dialogs too.
- **Not now** closes the notice. It won't come back for that dialog.

Restarting this way turns on **Settings → General → Administrator apps → Run Pathbeam as administrator**. From then on, Windows asks for permission each time Pathbeam starts. If you say no, Pathbeam runs normally and lets you know. To go back, turn the switch off and select **Restart now**.

> [!NOTE]
> Even when Pathbeam runs as administrator, the files and apps you open from it start normally, without administrator rights. Only [commands](../customize/commands.md) you've set to run as administrator get them.

If dialogs still don't follow, see [Troubleshooting](../help/troubleshooting.md).

## Other file managers

★ [Pathbeam Pro](../pro/pathbeam-pro.md): dialogs can also follow Directory Opus, Total Commander, XYplorer, Files and WinSCP. Turn each one on in **Settings → Integration → Integrated apps**. See [File managers](../pro/file-managers.md).

---

[← Search in File Explorer](file-explorer.md) · [Contents](../README.md) · [The folder menu →](folder-menu.md)
