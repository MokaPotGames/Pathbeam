# Troubleshooting

Fixes for the problems people run into most. If yours isn't here, see [Report a bug](#report-a-bug) at the end.

## The shortcut doesn't open search

First, check that Pathbeam is running: its icon should be in the notification area. If it isn't, open Pathbeam from Start. To have it start every time, turn on **Start Pathbeam when you sign in** in **Settings → General**.

> [!NOTE]
> If you turned on **Hide the notification area icon**, there's no icon to look for. Opening Pathbeam from Start then opens search.

Then check these:

- **Another app uses the shortcut.** If Windows or another app already has <kbd>Ctrl</kbd>+<kbd>Alt</kbd>+<kbd>Space</kbd>, Pathbeam says it's **unavailable in Windows or used by another app**. Choose another:
  1. Open **Settings → Shortcuts**.
  2. Click the binding beside **Open launcher · global**, then press the keys you want.
  3. Select **Apply**.

  The double tap of <kbd>Ctrl</kbd> is **Open search · global**, under **Advanced gestures** on the same page. See [Keyboard shortcuts](../getting-started/keyboard-shortcuts.md).
- **Gaming mode is on.** Gaming mode lets go of Pathbeam's shortcuts and gestures. It turns on by itself while an app fills the screen, such as a game, a fullscreen video or a presentation, and off again when it leaves fullscreen. Point at Pathbeam's icon: it says **Pathbeam — gaming mode active**. Turn it off from the icon's menu (**Gaming mode**, **Automatic gaming mode**) or in **Settings → General → Gaming mode**. See [Gaming mode](../windows/gaming-mode.md).
- **The Windows key opens Start.** If you turned on **Open search with the Windows key**:
  - While an app running as administrator, such as Task Manager, is in front, Windows keeps the Windows key from Pathbeam. A notice in the corner names the app, with **Restart as administrator**, **Not now** and **Don't show again** (until Pathbeam restarts). Your search shortcut still works there.
  - <kbd>Win</kbd>+<kbd>S</kbd> and <kbd>Win</kbd>+<kbd>Q</kbd> open Windows' own search, as they always do.

## Typing or the folder menu doesn't work in an app

### The app runs as administrator

Windows doesn't let a normal program reach the windows of an app running as administrator. So in that app, typing to search, the folder menu, and dialogs following File Explorer don't work. When you click File Explorer while such an app's file dialog is open, a notice in the corner names the app: **… is running as administrator**.

To work with it, run Pathbeam as administrator too:

1. Select **Restart as administrator** on the notice, or turn on **Run Pathbeam as administrator** in **Settings → General**, under **Administrator apps**.
2. Allow Windows' permission prompt.

<!-- screenshot: the "… is running as administrator" notice -->

Windows then asks for permission each time Pathbeam starts. If you say no, Pathbeam keeps running normally. Files, folders, apps and commands you open from Pathbeam still open normally, not as administrator, unless a command is set to run as administrator. To go back, turn the switch off and select **Restart now**.

### Other things to check

- **Where Pathbeam works.** In **Settings → General**, under **Search where you work**, check **File Explorer**, **Standard Open, Save, and folder dialogs** and **Desktop**. Typing also needs **Type in a file list to search**, under **Typing and folder switching**.
- **Click in the file list first.** Typing in an address bar, a search box or a name you're renaming stays with Windows.
- **Aim at empty space.** The folder menu opens with a middle-click on empty space in the file list, not on a file, a column heading or a scroll bar. If you set a key for it in **Settings → Shortcuts** (**Folder action menu**), the file list needs the keyboard focus.
- **Gaming mode** pauses typing to search and the folder menu.
- **Other file managers.** Typing in a folder to search it works in File Explorer only. The folder menu also works in Directory Opus, Total Commander, XYplorer and Files, with ★ Pathbeam Pro: see [File managers](../pro/file-managers.md).
- **The app's own dialogs.** Pathbeam works with Windows' standard Open, Save and folder dialogs. A dialog an app draws itself isn't supported. The older tree-style **Browse for Folder** dialog follows File Explorer, but has no folder menu.

See [Search in File Explorer](../windows/file-explorer.md) and [The folder menu](../windows/folder-menu.md).

## A dialog doesn't follow File Explorer

With an Open or Save dialog open, go to the folder you want in File Explorer, then click back on the dialog. It moves to the folder File Explorer last showed. Nothing moves while you're still in File Explorer.

If it stays where it is:

- **Check the switches.** **Dialogs follow your Explorer folder** and **Standard Open, Save, and folder dialogs** must be on, in **Settings → General**.
- **Click back on the dialog.** It follows once you come back to it and your click has finished.
- **Let File Explorer settle.** Only a folder File Explorer showed for a moment counts, so a tab you clicked straight past isn't used.
- **You moved the dialog yourself.** Once you go somewhere else in the dialog, it stays there.
- **File Explorer wasn't showing a folder.** Places such as This PC have no folder for the dialog to go to.
- **Gaming mode is on.** It pauses dialogs following File Explorer.
- **The app runs as administrator.** See [above](#the-app-runs-as-administrator).
- **It's the app's own dialog,** not Windows' standard one. Those aren't supported.

Folder pickers move too, but stay open for you to confirm. See [Open and Save dialogs](../windows/open-save-dialogs.md).

## Files are missing from results

- **The first index isn't finished.** On the first run, Pathbeam reads all your drives, which takes a while. Search says **Building your library… Results will appear as locations are scanned.**, and **Settings → File Search → Index** shows how far it has got.
- **It isn't in your search locations.** Open **Settings → File Search → Index**. Pathbeam starts with every drive that was ready when it first ran, so add a drive you've connected since with **Add drive**, or a folder or network share with **Add folder or network path**. Each location shows how many files and folders it holds, and whether it's **Up to date**, **Checking for changes** or **Unavailable**.
- **A priority rule leaves it out.** On the **Priorities** tab, **Do not index** leaves a folder or name pattern out entirely, and **Rarely used** moves its files down the results.
- **It's hidden or a system file.** **Hide system and hidden files from search results**, on the **Priorities** tab, is on unless you turn it off.
- **It's behind a link.** Pathbeam doesn't follow symbolic links, junctions or mount points. Search for the files where they really are.
- **A tab or filter narrows the search.** In enlarged search, check that **All** is the tab chosen, and look for a filter in what you typed.
- **Your words were read as a sentence.** If the bar under the search box describes a search you didn't mean, select **Search the words instead**.
- **A network location is out of date.** Select **Rescan now** beside it in **Settings → File Search → Index**.

If none of that helps, rebuild the index. Select **Rebuild index** in **Settings → File Search → Index**, or choose **Rebuild index** from Pathbeam's icon in the notification area, or type `rebuild` in search. Pathbeam reads all your locations again from scratch, which can take several minutes on a big drive.

See [What Pathbeam searches](../customize/search-locations.md).

## Plain-language search is slow

A small AI model on your PC reads searches of two or more words. While it reads, the search box shines. If it takes more than about a third of a second, results for your words show meanwhile, and its search replaces them when it's done. If it takes more than 4 seconds, Pathbeam searches your words as typed.

- **Choose where the model runs.** Open **Settings → AI** and look at **Run the model on**. Each choice shows how much memory it takes and how long a sentence takes on your PC.
  - **Processor (CPU)** is recommended. It already keeps up with typing on most PCs: about 0.12 seconds a sentence on an 8-core desktop.
  - **Graphics card (GPU)** is about three times faster, on NVIDIA, AMD or Intel graphics, and uses about 0.4 GB of graphics memory. A card that can't run the model leaves it on the processor.
- **The first sentence.** The model starts as search opens, in about half a second, and stops 30 seconds after search closes. The first time after installing, or on a slow PC, it can take a few seconds to start. The first sentence after switching to the graphics card can also take a few seconds, once.
- **Turn it off.** Turn off **Read plain-language searches** in **Settings → AI**. Pathbeam then searches what you type as typed, and the model never starts.

See [Search in plain language](../search/plain-language.md).

## Inside files seems incomplete

- **It may be off.** It's on for new installs, but stays off if you turned it off before. Turn on **Read inside files** in **Settings → File Search → Inside files**.
- **It only reads the folders you choose.** Look at **Folders read** on the same tab: Documents, Desktop, Downloads, Pictures, Videos and Music to start with. Use **Add folder** for more.
- **It's still reading.** Pathbeam reads in the background at the lowest priority, so it can take a while. The tab shows **Reading … of … files…**, then **Up to date** when it's done. Pictures come last. It looks for new and changed files every ten minutes, and pauses in gaming mode.
- **The file type isn't read.** Pathbeam reads:
  - text and code files, up to 8 MB;
  - Word, Excel and PowerPoint (`.docx`, `.xlsx`, `.pptx`), OpenDocument and PDF files, up to 100 MB. Older `.doc`, `.xls` and `.ppt` files aren't read;
  - text in pictures, up to 40 MB, with **Read text in pictures** on;
  - the details of pictures, videos and music, such as their size, length, author and title.

  In very long files, it reads about the first million characters.
- **Text in pictures needs Windows' text recognition** for your languages. If it's missing, Settings says so. Add it in Windows **Settings → Time & language → Language & region → Language options**.
- **Some files are skipped on purpose:** hidden and system files, files that are only in the cloud (reading them would download them), and folders such as `node_modules`, `.git`, `obj`, `__pycache__`, `.venv` and AppData.

To start afresh, select **Forget what was read**. See [Search inside files](../search/inside-files.md).

## A theme's font is missing

Shared themes name their font but never include it. When a theme uses a font that isn't installed on your PC, **Settings → Appearance → Custom** lists it as *font name* **(not installed)**, and Windows' own font shows instead.

1. Install the font in Windows.
2. In **Settings → Appearance → Custom**, select **Reload fonts** beside the font list.

Pathbeam usually notices a newly installed font by itself, without a restart. See [Themes](../customize/themes.md).

## Problem reports

If Pathbeam closes unexpectedly, it saves a plain-text report on your PC, in `%LOCALAPPDATA%\Pathbeam\crashes`. It keeps the newest ten. Nothing is sent unless you choose to send it.

The next time Pathbeam starts, a notification says **Pathbeam closed unexpectedly**. Click it, or open **Settings → About → Problem reports**:

- **Show** selects the report in File Explorer, so you can read it.
- **Email report** opens your email app with a message to support@pathbeam.app that holds the report, and selects the report file in File Explorer in case you'd like to attach it. Without an email app, Pathbeam copies the address for you.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-about.webp">
  <img src="../images/light/settings-about.webp" alt="Settings → About → Problem reports, with a report" width="1156">
</picture>

> [!IMPORTANT]
> A report can include file and folder names from your PC. Read it with **Show** before you send it or paste it anywhere.

For anything else, **Contact the developer** on the same page opens an email to support@pathbeam.app.

## Report a bug

1. Check that you have the [latest version](https://github.com/MokaPotGames/Pathbeam/releases/latest). **Settings → About** shows yours.
2. Search the [existing issues](https://github.com/MokaPotGames/Pathbeam/issues?q=is%3Aissue), in case someone has reported it already.
3. [Open an issue](https://github.com/MokaPotGames/Pathbeam/issues/new/choose) and choose **Bug report**. There are also forms for feature requests, translations and questions.
4. Say what happened, how to make it happen again, your Pathbeam version and Windows version, and paste the problem report if there is one.

Issues are public, so don't post anything private. For licences, payments, or anything you'd rather not share in public, email support@pathbeam.app. To report a security problem, email the same address with "Security" in the subject.

---

[← FAQ](faq.md) · [Contents](../README.md) · [Privacy and your data →](privacy.md)
