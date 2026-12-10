# What Pathbeam searches

Pathbeam keeps a list of the files and folders on your PC, called the index, so it can find them as fast as you type. This page shows how to choose what goes into it, what comes first, and what stays out.

Everything here is in **Settings → File Search → Index** and **Settings → File Search → Priorities**. Select **Apply** to save your changes.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-files-index.webp">
  <img src="../images/light/settings-files-index.webp" alt="Settings → File Search → Index, with a few search locations listed" width="1156">
</picture>

## What's searched to start with

When Pathbeam first starts, it searches:

- every drive that's connected at the time, such as `C:\`, `D:\` and a USB drive, and
- the apps in your Start menu. These are always included, so they don't appear in the list (**Start Menu apps included automatically**).

The first time, Pathbeam needs a while to read everything. You can search straight away; results fill in as it goes.

Some system folders, such as `C:\Windows` and `C:\Program Files`, are searched but placed lower in results. See [Priorities](#put-some-results-first-or-last) below.

## The Index tab

At the top, **Your search library** shows how many items Pathbeam knows about, such as **1,284,302 items in your library**, and whether it's ready: **Ready to search · live changes update automatically**.

Under **Search locations**, each folder or drive shows how many files and folders it has, and its state:

| State | Meaning |
| --- | --- |
| **Up to date** | Everything in it is in the index. |
| **Checking for changes** | Pathbeam is catching up with changes to it. |
| **Not indexed yet** | It hasn't been read yet. |
| **Unavailable · last reached** *date* | It can't be reached right now, for example a USB drive that's unplugged or a share that's offline. Its files stay in search as they were on that date. |
| **Unavailable · retries automatically** | It can't be reached and hasn't been read before. Pathbeam keeps trying. |

> [!TIP]
> Got a long list? Type in **Search this list** above it to find a location. <kbd>Esc</kbd> clears the box.

## Add a folder or drive

To add a folder:

1. Select **Add folder or network path**.
2. Choose the folder and confirm.
3. Select **Apply**. Pathbeam reads the new folder, and you can keep searching meanwhile.

To add a drive, select **Add drive** and choose it from the list. Drives that aren't ready, such as an empty card reader, are greyed out.

> [!NOTE]
> Drives you connect after Pathbeam's first start, such as a new USB drive, aren't added by themselves. Use **Add drive** to add them.

To stop searching a location, select it and select **Remove**. **Removing a location never deletes your files.**

A few things to know:

- If you add a folder that's already inside another location, it isn't read twice.
- Pathbeam doesn't follow symbolic links and junctions, the shortcuts that make one folder appear inside another, so nothing is listed twice.

## Cloud folders

Folders kept in sync by OneDrive, Dropbox and similar apps are ordinary folders on your PC, so they're searched like any other. If they're on a drive Pathbeam already searches, there's nothing to do.

Files that OneDrive keeps online only are found by name too, without being downloaded.

## Network locations

You can search shared folders on another computer or a NAS.

1. Select **Add folder or network path**.
2. Choose the shared folder, or type its address in the folder box, such as `\\nas\photos`. A mapped network drive such as `Z:\` works too.
3. Select **Apply**.

A network location shows when it was last read in full, such as **Last scanned today, 14:05**, **Last scanned yesterday, 09:30**, or a date.

While the share is connected and Pathbeam is running, changes to it show up straight away. A rescan reads the whole share again, to catch changes made while Pathbeam was closed or the share was offline.

<!-- screenshot: a network location in the Index tab, with Rescan now, the rescan schedule and the warning mark -->

### Rescan schedule

Each network location has a **Rescan now** button and a schedule:

| Choice | When the share is read again |
| --- | --- |
| **Rescan automatically** | Each time Pathbeam starts, and whenever the share comes back online. This is the default. |
| **Rescan daily** | Once a day. |
| **Rescan weekly** | Once a week. |
| **Rescan every…** | Every so many **minutes**, **hours** or **days**. The shortest is 15 minutes. |
| **Never rescan** | Only when you select **Rescan now**. |

A location is always read in full the first time, and again after you change which folders inside it are excluded.

**Rescan now** saves your Settings changes first, then reads the share straight away. If it's already being read, Pathbeam tells you so.

A new rescan never starts while the last one is still running. If a share takes longer to read than its schedule allows, Windows shows a **Rescan skipped** notification. Click it to open these settings and choose a longer time.

### Folders a rescan couldn't open

Sometimes a rescan can't open some folders on a share, usually because your account isn't allowed in. The rescan still finishes, and those folders keep what the index had before.

A warning mark (**!** in a circle) appears beside the location's state. Point at it to see which folders couldn't be read and why, such as **access denied** or **read error**. It lists the first 15, then how many more. The mark stays, even after a restart, until a rescan can read those folders again.

> [!NOTE]
> If a share needs you to sign in again, Windows asks when you open something on it. Pathbeam never sees your password.

## Leave a folder out

To keep a folder inside a location out of search, for example a huge backup folder on a drive you otherwise want searched:

1. On the **Index** tab, select **Exclude folder…**.
2. Choose the folder and confirm.
3. Select **Apply**.

This adds a **Do not index** rule for the folder. You'll find it, and can remove it later, on the **Priorities** tab.

Adding locations or leaving folders out updates the index. There's no need to rebuild it.

## Put some results first or last

On the **Priorities** tab, rules raise or lower whole folders, or names that follow a pattern.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-files-priorities.webp">
  <img src="../images/light/settings-files-priorities.webp" alt="Settings → File Search → Priorities with the default rules" width="1156">
</picture>

| Priority | What it does |
| --- | --- |
| **High** | Rises to the top of results. |
| **Normal** | Ranked as usual. |
| **Rarely used** | Moves down, below normal results. |
| **Do not index** | Left out of search entirely. |

When rules overlap, the most specific folder wins, so a **Normal** rule for `C:\Windows\Fonts` beats a **Rarely used** rule for `C:\Windows`. **Do not index** always wins.

To add a rule:

- **Add folder rule** asks for a folder and adds a **High** rule for it. Change its **Priority** in the list if you want another one.
- **Add pattern rule** adds a rule that matches names. Replace the example in **Folder path or pattern** with your own and choose its **Priority**.

Patterns are regular expressions matched against each file or folder name, wherever it is, and capital letters don't matter. For example:

| Pattern | Matches |
| --- | --- |
| `^node_modules$` | Folders named exactly `node_modules`. |
| `^~` | Names that start with `~`, such as temporary Office files. |
| `\.bak$` | Names that end in `.bak`. |

Folder rules can use environment variables, such as `%USERPROFILE%\Downloads`. **Remove** deletes the selected rule, and **Restore defaults** puts back Pathbeam's own rules.

### The rules Pathbeam starts with

| Priority | Folders and patterns |
| --- | --- |
| **Rarely used** | `%SystemRoot%` (Windows), `%ProgramW6432%` and `%ProgramFiles(x86)%` (Program Files), `%ProgramData%`, `%USERPROFILE%\AppData`, old Windows installations and update leftovers, and names starting with `.`, `~` or `$`, or named `node_modules`. |
| **Normal** | The Start menu and Windows' own folders in `%APPDATA%`, so recent items and app shortcuts rank normally. **Control Panel**, so its tasks show in search. |

**Control Panel** always stays in the list. To hide its tasks from search, set it to **Do not index**.

## Hidden and system files

**Hide system and hidden files from search results**, at the top of the **Priorities** tab, is on to start with. It keeps files and folders that Windows marks as hidden or system, and everything inside them, out of results.

Turn it off to find them too. Either way, a whole drive is never hidden just because Windows marks its top folder as system.

## How the index stays up to date

You don't need to do anything to keep the index current:

- While Pathbeam runs, it notices when files are added, renamed, moved or deleted, and updates search straight away.
- When Pathbeam starts, it catches up with whatever changed while it was closed. You'll see **Checking for changes since last time…** while it does, and you can search meanwhile.
- A drive or share that's away keeps its files in search, and Pathbeam picks it up again when it's back.

## Indexing progress

While Pathbeam is reading your locations, the top of the **Index** tab shows a progress bar and what it's doing, for example:

- **First run · building your search index…**
- **Checking for changes since last time…**
- **Rebuilding search index…**
- **125,000 items checked · location 2 of 4 · search stays available**

## Rebuild the index

If results seem out of date or files are missing, rebuild the index. Pathbeam forgets what it has and reads every location again.

You can rebuild from any of these:

- **Rebuild index** at the top of **Settings → File Search → Index**. It saves your Settings changes first.
- **Rebuild index** in the menu of Pathbeam's icon in the notification area.
- In search, type `>rebuild` and press <kbd>Enter</kbd>.

A rebuild takes about as long as the first run. Results come back as each location is read again.

## Related

- [Search inside files](../search/inside-files.md): the **Inside files** tab, for searching the text in your documents.
- [Recent and saved searches](../search/recent-and-saved.md): the **Saved searches** tab.
- [Apps, bookmarks and the web](../search/apps-bookmarks-web.md): the **Browser bookmarks** switch at the bottom of the **Index** tab.

---

[← Settings](settings.md) · [Contents](../README.md) · [Favorites →](favorites.md)
