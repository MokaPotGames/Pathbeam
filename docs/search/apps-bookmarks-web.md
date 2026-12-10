# Apps, bookmarks and the web

Pathbeam finds more than files. The same search box opens your apps and browser bookmarks, goes to websites, searches the web, and opens any path you paste into it.

## Apps

Pathbeam finds the apps on your PC by itself, whatever folders you've told it to search. It looks in:

- the Start menu, both yours and the one shared by everyone on the PC,
- shortcuts on the desktop,
- apps registered with Windows, including apps from the Microsoft Store.

It checks for new apps when it starts and when you open search (at most every five minutes), so an app you've just installed shows up the next time you search.

To open an app, type a few letters of its name and press <kbd>Enter</kbd>. The letters only need to be in order, so `vsc` finds Visual Studio Code. To see apps only, choose the **Apps** tab in enlarged search, or add `type:app` to your search.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-apps.webp">
  <img src="../images/light/search-apps.webp" alt="Enlarged search on the Apps tab with a few app results" width="1148">
</picture>

### Pathbeam learns what you open

Every time you open an app from Pathbeam, it moves up the results for what you typed. The same goes for files, folders and bookmarks, so the things you use most are soon first.

To keep an app at the top for good, right-click it and choose **Add to favorites** (see [Favorites](../customize/favorites.md)). Apps can have tags and a colour too: see [Tags and colours](tags-and-colours.md).

> [!TIP]
> Open Command Prompt or PowerShell from search opened over a File Explorer window, and it starts in that window's folder.

### Control Panel tasks

Search also finds Control Panel's tasks, such as "Edit the system environment variables", "Device Manager" and "Turn Windows features on or off". Type the start of a word in the name, such as `env`. These results show **Control panel** where a folder would be, and the **Apps** tab includes them. A task that needs administrator rights asks Windows for them itself.

To move them up or down the results, or hide them, change the **Control Panel** row in **Settings → File Search → Priorities**. See [What Pathbeam searches](../customize/search-locations.md).

## Browser bookmarks

Pathbeam searches the bookmarks saved in every profile of the browsers installed on your PC that are built on Chromium, such as:

- Google Chrome
- Microsoft Edge
- Brave
- Vivaldi
- Yandex

Their Beta and Dev versions work too. Pathbeam finds the browsers you could choose as your default browser, so Chrome Canary isn't included. Opera, Opera GX and Firefox aren't supported.

### Find a bookmark

- Type any part of its title, its web address (`github.com`), the bookmark folder it's in, or the browser's name.
- To see bookmarks only, choose the **Bookmarks** tab in enlarged search, or add `type:bookmark` to your search.
- Each result shows the address, the browser, and the bookmark folders it's in. A profile other than the browser's default one is named in brackets after the browser.

Bookmarks rank below apps and above files with the same name, and rise as you open them.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-bookmarks.webp">
  <img src="../images/light/search-bookmarks.webp" alt="A search showing bookmark results with their browser icons and folder paths" width="916">
</picture>

### Open or copy a bookmark

- <kbd>Enter</kbd> opens the bookmark in the browser and profile it was saved in. If that browser's program can't be found, it opens in your default browser.
- Right-click a bookmark and choose **Copy link** to copy its address. <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>C</kbd> does the same.

Bookmarks can't be favorites or have tags, since they're already saved in your browser. They have no folder to show in File Explorer either.

### Turn bookmarks off

Turn off **Browser bookmarks** in **Settings → File Search → Index**, then select **Apply**. The same row shows how many bookmarks Pathbeam found, and in which browsers. Bookmarks are on until you turn them off, and the **Bookmarks** tab is hidden while they're off.

> [!NOTE]
> Pathbeam reads your browsers' bookmark files when you open search, and only again after they change. It never changes them.

## Web addresses

Type a web address in the search window and it's the first result: press <kbd>Enter</kbd> to open it in your default browser. You don't need to type `https://`.

| You type | Opens |
| --- | --- |
| `www.example.com` | `https://www.example.com` |
| `github.com/openai` | `https://github.com/openai` |
| `bbc.co.uk` | `https://bbc.co.uk` |
| `192.168.1.20:8080/admin` | `http://192.168.1.20:8080/admin` |
| `localhost:3000` | `http://localhost:3000` |

- Websites open with `https://`. IP addresses and `localhost` open with `http://`, as devices on your network usually expect.
- A name ending in a common domain, such as `.com`, `.org`, `.io` or most country domains, counts on its own.
- Some domains are also file extensions. So `report.pdf`, `archive.zip` and `readme.md` stay searches, unless you add `www.`, `https://`, a port or a path.
- Files whose names contain the address are still listed below it.

Right-click the address and choose **Copy link** to copy it instead of opening it.

## Search the web

### With `?`

Type `?` followed by what you're looking for, such as `? best hiking boots`. Search shows one row, **Search the web for “best hiking boots”**, and <kbd>Enter</kbd> opens a Google search in your default browser.

### With a keyword

Type a provider's keyword, a space, and your search:

| You type | Searches |
| --- | --- |
| `g hiking boots` | Google |
| `so json parse error` | Stack Overflow |
| `youtube bread recipe` | YouTube |

These three are on from the start. Wikipedia, Bing, Amazon and several more are ready in **Settings → Web Search** for you to turn on, and you can add any site with a search page. See [Web search providers](../customize/web-search.md).

`?` and provider keywords work in the [File Explorer search panel](../windows/file-explorer.md) too.

> [!NOTE]
> Nothing is sent anywhere while you type. Your browser opens only when you press <kbd>Enter</kbd>.

## Open a path directly

Type or paste a whole path into the search window, and it's the only result: <kbd>Enter</kbd> opens the folder or file straight away. This works with:

- a folder or file: `C:\Users\you\Pictures\` or `C:\Users\you\Pictures\beach.jpg`
- a path in quotes, as File Explorer's **Copy as path** gives it: `"C:\Users\you\Documents\Plan.docx"`
- forward slashes: `C:/Projects/website`
- environment variables: `%USERPROFILE%\Downloads`
- network shares: `\\nas\projects\plan.pdf`

Enlarged search shows its preview, and right-click offers the usual actions.

- <kbd>Enter</kbd> straight after pasting opens it, even before the result appears.
- Opening something this way is a one-off: it doesn't change its ranking or show in **Recent**.
- If nothing is at that path, Pathbeam searches for what you typed as usual. A network share that takes too long to answer is left to the normal search too.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-pasted-path.webp">
  <img src="../images/light/search-pasted-path.webp" alt="A pasted path as the only result, with its preview" width="1148">
</picture>

---

[← Recent and saved searches](recent-and-saved.md) · [Contents](../README.md) · [Commands, windows and themes →](commands-and-windows.md)
