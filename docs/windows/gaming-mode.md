# Gaming mode

Gaming mode keeps Pathbeam out of your way while you play. It pauses Pathbeam's shortcuts and gestures, so a stray double-tap of <kbd>Ctrl</kbd> never pops up search in the middle of a game.

## Turn it on or off

There are two switches. You'll find them in **Settings → General → Gaming mode**, and in the menu of Pathbeam's icon in the notification area.

| Switch | In the tray menu | What it does | Starts |
| --- | --- | --- | --- |
| **Turn on gaming mode** | **Gaming mode** | Keeps gaming mode on until you turn it off. | Off |
| **Automatically turn on gaming mode for fullscreen apps** | **Automatic gaming mode** | Turns gaming mode on by itself while a fullscreen app is in front, and off again when you leave it. | On |

In Settings, select **Apply** to save your choice. In the tray menu, a click takes effect straight away.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/tray-menu.webp">
  <img src="../images/light/tray-menu.webp" alt="The tray menu with Gaming mode and Automatic gaming mode" width="243">
</picture>

## What pauses

While gaming mode is on:

- Your search shortcut (<kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Space</kbd> unless you've changed it) and the folder menu's shortcut stop working. The keys are released, so your game can use them.
- Double-tap gestures, such as double-tapping <kbd>Ctrl</kbd>, are ignored.
- Typing in a File Explorer folder no longer opens search.
- The [folder menu](folder-menu.md) doesn't open.
- [Open and Save dialogs](open-save-dialogs.md) don't follow File Explorer.
- Shortcuts you've given your own [commands](../customize/commands.md) wait.
- Reading text [inside files](../search/inside-files.md) waits, so it doesn't take time from your game.
- [AI assistants](../advanced/ai-assistants.md) can't open Pathbeam over your game or change its settings.

If search or the folder menu is open when gaming mode starts, it closes.

Everything comes back as soon as gaming mode ends.

> [!NOTE]
> If you've turned on **Open search with the Windows key** in **Settings → General**, the Windows key still opens search, on top of your game. Every other shortcut waits.

## What counts as fullscreen

Automatic gaming mode turns on when the app in front fills a whole monitor, edge to edge. That includes:

- games in fullscreen mode,
- games in borderless or "windowed fullscreen" mode,
- videos played fullscreen,
- presentations running as a slide show.

These don't count:

- ordinary maximised windows, which still show their title bar or the taskbar,
- the desktop and the taskbar,
- Pathbeam itself.

It turns off again when you switch to an app that isn't fullscreen, unless you've also turned gaming mode on by hand.

> [!TIP]
> Playing a game in a window? Automatic mode won't notice it. Turn on **Gaming mode** from the tray menu before you play, and turn it off afterwards.

## How to tell it's on

Gaming mode turns on and off quietly, without a notification. To check:

- Point at Pathbeam's icon in the notification area. Its tooltip reads **Pathbeam — gaming mode active**.
- Look under **Settings → General → Gaming mode**. It reads **Gaming mode active · global shortcuts and gestures paused** or **Gaming mode off · shortcuts and gestures available**.

## You can still reach Pathbeam

Gaming mode never locks you out. Pathbeam's icon in the notification area keeps working:

- Double-click it to open search.
- Right-click it for **Open Pathbeam**, **Settings**, the two gaming mode switches, and **Exit**.

If you've hidden the icon with **Hide the notification area icon**, start Pathbeam again the way you'd start any app, such as from the Start menu. The copy that's already running opens search.

---

[← The folder menu](folder-menu.md) · [Contents](../README.md) · [Settings →](../customize/settings.md)
