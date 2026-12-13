# Search inside files

Pathbeam can read the text inside your documents, and the details of your pictures, videos and music, so you can find a file by what's in it, not just its name. It's on for new installs, and it reads only the folders you choose.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-content.webp">
  <img src="../images/light/search-content.webp" alt="Search showing content:invoice results with the matching text in quotes" width="916">
</picture>

## Turn it on or off

1. Open **Settings → File Search → Inside files**.
2. **Read inside files** is on for new installs. If you turned it off before, it stays off until you turn it on.
3. Check the folders under **Folders read**, and add or remove any (see below).
4. Select **Apply** or **Done**. Reading starts when you save.

Everything is read on this PC at low priority, and nothing leaves it.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-files-inside-files.webp">
  <img src="../images/light/settings-files-inside-files.webp" alt="Settings → File Search → Inside files" width="1156">
</picture>

## Choose the folders

Pathbeam starts with your **Documents**, **Desktop**, **Downloads**, **Pictures**, **Videos** and **Music** folders. Change the list under **Folders read**:

- **Add folder** adds another folder.
- **Remove** takes the selected folder off the list.
- **Restore defaults** puts back the six folders it started with.

Folders you add here don't need to be in Pathbeam's search locations. Fewer, smaller folders are read sooner.

## Read text in pictures

With **Read text in pictures** on, Pathbeam also reads the words in screenshots, scans and photos of documents, using Windows' own text recognition. It's on unless you turn it off.

Reading pictures is slower than reading documents, so pictures are read last. If you turn it on later, your pictures are read again for their text.

Text recognition uses the languages you've added to Windows. If Windows has no text recognition for them, the setting says so. You can add it in Windows Settings → Time & language → Language & region → Language options.

## What it reads

| Kind | File types | What Pathbeam reads |
| --- | --- | --- |
| Text and code | .txt, .md, .csv, .json, .xml, .html, .log, .ini, .yaml and code files such as .py, .js, .ts, .cs, .cpp, .java, .go, .rs, .ps1 and .sql | The text |
| Documents | Word (.docx), Excel (.xlsx), PowerPoint (.pptx), OpenDocument (.odt, .ods, .odp) and PDF | The text, author and title |
| Pictures | .png, .jpg, .jpeg, .bmp, .gif, .tif, .tiff, .webp and .heic | Width, height, author and title, and with **Read text in pictures**, the words in them |
| Video | .mp4, .m4v, .mov, .mkv, .avi, .wmv, .webm, .mpg, .mpeg and .3gp | Width, height, length, author and title |
| Music | .mp3, .m4a, .aac, .wav, .flac, .ogg, .opus, .wma and .aiff | Length, artist (as the author) and title |

Widths, lengths, authors and titles are the same details File Explorer shows for a file. Older Office files (.doc, .xls and .ppt) aren't read inside.

## Search what was read

Six filters search what Pathbeam has read. Use them alone or with your words and other filters.

| Filter | Finds | Examples |
| --- | --- | --- |
| `content:` | Files with these words inside | `content:invoice` <br> `content:"total due"` |
| `width:` | Pictures and videos this many pixels wide | `width:>1920` <br> `width:800..1200` |
| `height:` | Pictures and videos this many pixels tall | `height:..1080` |
| `duration:` | Videos and music this long, in `s`, `m` or `h` | `duration:>10m` <br> `duration:30s..2m` <br> `duration:1h..` |
| `author:` | Documents and media whose author contains this (for music, the artist) | `author:jane` |
| `title:` | Documents and media whose title contains this | `title:report` |

How `content:` matches:

- It finds any word starting with what you type: `content:invoice` finds "invoices" too.
- Several words must all be in the file, though not side by side: `content:"total due"` finds files with both "total" and "due".
- Upper and lower case don't matter, and accents are ignored: `content:cafe` finds "café".
- Japanese and Chinese words are found inside sentences.

In the results, the matching text shows in quotes before the file's folder. With no other words typed, the best matches come first.

Combine them as you like:

- `content:invoice ext:pdf modified:year`
- `pic: width:>3840`
- `duration:>10m in:Videos`
- `author:smith doc:`

For every way to write a number or range, see [Filters and search syntax](filters.md#numbers-width-height-and-duration). You can also ask in a sentence, such as `notes where I wrote about the router password` or `videos longer than 10 minutes`: see [Search in plain language](plain-language.md).

> [!NOTE]
> If **Read inside files** is off, these filters find nothing, and search says: "Text inside files and file details aren't read yet. Turn this on in Settings → File Search → Inside files."

## Reading in the background

Pathbeam reads quietly, without getting in your way:

- It reads at the lowest priority, and after each file it rests as long as reading took. So it never uses more than half of one processor core.
- The first time, it reads every file in your folders. After that, it reads only files that are new or changed, and forgets files that are gone.
- It checks your folders again every ten minutes, so a new or changed file is found inside within about ten minutes.
- It pauses in gaming mode, as everything else Pathbeam does in the background. See [Gaming mode](../windows/gaming-mode.md).

## What it skips

- Hidden and system files and folders.
- Files that are only in the cloud, such as OneDrive files not kept on this PC. Reading them would download them.
- Symbolic links and junctions, which point to other places.
- Folders full of tools and code that are never worth reading: `node_modules`, `.git`, `obj`, `bin\Debug`, `bin\Release`, `__pycache__`, `.venv` and `AppData`.
- File types not listed above, and very large files: text files over 8 MB, documents over 100 MB, and pictures over 40 MB for their text. Of very long files, the first million characters are read.

## See how far it has got

The top of **Settings → File Search → Inside files** shows where reading is:

| It says | Meaning |
| --- | --- |
| **Reading 1,200 of 4,500 files…** | Reading now, with a progress bar. |
| **Up to date: 4,500 files read.** | Everything in your folders has been read. |
| **Reading starts when you save.** | You've just turned it on. Select **Apply** to start. |
| **Off. Nothing inside files is read.** | It's off, and nothing has been read. |
| **Off. What was read from 4,500 files is kept until you forget it.** | It's off. What was read before is kept, but isn't searched. |

## Forget what was read

**Forget what was read**, at the bottom of **Settings → File Search → Inside files**, deletes everything Pathbeam has read inside your files. If **Read inside files** is still on, reading starts again from the beginning.

To stop reading for good, turn off **Read inside files**, select **Apply**, then select **Forget what was read**.

What Pathbeam reads stays on this PC. See [Privacy and your data](../help/privacy.md).

---

[← Search in plain language](plain-language.md) · [Contents](../README.md) · [Tags and colours →](tags-and-colours.md)
