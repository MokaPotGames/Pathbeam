# AI assistants (MCP)

AI assistants that support the Model Context Protocol (MCP) can find things on your PC with Pathbeam, open Pathbeam's search for you, and, if you agree, change its settings and make themes. It's off until you turn it on.

## Turn it on

1. Open **Settings → AI**.
2. Under **AI assistants**, turn on **Let AI assistants search with Pathbeam**. It's off to start with.
3. Add Pathbeam to your assistant app: see [Add Pathbeam to your assistant](#add-pathbeam-to-your-assistant).
4. Select **Apply** or **Done**.
5. Restart the assistant app.

> [!IMPORTANT]
> Pathbeam needs to be running, even if it's only in the notification area. The assistant starts a small helper, `Pathbeam.exe --mcp`, which asks the running Pathbeam for answers. If Pathbeam isn't running, or the switch is off, the assistant is told that Pathbeam isn't answering, and to check both.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-ai-assistants.webp">
  <img src="../images/light/settings-ai-assistants.webp" alt="Settings → AI, with the two assistant switches and the list of apps" width="1156">
</picture>

## Add Pathbeam to your assistant

Below the switches, Pathbeam lists the apps on this PC that use MCP. It finds them by the settings they keep, so an app shows once it has been used on this PC.

| App, as Pathbeam lists it | Good to know |
|---|---|
| Claude | The Microsoft Store version too. |
| Claude Code | Listed when its `claude` command is found. |
| ChatGPT and Codex | One row: the two share their MCP settings. |
| Cursor | |
| VS Code | |
| VS Code Insiders | |
| Windsurf | |
| Gemini CLI | |
| Pi | |
| LM Studio | |
| Cline | Reload VS Code afterwards. |

Each row says whether that app starts this Pathbeam, with a button:

| Button | What it does |
|---|---|
| **Add** | Puts Pathbeam in the app's MCP settings. It also turns on **Let AI assistants search with Pathbeam**. Select **Apply** or **Done** to start answering. |
| **Add to all** | Adds Pathbeam to every app in the list. |
| **Update** | Shows when the row says "Added, but it starts Pathbeam from another folder", for example after you moved Pathbeam.exe. It points the app at this Pathbeam. |
| **Remove** | Takes Pathbeam out of the app. |

After **Add** or **Remove**, the row says how to restart that app, such as "Quit Claude from the notification area and start it again." Assistant apps only notice the change after a restart.

Pathbeam is careful with other apps' settings files:

- It changes only its own `pathbeam` entry and keeps everything else in the file.
- The first time, it keeps a copy of the original file beside it, ending in `.pathbeam-backup`.
- It leaves a file alone if it has comments, isn't valid, or already has a Pathbeam entry you wrote by hand. The row says why, and you can use **Copy assistant setup** instead.
- Claude Code is changed through its own `claude mcp` command.

When Pathbeam installs or updates itself, apps that started an earlier copy are pointed at the installed one. Uninstalling Pathbeam takes it out of them.

## Other apps: Copy assistant setup

For an app that isn't listed:

1. Select **Copy assistant setup**.
2. Paste it into the app's MCP settings. If the file already has an `mcpServers` section, add only the `pathbeam` entry inside it.
3. Restart the app.

The copied text looks like this, with the real place of your Pathbeam.exe:

```json
{
  "mcpServers": {
    "pathbeam": {
      "command": "C:\\Users\\you\\AppData\\Local\\Programs\\Pathbeam\\Pathbeam.exe",
      "args": [
        "--mcp"
      ]
    }
  }
}
```

Some apps lay out their MCP settings differently, or take a command instead. Whatever the layout, an app needs the same two things: the program, `Pathbeam.exe`, and its argument, `--mcp`.

## What assistants can do

Ask your assistant in your own words, and it chooses what to use. Assistant apps usually show the tool's name, or its title, when they use one.

| Tool | What it does | Needs |
|---|---|---|
| `search_files` (Search files) | Finds files, folders, apps and browser bookmarks, ranked as in Pathbeam's own search. It can use your [filters](../search/filters.md), such as dates, sizes and kinds of file. The assistant gets each match's name, kind, location and date. | **Let AI assistants search with Pathbeam** |
| `show_in_pathbeam` (Show in Pathbeam) | Opens Pathbeam's search with a search filled in, so you can look through the results and open one yourself. It won't open over a game in [gaming mode](../windows/gaming-mode.md). | **Let AI assistants search with Pathbeam** |
| `get_settings` (Read Pathbeam's settings) | Reads your Pathbeam settings. | **Let AI assistants change settings** |
| `change_settings` (Change Pathbeam's settings) | Asks to change settings. You're asked first. | **Let AI assistants change settings** |
| `list_filters`, `save_filter`, `remove_filter` | List every filter search understands, and add, change or remove [your own filters](../search/filters.md). You're asked first before any change. | **Let AI assistants change settings** |
| `get_themes` (Read Pathbeam's themes) | Reads how themes are made, which theme you use, and what's in My themes. | **Let AI assistants change settings** |
| `preview_theme` (Preview a theme) | Draws pictures of a theme on Pathbeam's windows, search with results, quick actions and the folder menu, so the assistant can see it before it saves. They show made-up files, never yours or your screen. Nothing changes and you're not asked. | **Let AI assistants change settings** |
| `save_theme` (Save a theme) | Makes or changes a theme and opens it in Settings for you to look at. See [Themes made by an assistant](#themes-made-by-an-assistant). | **Let AI assistants change settings** |

Pathbeam answers assistants in English, whatever language its menus use. Your assistant can still talk to you in yours.

### Things to ask

- "Find my passport scan."
- "Where are the PDF invoices I got last month?"
- "Which videos in my Downloads folder are over 1 GB?"
- "Show me last week's photos in Pathbeam so I can pick one."
- "Switch Pathbeam to the Dark theme."
- "Make a Pathbeam filter called work: for PDF and Word files in my Clients folder."
- "Add a Pathbeam command that opens my notes folder."
- "Make me a Pathbeam theme: deep green with gold accents and round corners."
- "Use rain.mp4 from my Videos folder as the background of that theme."

## Choose which apps can use Pathbeam

The first time an app connects, Pathbeam asks you first: "*App* wants to use Pathbeam". The window says what the app could do, and which program it is.

| You choose | What happens |
|---|---|
| **Allow** | The app can use Pathbeam, within the switches in **Settings → AI**. |
| **Don't allow** | The app gets nothing from Pathbeam. |

- Pathbeam remembers your answer, even when the app updates. If an app asks several things at once, you're asked once.
- **Settings → AI → Connected apps** lists every app that has connected, and when it last did. Switch one off to stop it, or select **Forget** to be asked about it again next time.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-ai-connected.webp">
  <img src="../images/light/settings-ai-connected.webp" alt="Settings → AI → Connected apps, with Claude and Codex allowed and Cursor switched off" width="1156">
</picture>

## You're asked before anything changes

When an assistant asks to change a setting, or to add, change or remove a filter, Pathbeam first checks the change by the same rules as Settings. If something's wrong, it explains to the assistant without bothering you. Then a window opens:

- Its title says which assistant is asking: "*Assistant* wants to change Pathbeam's settings", with the assistant's reason below.
- **Changes** lists each one: the old value crossed out beside the new one, or what's added, removed or changed in a list.
- "Nothing changes unless you choose Apply."

| You choose | What happens |
|---|---|
| **Apply** | The change is made, just as **Apply** in Settings would make it. |
| **Don't apply** | Nothing changes. So does <kbd>Esc</kbd>, closing the window, or not answering within two minutes. |

- The keyboard starts on **Don't apply**, so pressing <kbd>Enter</kbd> never applies a change by accident.
- The assistant is told what you chose. After **Don't apply**, it's asked not to ask again unless you say so.
- Pathbeam doesn't ask while Settings is open, in gaming mode, or while another question is waiting for you. The assistant is told why, so it can try again later.

Assistants can ask to change the theme, glass, animations, the language, shortcuts, commands, web searches, the folder menu, filters, priorities, saved searches, search locations, the folders read inside, favorites and the integration switches. They can't change how often you open things, administrator mode, or the two AI assistant switches. A Pro theme or integration needs [Pathbeam Pro](../pro/pathbeam-pro.md).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/assistant-change.webp">
  <img src="../images/light/assistant-change.webp" alt="The window where an assistant asks to change a setting, with Apply and Don't apply" width="520">
</picture>

### Let AI assistants change settings

**Settings → AI → Let AI assistants change settings** sits under the first switch. It's on to start with, and you can change it while **Let AI assistants search with Pathbeam** is on. "They can read Pathbeam's settings and ask to change them, such as the theme, shortcuts, commands or the folder menu. Pathbeam shows you each change and applies it only if you agree."

Turn it off to keep assistants to searching. They then can't read your settings, filters or themes, ask for changes, or preview or save themes.

## Themes made by an assistant

Describe the theme you'd like, and the assistant can make it: everything the [Theme editor](../customize/themes.md#-the-theme-editor) has, from colours and fonts to a picture or looping MP4 video behind each window, a frame, and glows and backgrounds with code of their own.

- The assistant makes pictures and videos with its own tools, and tells Pathbeam where they are on this PC. Pathbeam copies them into the theme after the same checks as Settings: PNG, JPEG, BMP or GIF up to 10 MB, MP4 up to 12 MB, and nothing from another computer.
- Before saving, the assistant can look at pictures of the theme with `preview_theme` and change it until it looks right.
- The theme goes into My themes, and Settings opens at **Appearance → Custom** with the theme previewed. If the [Theme editor](../customize/themes.md#-the-theme-editor) is open, the theme shows there. A message says which assistant made it: "*Assistant* saved *Name* to My themes".
- If you were in the middle of changing a theme there, your changes stay, and the message offers **Show it** instead.
- Saving under a name already in My themes updates that theme. The earlier version goes to the Recycle Bin, and the message offers **Undo**.
- The assistant is told what Pathbeam adjusted to fit: numbers out of range, choices it doesn't know, a font that isn't installed, and colours that are hard to read.
- Ask for changes, such as "make the accent warmer", and the assistant saves it again.

Saving a theme doesn't ask you first, because it doesn't change the theme you use. Nothing changes outside Settings until you select **Apply** or **Done** there. That needs ★ [Pathbeam Pro](../pro/pathbeam-pro.md). Without Pro you can still preview the theme, keep it in My themes, export it and share it, and the assistant is told so. See [Themes](../customize/themes.md) for more.

An assistant can't save a theme in gaming mode, or while one of Pathbeam's dialogs is open.

## Security and privacy

- **Off until you turn it on.** Turning **Let AI assistants search with Pathbeam** off stops answering at once.
- **Only your Windows account, on this PC.** The helper talks to Pathbeam over a private connection that only your Windows account on this PC can open. Other accounts and other computers can't connect, and nothing goes over the network between the two.
- **What assistants see:** the names, kinds, locations and dates of what they find, and the addresses of bookmarks. They can use the same filters you can type, so they can also find what you tagged or opened lately, or, with [Inside files](../search/inside-files.md) on, which files contain a word. Pathbeam never hands them what's inside your files.
- **With Let AI assistants change settings on,** they can also read your Pathbeam settings, such as search locations, favorites and commands, and your themes. They don't see how often you open things.
- **After that, it's up to the assistant app.** Many assistants send your conversation, with what tools answer, to their own online service. Check your assistant's privacy settings if that matters to you.

[Privacy and your data](../help/privacy.md) covers everything Pathbeam keeps on your PC.

---

[← Languages](../customize/languages.md) · [Contents](../README.md) · [Pathbeam Pro →](../pro/pathbeam-pro.md)
