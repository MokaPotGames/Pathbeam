# Tags and colours

Give files, folders and apps your own tags, such as `invoices` or `project-x`, and one of eight colours. Then find everything with a tag or colour in one search, wherever it's stored.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-tag-editor.webp">
  <img src="../images/light/search-tag-editor.webp" alt="The tag editor open over search results, with two tags and a colour chosen" width="928">
</picture>

## Tag something

1. Search for the file, folder or app, and select it in the results.
2. Press <kbd>Ctrl</kbd>+<kbd>T</kbd>, or right-click it and choose **Tags and color…**.
3. Type a tag and press <kbd>Enter</kbd>, or type a comma. Add as many tags as you like.
4. Choose a colour, or **No color**.
5. Select **Save**.

In the editor:

- Tags you've used on other items show below the box as you type. Select one to add it.
- Select a tag to take it off. <kbd>Backspace</kbd> in the empty box takes off the last one.
- <kbd>Enter</kbd> in the empty box saves, and <kbd>Esc</kbd> closes without saving.
- **Remove all** clears the tags and the colour. Select **Save** to keep that.

A tag can't contain spaces, so a space becomes a hyphen: `tax return` becomes `#tax-return`. A `#` at the start is left out.

You can tag files, folders and apps. Bookmarks and open windows can't be tagged.

### In File Explorer

In the search panel in File Explorer, select a result and press <kbd>Ctrl</kbd>+<kbd>T</kbd>, or open its actions and choose **Tags and color…**. See [Search in File Explorer](../windows/file-explorer.md).

### How they look

In the results, an item's colour shows as a dot on its icon, and its tags show beside its name, such as `#work`.

## The eight colours

Each item can have one colour.

| Colour | Find it with |
| --- | --- |
| Red | `color:red` |
| Orange | `color:orange` |
| Yellow | `color:yellow` |
| Green | `color:green` |
| Blue | `color:blue` |
| Purple | `color:purple` |
| Pink | `color:pink` |
| Gray | `color:grey` or `color:gray` |

Colour names are typed in English, whatever language Pathbeam is in.

## Find tagged items

| You type | Finds |
| --- | --- |
| `tag:invoices` | Everything tagged invoices |
| `tag:tax,2026` | Everything tagged both tax and 2026 |
| `color:red` | Everything marked red |
| `colour:red` | The same as `color:red` |
| `color:red color:orange` | Everything marked red or orange |
| `tag:work ext:pdf` | PDFs tagged work |
| `tag:invoices 2026` | Things tagged invoices with 2026 in the name |
| `tag:project-x color:green` | Things tagged project-x and marked green |

- `tag:` matches the whole tag, and upper and lower case don't matter.
- After `tag:`, the `/` list offers your tags to choose from. See [Filters and search syntax](filters.md#choose-a-filter-with-).
- Tagged apps are found too.
- You can also ask in a sentence, such as `photos tagged holiday` or `the docs I marked red`. See [Search in plain language](plain-language.md).

## Manage tags in Settings

**Settings → Tags** lists your tags and everything you've tagged.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-tags.webp">
  <img src="../images/light/settings-tags.webp" alt="Settings → Tags with Your tags and Tagged items" width="1156">
</picture>

**Your tags** shows each tag with how many items carry it. Select a tag to:

- **Rename** it everywhere: type the new name and select **Rename**.
- **Delete tag** from every item.
- **Show items** with that tag in the list below. **Show all** shows everything again.

**Tagged items** lists every tagged file, folder and app:

- **Edit** changes an item's tags and colour, in the same editor as search.
- **Remove** takes its tags and colour off.
- **Tag a folder…** and **Tag a file or app…** tag something without searching for it.

Changes are saved when you select **Apply** or **Done**. **Cancel** drops them.

## Tags follow your files

Tags and colours are kept by Pathbeam on this PC. They're never written into your files, and removing them never changes the files themselves.

When you rename or move a tagged file or folder while Pathbeam is running, its tags and colour go with it. When you move a folder, the tags on everything inside it follow too.

## Tags from the Files app ★

**★ [Pathbeam Pro](../pro/pathbeam-pro.md):** if you use the Files app, the tags you give there are found with `tag:` too, along with Pathbeam's own. For example, `tag:work` finds what you tagged work in either place.

This is on by default once Files is turned on: **Search its tags**, under Files in **Settings → Integration → Integrated apps**. Pathbeam only reads Files' tags and never changes them. Colours are Pathbeam's own. See [File managers](../pro/file-managers.md).

---

[← Search inside files](inside-files.md) · [Contents](../README.md) · [Recent and saved searches →](recent-and-saved.md)
