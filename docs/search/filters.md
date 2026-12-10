# Filters and search syntax

Filters narrow a search to exactly what you want: a type of file, a folder, a date, a size, a tag and more. Type them in the search box along with your words, as many together as you like.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-filters.webp">
  <img src="../images/light/search-filters.webp" alt="Search showing &quot;budget ext:xlsx modified:year&quot; with matching results" width="916">
</picture>

## How filters work

A filter is a keyword, a colon and a value, with no space after the colon: `ext:pdf`, `modified:week`, `in:Projects`. Put it anywhere in the box, before or after your words:

```
budget ext:xlsx modified:year
```

Everything you type has to match: your words and every filter. Plain words still search names, as usual.

Filters work in search and in the search panel in File Explorer (see [Search in File Explorer](../windows/file-explorer.md)). They're the same in every language Pathbeam speaks: keywords and values such as `today`, `week` and `red` are always written as shown on this page.

## Choose a filter with /

You don't have to remember any of this. Type `/` in the search box and Pathbeam lists every filter, each with what it finds and an example. Keep typing to narrow the list: `/mo` leaves `modified:`.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-filter-list.webp">
  <img src="../images/light/search-filter-list.webp" alt="The / filter list open under the search box" width="916">
</picture>

| Key | What it does |
| --- | --- |
| <kbd>↑</kbd> <kbd>↓</kbd> | Choose a filter |
| <kbd>Page Up</kbd> <kbd>Page Down</kbd> | Move a page at a time |
| <kbd>Tab</kbd> or <kbd>Enter</kbd> | Put the chosen filter in the box |
| <kbd>Esc</kbd> | Close the list |

Once a filter is in, its colon lists what it takes:

- extensions after `ext:`
- `file`, `folder`, `app` and `bookmark` after `type:`
- today, yesterday, week, month and year after `modified:` and `recent:`
- sample sizes after `size:`
- your tags after `tag:`, and the colours after `color:`
- sample ranges after `width:`, `height:` and `duration:`

Plain words never open the list, and the `/` word isn't searched for while you choose: `report /mo` still shows the results for `report`. A `/` after a number, as in `920 / 4`, divides instead (see [Calculator and conversions](calculator.md)).

The list works in search, in the File Explorer panel, and in the **Search** column of **Settings → Filters → Your filters**.

## Built-in filters

| Filter | Finds | Example |
| --- | --- | --- |
| `ext:` | Files with this extension. List several with commas to find any of them. The dot is optional. | `ext:pdf` <br> `ext:png,jpg` |
| `in:` | Anything in a folder whose path contains this text. | `in:Projects` <br> `in:"My Projects"` |
| `type:` | Only files, folders, apps or bookmarks: `file`, `folder`, `app` or `bookmark`. | `type:folder` |
| `modified:` | Changed on a day, in a period, or between dates. See [Dates](#dates-modified). | `modified:week` |
| `size:` | Files this big. See [Sizes](#sizes-size). | `size:>100mb` |
| `regex:` | Names matching a regular expression. See [Regular expressions](#regular-expressions-regex). | `regex:^IMG_\d{4}` |
| `tag:` | Things you tagged. Several tags with commas must all be there. | `tag:work` <br> `tag:tax,2026` |
| `color:` or `colour:` | Things you marked with this colour. | `color:red` |
| `recent:` | Things you opened in this time. `recent:` alone means any time. | `recent:today` |
| `content:` | Text inside documents and pictures. Needs **Inside files**. | `content:invoice` |
| `width:` | Pictures and videos this many pixels wide. Needs **Inside files**. | `width:>1920` |
| `height:` | Pictures and videos this many pixels tall. Needs **Inside files**. | `height:<1080` |
| `duration:` | Audio and video this long, in seconds (`s`), minutes (`m`) or hours (`h`). Needs **Inside files**. | `duration:>5m` |
| `author:` | Documents and media by this author (for music, the artist). Needs **Inside files**. | `author:smith` |
| `title:` | Documents and media with this title. Needs **Inside files**. | `title:report` |

The last five find only what Pathbeam has read inside your files, which is off until you turn it on. See [Search inside files](inside-files.md). Tags, colours and `recent:` have their own pages: [Tags and colours](tags-and-colours.md) and [Recent and saved searches](recent-and-saved.md).

> [!TIP]
> In enlarged search, the **Files**, **Folders**, **Apps** and **Bookmarks** tabs do what `type:` does, without typing it.

### Dates: modified:

| You type | Finds things changed |
| --- | --- |
| `modified:today` | Today |
| `modified:yesterday` | Yesterday |
| `modified:week` | In the last 7 days |
| `modified:month` | In the last 30 days |
| `modified:year` | In the last 365 days |
| `modified:2026-03-14` | On that day |
| `modified:2026-03` | In that month |
| `modified:2026` | In that year |
| `modified:2026-03-01..2026-03-31` | Between two dates, both included |
| `modified:2026-03-01..` | Since a date |
| `modified:..2026-03-31` | Up to a date |

Dates are always written year-month-day. Either end of a range can be a day, a month or a year, such as `modified:2025..2026`.

### Sizes: size:

| You type | Finds files |
| --- | --- |
| `size:>100mb` | Over 100 MB |
| `size:>=1gb` | 1 GB or more |
| `size:<10kb` | Under 10 KB |
| `size:<=500kb` | 500 KB or less |
| `size:1gb..4gb` | Between 1 and 4 GB |
| `size:2gb..` | 2 GB or more |
| `size:..500kb` | Up to 500 KB |
| `size:100mb` | About 100 MB (99.5 to 100.5 MB) |
| `size:empty` | Empty files |

The units are `b`, `kb`, `mb`, `gb` and `tb`, each 1024 times the one before, as File Explorer counts. A number with no unit is in bytes, and decimals work too (`size:1.5gb`). Folders, apps and bookmarks have no size, so `size:` finds files only.

### Numbers: width:, height: and duration:

These take a number, a comparison or a range:

| You type | Finds |
| --- | --- |
| `width:>1920` | Wider than 1920 pixels |
| `width:>=1920` | 1920 pixels wide or more |
| `height:<1080` | Less than 1080 pixels tall |
| `height:..1080` | Up to 1080 pixels tall |
| `width:800..1200` | Between 800 and 1200 pixels wide |
| `width:1920` | Exactly 1920 pixels wide |
| `duration:>10m` | Longer than 10 minutes |
| `duration:30s..2m` | Between 30 seconds and 2 minutes |
| `duration:1h..` | An hour or longer |

Widths and heights are whole pixels. For `duration:`, a number with no unit is in seconds, so `duration:>90` and `duration:>90s` are the same.

### Regular expressions: regex:

`regex:` matches names against a [regular expression](https://learn.microsoft.com/dotnet/standard/base-types/regular-expression-language-quick-reference), in search and in the File Explorer panel.

- `regex:^IMG_\d{4}` finds names starting with IMG_ and four digits.
- `regex:\.pdf$` finds names ending in .pdf.
- Matching ignores upper and lower case. For apps it uses the app's name.
- A pattern with an escaped backslash (`\\`) is matched against the whole path instead of the name: `regex:\\src\\.*\.cs$` finds .cs files in any src folder.
- A pattern ends at the next space, so use `\s` to match a space, or put the pattern in quotes: `regex:"^my report"`.
- Lookarounds and backreferences work too: `regex:^(?!.*test).*\.cs$`.
- You can use several `regex:` filters with words and other filters. Every one has to match.

If a pattern isn't finished or isn't valid, search says why instead of showing results.

## Kinds of file

Kinds of file are filters for a whole group of file types. Type the keyword and a colon, then your words after it: `doc: report` or `pic: holiday` (the space after the colon is optional).

| Keyword | Name | Finds |
| --- | --- | --- |
| `folder:` | Folder | Folders |
| `file:` | File | Files of any type |
| `doc:` | Document | pdf doc docx txt rtf odt xls xlsx csv ppt pptx md |
| `pic:` | Picture | jpg jpeg png gif bmp webp svg heic tif tiff ico |
| `video:` | Video | mp4 mkv mov avi wmv webm m4v |
| `audio:` | Audio | mp3 wav flac aac m4a ogg wma |

These are the kinds Pathbeam starts with. You can change them and add your own: see [Edit kinds of file](#edit-kinds-of-file).

## Quotes

Quotes group words that contain spaces:

- `"annual report"` matches that exact text, spaces included.
- `in:"My Projects"` and `regex:"^my report"` take a value with spaces.
- A quoted word is never read as a filter: `"ext:pdf"` searches for the text ext:pdf.

## Combining filters

Use as many filters as you like. Each one narrows the results further.

| You type | Finds |
| --- | --- |
| `doc: budget in:Work modified:month` | Documents with budget in the name, in a Work folder, changed in the last 30 days |
| `ext:pdf,docx in:Clients modified:2026-03` | PDFs and Word files in a Clients folder, changed in March 2026 |
| `tag:work ext:pdf` | PDFs you tagged work |
| `pic: size:>10mb modified:year` | Pictures over 10 MB from the last year |
| `recent:week in:Downloads` | Things in Downloads you opened in the last 7 days |
| `content:invoice ext:pdf` | PDFs with "invoice" inside them |

A few rules worth knowing:

- A list inside `ext:` matches any of its types: `ext:png,jpg` finds both.
- A list inside `tag:` needs all of its tags: `tag:tax,2026` finds things tagged both.
- Two `color:` filters find things marked with either colour: `color:red color:orange`.

## At the start of a search

A few characters do something else when they start a search:

| Type | Does | Example |
| --- | --- | --- |
| `<` | Your open windows | `<mail` |
| `?` | Search the web | `?weather` |
| `>` | Your commands, to choose from, the most used first | `>power` |
| `/` | The filters, to choose from | `/ex` |

See [Commands, windows and themes](commands-and-windows.md) and [Apps, bookmarks and the web](apps-bookmarks-web.md).

## Your own filters

Name a search, then use it anywhere as its keyword with a colon. For example, `work:` could stand for `ext:pdf,docx in:Clients modified:month`, so typing `work:` runs all of that at once.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-filters-your-filters.webp">
  <img src="../images/light/settings-filters-your-filters.webp" alt="Settings → Filters → Your filters with a work: filter and the line under the table" width="1156">
</picture>

1. Open **Settings → Filters** and choose **Your filters**.
2. Select **Add filter**. A new filter appears, called "My filter", ready to change.
3. Double-click a cell to change it:
   - **Name**: what it's called, such as Work.
   - **Keyword**: what you type before the colon, such as `work`.
   - **Search**: the search it stands for. Type `/` here to choose from every filter.
4. Select **Apply** or **Done**.

Now type `work:` in search. The line under the table shows what the chosen filter searches for, with any filters inside it spelled out.

Your filters can do anything a search can:

- **Use other filters.** A filter can use any others: built-in ones, kinds of file and your own. `bills:` could be `work: content:"total due"`.
- **Take words.** Words after the colon still search names: `work:report` is your work search, narrowed to names with "report".
- **Not use themselves.** A filter can't use itself, directly or through other filters. Settings says which filters go round in a circle, and won't save until you fix it.

To remove one, select it and choose **Remove**, then **Apply**.

AI assistants can list, add, change and remove your filters too, with your agreement. See [AI assistants (MCP)](../advanced/ai-assistants.md).

### Keywords

- A keyword starts with a letter, then uses letters, digits, `-` or `_`. Any script works: `仕事:`, `작업:` or `работа:` work like `work:`.
- Each keyword can be used by only one filter.
- These belong to the built-in filters and can't be used: `ext`, `in`, `type`, `modified`, `size`, `regex`, `content`, `tag`, `color`, `colour`, `recent`, `width`, `height`, `duration`, `author` and `title`.

## Edit kinds of file

1. Open **Settings → Filters** and choose **Kinds of file**.
2. Double-click a cell to change it:
   - **Name**: what the kind is called.
   - **Keyword**: what you type before the colon.
   - **Kind**: File, Folder or App.
   - **Extensions**: the file types it finds, separated by spaces, such as `zip 7z rar`.
3. Use **Add filter** to add a kind, **Remove** to take one away, and the ↑ and ↓ buttons to change their order in the `/` list.
4. Select **Apply** or **Done**.

For example, add a kind named Archive with the keyword `zip`, the kind File and the extensions `zip 7z rar`. Then `zip: backup` finds your backup archives.

**Restore defaults** puts back the six kinds Pathbeam starts with.

## All filters

**Settings → Filters → All filters** lists every filter in one table, with what it finds and an example. It includes your kinds of file and your own filters, and ends with what else search takes at its start (`<`, `?`, `>` and `/`). On the **Kinds of file** tab, **All filters you can type…** takes you there.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-filters-all-filters.webp">
  <img src="../images/light/settings-filters-all-filters.webp" alt="Settings → Filters → All filters" width="1156">
</picture>

## When a filter can't be read

If Pathbeam can't read a filter's value, the results say why and show how to write it. For example, `modified:lastweek` explains which dates it understands, and `size:big` lists the sizes it does. A filter it can't read finds nothing, so you'll always know when something's wrong.

---

[← Keyboard shortcuts](../getting-started/keyboard-shortcuts.md) · [Contents](../README.md) · [Search in plain language →](plain-language.md)
