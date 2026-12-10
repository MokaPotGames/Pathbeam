# File managers

★ Pathbeam Pro. Pathbeam works with Directory Opus, Total Commander, XYplorer, Files and WinSCP much as it works with File Explorer: Open and Save dialogs follow them, the folder menu opens in them, and your search shortcut searches the folder they show.

## Turn a file manager on

1. Open **Settings → Integration**.
2. Under **Integrated apps ★**, turn on the switch beside your file manager.
3. Select **Apply**.

They're all off until you turn them on.

Without Pathbeam Pro, the page says **To use these apps, get Pathbeam Pro.** and the switches can't be turned on. **Get Pro** takes you to **Settings → About**: see [Pathbeam Pro](pathbeam-pro.md).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-integration-opus.webp">
  <img src="../images/light/settings-integration-opus.webp" alt="Settings → Integration → Integrated apps, with Directory Opus's options open" width="1156">
</picture>

## Choose what each one does

Each app's switch turns on everything Pathbeam does with it. Select the arrow beside the switch to turn each part on or off by itself:

| Option | What it does |
|---|---|
| **Open and Save dialogs follow it** | Go to a folder in the app, then click back on an open Open or Save dialog, and the dialog moves there, as it does after File Explorer. This needs **Dialogs follow your Explorer folder** on, in **Settings → General**. |
| **Its folders in “Currently opened folders”** | The folders open in the app are listed in the folder menu's **Currently opened folders**. |
| **Its folders in “Recent folders”** | Folders you visit in the app join the folder menu's **Recent folders**. |
| **Open search (Double-tap Ctrl)** | Your search shortcut, pressed in the app's window, searches the folder it shows. Choose a folder in the results and the app goes there. |
| **Open the folder menu (Middle mouse)** | Your folder menu gesture opens the folder menu in the app's file lists, for the folder they show. |

The words in brackets show your own shortcuts, as set in **Settings → Shortcuts**.

When only some parts are on, the switch shows in between and the row says how many are on, such as **3 of 5 on**. Selecting the switch then turns everything on.

> [!NOTE]
> Typing in a folder to search it works in File Explorer only. In other file managers, use your search shortcut instead.

## The folder menu in a file manager

Middle-click an empty spot in the app's file list to open the [folder menu](../windows/folder-menu.md) for the folder it shows, with your favorites, recent folders, currently opened folders and commands. Choosing a folder takes the app there.

- With two panes, the menu is for the pane you click in. Pathbeam makes that pane the active one first.
- Aim at empty space in the file list, not at a file. (Directory Opus is different: see [Each app's quirks](#each-apps-quirks).)
- If your folder menu shortcut is a key rather than a mouse gesture, it opens the menu anywhere in the app's window.

## Open folders in your file manager

Folders you open from Pathbeam open in File Explorer, even when another app has taken over opening folders in Windows. To open them in your file manager instead:

1. Open **Settings → Integration**.
2. At the top of **Integrated apps**, choose your file manager in **Open folders in**.
3. Select **Apply**.

**Open folders in** lists the file managers on this PC. Folders you open from search or the folder menu then open in that app: in a new tab where it can, brought to the front, and the app starts if it isn't running.

- Choosing an app turns that app on. Turning the app off later goes back to File Explorer.
- Below the choice, a reminder says that typing in a folder to search it works in File Explorer only.
- Without Pathbeam Pro, **Open folders in** shows File Explorer, greyed out.

## WinSCP

With WinSCP on, its **Open directory** dialog follows your folder, as Open and Save dialogs do.

1. In WinSCP, with a local panel active, press <kbd>Ctrl</kbd>+<kbd>O</kbd> to open the Open directory dialog.
2. Go to a folder in File Explorer.
3. Click back on the dialog. Pathbeam fills in that folder, and the dialog stays open.
4. Select **OK** to open the folder in WinSCP.

- It only works for a local panel. The dialog for a server panel is left alone, since a Windows folder can't stand in for a folder on a server.
- WinSCP's switch needs **Dialogs follow your Explorer folder** on, in **Settings → General**. It works even with **Standard Open, Save, and folder dialogs** turned off.
- [Gaming mode](../windows/gaming-mode.md) pauses it.

## Search tags given in Files

If you tag things in Files, Pathbeam can find them with `tag:`, together with its own tags. Type `tag:work` to find what's tagged work in either.

- It's on unless you turn it off: **Search its tags**, under the arrow beside Files.
- `tag:` lists your tags to choose from, Files' included.
- Pathbeam only reads Files' tags. It never changes them, and tags you give in Pathbeam stay in Pathbeam.
- A tag you give in Files shows up in Pathbeam a moment later. Pathbeam also looks over all your files for Files' tags once a day, in the background (about a minute per million files).
- It only runs on a PC where Files is installed.

See [Tags and colours](../search/tags-and-colours.md).

## Each app's quirks

| App | Good to know |
|---|---|
| Directory Opus | Its file lists don't tell other programs where their files are, so the folder menu opens anywhere in a list, even over a folder. There, it takes the place of Opus's own middle-click, which opens a folder in a new tab. It doesn't open on the column headings. If Opus has taken over opening folders in Windows, Pathbeam still opens folders in File Explorer unless you choose Opus in **Open folders in**. |
| Total Commander | Works with both the 32-bit and 64-bit versions. The folder menu opens on a panel's empty space, below its last file; a middle-click on a file is left to Total Commander. Folders open in a new tab of the copy that's running, or start Total Commander. |
| XYplorer | The folder menu opens on a list's empty space; a middle-click on a file is left to XYplorer. Folders open in a new tab, or start XYplorer at that folder. |
| Files | The folder menu opens on empty space in the file list, not on an item. Folders open in Files' window, brought to the front; if Files isn't running, it starts and then goes to the folder. Files' tags can be searched (see above). |
| WinSCP | Only its Open directory dialog, and only for local panels. It isn't offered in **Open folders in**. |

## Try it in the welcome tour

Without Pathbeam Pro, the welcome tour lets you try your file manager on the tour's practice folder: a Save dialog following it, searching inside it, and the folder menu in it. The tour includes these steps when Directory Opus, Total Commander, XYplorer or Files is on your PC.

To take the tour again, open **Settings → About** and select **Take the tour** under **Welcome tour**.

## If it doesn't work

- **The app runs as administrator.** Windows doesn't let a normal program reach an app running as administrator. Turn on **Run Pathbeam as administrator** in **Settings → General**. See [Troubleshooting](../help/troubleshooting.md#typing-or-the-folder-menu-doesnt-work-in-an-app).
- **Gaming mode is on.** It pauses dialogs following your folders, the folder menu and your search shortcut. See [Gaming mode](../windows/gaming-mode.md).
- **Dialogs don't follow.** Check that **Dialogs follow your Explorer folder** is on in **Settings → General**, and **Open and Save dialogs follow it** under the app's arrow.

---

[← Pathbeam Pro](pathbeam-pro.md) · [Contents](../README.md) · [Game engines →](game-engines.md)
