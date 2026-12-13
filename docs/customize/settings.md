# Settings

Settings is where you change how Pathbeam looks, what it searches and how it fits into Windows. This page is a map of it, with links to the pages that explain each part in detail.

## Open Settings

- Right-click Pathbeam's icon in the notification area and choose **Settings**.
- In enlarged search, select **Settings**.
- Type `settings` in search and press <kbd>Enter</kbd>.
- In the [folder menu](../windows/folder-menu.md), choose **Options**.
- In the Explorer panel, select **Settings**.

Settings opens in its own window, with its own taskbar button. Search and Pathbeam's shortcuts keep working while it's open.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-general.webp">
  <img src="../images/light/settings-general.webp" alt="The Settings window on the General page, with the sidebar and Find a setting" width="1156">
</picture>

## The pages

The sidebar lists the pages. **File Search** to **AI** are grouped under **Search**, and **Menu** and **Integration** under **Explorer**.

| Page | What's on it | More |
|---|---|---|
| **General** | Language, where search opens, the Windows key, where Pathbeam works in Windows, administrator apps, gaming mode, the notification area icon, quitting, and starting at sign-in | [Below](#general) |
| **Appearance** | Themes, the glass backdrop, animations, and the Theme editor for your own themes. The Pearl, Ocean, Rose, Midnight and Custom themes are [★ Pathbeam Pro](../pro/pathbeam-pro.md). | [Themes](themes.md) |
| **Shortcuts** | Every shortcut and gesture | [Keyboard shortcuts](../getting-started/keyboard-shortcuts.md) |
| **File Search** | Tabs for **Index** (the places Pathbeam searches, and browser bookmarks), **Priorities**, **Saved searches** and **Inside files** | [What Pathbeam searches](search-locations.md), [Search inside files](../search/inside-files.md), [Recent and saved searches](../search/recent-and-saved.md) |
| **Filters** | Tabs for **Your filters**, **Kinds of file** and **All filters** | [Filters and search syntax](../search/filters.md) |
| **Favorites** | Files, folders and apps you've pinned | [Favorites](favorites.md) |
| **Tags** | Your tags, and everything you've tagged | [Tags and colours](../search/tags-and-colours.md) |
| **Commands** | Built-in commands and your own | [Custom commands](commands.md) |
| **Web Search** | Keywords that search a website, such as `g` for Google | [Web search providers](web-search.md) |
| **AI** | Plain-language searches, where the AI model runs, AI assistants, and which apps may connect | [Search in plain language](../search/plain-language.md), [AI assistants (MCP)](../advanced/ai-assistants.md) |
| **Menu** | What the folder menu shows, and in what order | [The folder menu](../windows/folder-menu.md) |
| **Integration** | **Integrated apps**, such as Directory Opus, Total Commander, XYplorer, Files and WinSCP, and **Game engines**: Unity, Godot and Unreal Engine. Both are [★ Pathbeam Pro](../pro/pathbeam-pro.md). | [File managers](../pro/file-managers.md), [Game engines](../pro/game-engines.md) |
| **About** | Your version, updates, Pathbeam Pro, the welcome tour, problem reports, privacy and credits | [Install, update and uninstall](../getting-started/install.md#update-pathbeam), [Pathbeam Pro](../pro/pathbeam-pro.md), [Troubleshooting](../help/troubleshooting.md), [Privacy and your data](../help/privacy.md) |

## Find a setting

Type in **Find a setting** at the top of the sidebar, or press <kbd>Ctrl</kbd>+<kbd>F</kbd>. The settings that match, from every page, show in place of the page, grouped by page. They work right there: typing `dark` shows the themes to choose from, and `ai` shows the AI page's switches.

- Each word you type matches the start of a word in a setting's page, section, name or description.
- Lists such as **Commands** and **Priorities** show as a link with **Open**, which takes you to them.
- The sidebar shows only the pages with matches. Choosing one ends the search there.
- Press <kbd>Enter</kbd> or <kbd>↓</kbd> to go to the first setting, and <kbd>Esc</kbd> to end the search.
- Accents don't matter, and Japanese, Korean and Chinese words are found anywhere in a phrase.

Long lists, such as your favourites and commands, have their own **Search this list** box.

> [!TIP]
> A **?** beside a setting explains it. Point at it or click it to see a short demo of what the setting does.

## Apply, Done and Cancel

Changes you make aren't saved straight away. The bottom of the window says "Changes are saved when you apply."

| Button | What it does |
|---|---|
| **Apply** | Saves your changes and keeps Settings open. |
| **Done** | Saves your changes and closes Settings. |
| **Cancel** | Closes Settings and throws away the changes you made since you last applied. Closing the window does the same. |

A theme you choose shows throughout Pathbeam as a preview straight away, and goes back if you cancel.

If a change can't be saved, a message at the top says why ("Changes weren't saved"), opens the page with the problem, and highlights the field to fix. Nothing is saved until it's fixed.

A few buttons act at once, outside Apply and Cancel: **Quit**, **Rebuild index** (which saves your other changes first), and activating or removing Pathbeam Pro.

## General

### Language

**Display language** chooses the language of Pathbeam's menus, settings and messages, or **Windows default** to follow Windows. See [Languages](languages.md).

### Search window

| Setting | What it does |
|---|---|
| **Open search on** | Which screen search opens on: **Screen with the mouse pointer** (the default), **Screen with the active window**, **Main screen**, or one particular screen. A screen that isn't connected opens search on the main screen. |
| **Open search with the Windows key** | Off at first. When on, the Windows key pressed on its own opens Pathbeam instead of Start. Shortcuts with it, such as <kbd>Win</kbd>+<kbd>E</kbd>, still work, and the Start button on the taskbar still opens Start. |

### Search where you work

Choose where Pathbeam is available in Windows: **File Explorer**, **Standard Open, Save, and folder dialogs**, and the **Desktop**. Each is on at first. See [Search in File Explorer](../windows/file-explorer.md), [Open and Save dialogs](../windows/open-save-dialogs.md) and [The folder menu](../windows/folder-menu.md).

### Typing and folder switching

| Setting | What it does |
|---|---|
| **Type in a file list to search** | Start searching by typing in a file list. On at first. |
| **Dialogs follow your Explorer folder** | When you go back to an open Open or Save dialog, it moves to the folder you were looking at in File Explorer. On at first. |

### Administrator apps

Some apps run as administrator. While Pathbeam runs normally, Windows doesn't let it switch those apps' dialogs, or see the Windows key while one of them is in front. **Run Pathbeam as administrator** fixes that.

- Turning it on saves your settings and restarts Pathbeam, once Windows gives permission. Windows then asks each time Pathbeam starts, including when you sign in. If you say no, Pathbeam runs normally.
- Files, folders, apps and commands you open from Pathbeam still open normally, not as administrator, unless a command is set to run as administrator. Windows actions on a result in the Explorer panel do run as administrator.
- Turning it off takes effect when Pathbeam restarts. **Restart now** does that straight away.

When you meet such an app, Pathbeam may offer this itself, with **Restart as administrator**.

### Gaming mode

**Turn on gaming mode** pauses Pathbeam's shortcuts and gestures while you play. **Automatically turn on gaming mode for fullscreen apps** does it for you whenever an app fills the screen, and is on at first. A line below says whether gaming mode is on now. Both are in the notification area icon's menu too. See [Gaming mode](../windows/gaming-mode.md).

### Background

| Setting | What it does |
|---|---|
| **Hide the notification area icon** | Off at first. Hides Pathbeam's icon. Search still opens with your shortcut, and opening Pathbeam from Start opens search too. To reach Settings, type `settings` in search. |
| **Quit Pathbeam** | **Quit** closes Pathbeam completely, including search and its shortcuts. Changes you haven't applied are discarded. Open Pathbeam from Start to run it again. |

### Startup

| Setting | What it does |
|---|---|
| **Start Pathbeam when you sign in** | Starts Pathbeam quietly in the notification area when you sign in to Windows. |
| **Install Pathbeam** | Shown only when Pathbeam is running from a download that isn't installed. **Install…** installs it. |
| **Uninstall Pathbeam** | **Uninstall…** removes Pathbeam, keeping your settings, tags and license unless you choose otherwise. |

See [Install, update and uninstall](../getting-started/install.md).

---

[← Gaming mode](../windows/gaming-mode.md) · [Contents](../README.md) · [What Pathbeam searches →](search-locations.md)
