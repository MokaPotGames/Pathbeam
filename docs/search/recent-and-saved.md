# Recent and saved searches

Get back to what you opened lately with the **Recent** tab and the `recent:` filter. Keep searches you run often under a name, and run them again by typing that name.

## The Recent tab

In enlarged search, the **Recent** tab lists what you opened lately, newest first, with when you opened it: **Today** or **Yesterday** with the time, or the date.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-recent.webp">
  <img src="../images/light/search-recent.webp" alt="Enlarged search on the Recent tab" width="1148">
</picture>

1. Open search and enlarge it: select **Enlarge**, or press the search shortcut again while search is open.
2. Select **Recent**, or press <kbd>Tab</kbd> until it's chosen. <kbd>Shift</kbd>+<kbd>Tab</kbd> goes back.
3. Type to narrow the list. Filters work here too, such as `ext:pdf` or `in:Downloads`.

It lists two things together:

- files and folders you opened through Pathbeam (it remembers the last 500);
- Windows' own Recent items: files you opened in any app.

Only things that still exist are shown. If nothing matches, it says **Nothing was opened in this time.**

> [!NOTE]
> Opening a file by pasting its whole path into search is a one-off: it doesn't show in Recent.

## recent: in any search

`recent:` does what the Recent tab does, in any search: compact or enlarged, and in the search panel in File Explorer. Use it with words and other filters.

| You type | Finds what you opened |
| --- | --- |
| `recent:` or `recent:all` | At any time |
| `recent:today` | Today |
| `recent:yesterday` | Yesterday |
| `recent:week` | In the last 7 days |
| `recent:month` | In the last 30 days |
| `recent:year` | In the last 365 days |
| `recent:2026-03-14` | On that day |
| `recent:2026-03-01..2026-03-31` | Between two dates |

`recent:` takes every value `modified:` does, including months, years and open ranges. See [Dates](filters.md#dates-modified).

Some examples:

- `recent:week ext:pdf`: PDFs you opened in the last 7 days.
- `recent:today in:Downloads`: things in Downloads you opened today.
- `recent:month budget`: things with budget in the name you opened in the last 30 days.

Without other words, results stay newest first. You can also ask in a sentence, such as `the pdf I opened yesterday` (see [Search in plain language](plain-language.md)).

## Saved searches

A saved search is a search kept under a name. Type the name, and the whole search runs again.

### Save a search

1. Type the search, such as `ext:pdf in:Invoices recent:month`.
2. Press <kbd>Ctrl</kbd>+<kbd>S</kbd>, or select **Save search** in enlarged search.
3. Type a name. The box starts with the search itself.
4. Press <kbd>Enter</kbd> or select **Save**. <kbd>Esc</kbd> closes without saving.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-save.webp">
  <img src="../images/light/search-save.webp" alt="The Save this search box under the search field" width="916">
</picture>

Saving under a name you've already used replaces that saved search. Searches that start with `<`, `>` or `?` can't be saved.

### Run a saved search by name

Type its name, or any words in it. Saved searches whose names contain every word you typed come first in the results, marked **Saved search**. Choose one and press <kbd>Enter</kbd>: its search goes into the box and runs.

They show in compact search and on the **All** tab of enlarged search, up to five at a time. In enlarged search with nothing typed, the first five from your list in Settings are shown. A search you save with <kbd>Ctrl</kbd>+<kbd>S</kbd> goes to the top of that list.

### Edit saved searches in Settings

**Settings → File Search → Saved searches** lists every saved search with its **Name** and **Search**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-files-saved-searches.webp">
  <img src="../images/light/settings-files-saved-searches.webp" alt="Settings → File Search → Saved searches" width="1156">
</picture>

- Double-click a cell to change a name or a search.
- **Add search** adds a new one to change, starting as "PDFs this week" with `ext:pdf modified:week`.
- **Remove** deletes the selected one.
- Type in **Search this list** to find one in a long list.

Select **Apply** or **Done** to keep your changes. Each saved search needs its own name and a search.

### Use them as smart folders

A saved search runs afresh every time, so it works like a smart folder that keeps itself up to date:

| Name | Search | Shows |
| --- | --- | --- |
| Project X this week | `tag:project-x modified:week` | Everything tagged project-x that changed this week |
| Invoices to check | `ext:pdf in:Invoices recent:month` | PDFs in Invoices you opened this month |
| Today's photos | `pic: modified:today` | Pictures from today |
| Bills | `content:"total due" modified:month` | Files mentioning "total due", changed this month (needs [Inside files](inside-files.md)) |

> [!TIP]
> To use a search as part of other searches, such as `work: report`, make it one of your own filters instead. See [Your own filters](filters.md#your-own-filters).

---

[← Tags and colours](tags-and-colours.md) · [Contents](../README.md) · [Apps, bookmarks and the web →](apps-bookmarks-web.md)
