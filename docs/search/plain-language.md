# Search in plain language

You don't have to learn filters to search well. Type what you want in your own words, such as `photos from last week in Downloads`, and Pathbeam works out the search you mean and shows its results.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-plain-language.webp">
  <img src="../images/light/search-plain-language.webp" alt="Search with &quot;photos from last week in Downloads&quot; typed, the bar under the box and the results" width="916">
</picture>

## Type a sentence

Type a sentence in the search box as you would type a name. While Pathbeam reads it, the whole search box shines and the bar under it says **Reading your search…**. Then the results for what you described appear.

A few examples:

- `pdfs I downloaded yesterday`
- `photos from last week in Downloads`
- `the pdf I opened yesterday`
- `photos tagged holiday`
- `images over 100mb`

Pathbeam reads sentences in all nine of its languages, whatever language the app itself is in:

| Language | You could type | Meaning |
| --- | --- | --- |
| Spanish | `pdfs de la semana pasada` | PDFs from last week |
| French | `les pdf de la semaine dernière` | PDFs from last week |
| German | `Fotos von letzter Woche` | Photos from last week |
| Portuguese | `fotos da semana passada` | Photos from last week |
| Italian | `foto della settimana scorsa` | Photos from last week |
| Japanese | `先週の写真` | Photos from last week |
| Korean | `지난주에 받은 pdf` | PDFs received last week |
| Korean | `사진 폴더에 있는 작년 12월 사진` | Photos in the Pictures folder from last December |
| Chinese | `上周的照片` | Photos from last week |

### When Pathbeam reads a sentence

- It reads two or more words. A single word is searched as a name. In Japanese and Chinese, which don't use spaces, three or more characters count.
- Misspellings and filler words are fine: it reads what you meant.
- A search with a filter in it, such as `ext:pdf`, is never read as a sentence. It's searched exactly as typed.

## The bar under the box

When Pathbeam has read your sentence, the bar under the search box says what it understood, in words, followed by the search it ran in Pathbeam's own [search syntax](filters.md). For example, `photos from last week in Downloads` becomes *Pictures in Downloads, changed since* the day last week began, and the search `pic: in:Downloads modified:2026-11-30..`.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-plain-language-bar.webp">
  <img src="../images/light/search-plain-language-bar.webp" alt="The bar under the search box with Search the words instead and Edit" width="900">
</picture>

| On the bar | What it does |
| --- | --- |
| **Search the words instead** | Shows the results for your words as typed, ignoring what Pathbeam read. |
| **Search for this instead** | Runs the search Pathbeam read, when it kept your words' results (see below). |
| **Edit** | Puts the search in the box, so you can change it and run it yourself. |

Sometimes a name matches what you typed. If something's name contains everything you typed, such as an app called *Call of Duty*, the results for your words stay. The bar then says **Showing names with the words you typed** and offers **Search for this instead**, in case you did mean a sentence.

If nothing matches what you described, search says so. Use **Edit** to change the search, or search the words instead.

> [!TIP]
> **Edit** is a good way to learn filters. Type a sentence, select **Edit**, and see how Pathbeam writes it.

## What it understands

| It reads | For example |
| --- | --- |
| Names and parts of names: words in the name, how it starts or ends, words to leave out, a date or a number of digits in it | `photos called kestrel from yesterday` |
| Kinds of file: pictures, videos, music, documents, spreadsheets, presentations, archives, folders, apps and bookmarks | `photos from last week` |
| File types | `pdfs I downloaded yesterday` |
| Folders and drives | `photos from last week in Downloads` |
| When files were changed | `pdfs from last week` |
| Sizes | `images over 100mb`, `videos between 1 and 2 gb` |
| Tags and colours | `photos tagged holiday`, `the docs I marked red` |
| When you opened something | `the pdf I opened yesterday` |
| Words inside files | `notes where I wrote about the router password` |
| Authors | `the report written by Priya` |
| Lengths of videos and music | `videos longer than 10 minutes` |
| Picture and video sizes in pixels | `wallpapers at least 2560 pixels wide` |

### What needs Inside files

The last four rows use what Pathbeam reads inside your files, which is off until you turn it on in **Settings → File Search → Inside files** (see [Search inside files](inside-files.md)). Without it:

- words inside files and authors are looked for in names instead;
- lengths and pixel sizes are left out of the search.

Tags, colours and when you opened something work either way. See [Tags and colours](tags-and-colours.md) and [Recent and saved searches](recent-and-saved.md).

## In File Explorer

The search panel in File Explorer reads sentences too. Type one where you'd type a name, such as `photos called kestrel from yesterday`.

A row above the panel's box says what Pathbeam read, with **Search the words instead**, or **Search for this instead** when it kept your words' results. Filters such as `tag:`, `color:` and `recent:` work there as they do in search. See [Search in File Explorer](../windows/file-explorer.md).

## Private and offline

Sentences are read by a small language model that runs on your PC, offline. Nothing you type leaves it, and no internet connection is needed. The model is Qwen3-0.6B, fine-tuned for Pathbeam and run by llama.cpp. It comes inside Pathbeam, so there's nothing to download.

The model starts when search or the File Explorer panel opens, so it's ready by the time you type. It stops about half a minute after they close, so it uses no memory while you aren't searching.

Reading a sentence takes a fraction of a second. If it takes longer, the results for your words show first, and the described search replaces them when it's ready. If it takes more than a few seconds, your words are searched as typed. The first sentence after the model starts can take a few seconds on a slower PC.

## Settings → AI

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-ai.webp">
  <img src="../images/light/settings-ai.webp" alt="Settings → AI with Read plain-language searches and the two Run the model on cards" width="1156">
</picture>

### Turn it off

Turn off **Settings → AI → Read plain-language searches** and select **Apply**. Pathbeam then searches what you type exactly as typed, and the model never starts.

### Processor or graphics card

**Settings → AI → Run the model on** chooses where the model runs. Each choice shows how much of this PC's memory the model takes and how long it takes to read a sentence.

| | **Processor (CPU)** | **Graphics card (GPU)** |
| --- | --- | --- |
| **Memory** | about 0.5 GB | about 0.2 GB |
| **Graphics memory** | none | about 0.4 GB |
| **Reply** (time to read a sentence) | about 0.12 s | about 0.04 s |

These are rough figures from a fast 8-core desktop. Most PCs will be similar.

- **Processor (CPU)** is the default and is marked **Recommended**: it already keeps up with your typing.
- **Graphics card (GPU)** is about three times faster. It uses Vulkan, which NVIDIA, AMD and Intel graphics drivers provide. If your card can't run the model, Pathbeam uses the processor instead. If Pathbeam finds no graphics card, it says **No graphics card found** and you can't choose it.

The change takes effect when you select **Apply**.

---

[← Filters and search syntax](filters.md) · [Contents](../README.md) · [Search inside files →](inside-files.md)
