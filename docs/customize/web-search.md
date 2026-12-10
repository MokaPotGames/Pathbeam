# Web search providers

A web search provider lets you search a website straight from Pathbeam: type its keyword and your search, such as `g hiking boots`, and press <kbd>Enter</kbd>. Choose which sites you use in **Settings → Web Search**.

## Search a website

1. Open search, or start typing in a File Explorer window.
2. Type a provider's keyword, a space, and what you're looking for: `youtube bread recipe`.
3. Search shows one row saying what will happen, such as **Search YouTube for “bread recipe”** (in File Explorer, **Search YouTube**).
4. Press <kbd>Enter</kbd>. The site's search opens in your default browser.

Nothing opens, and nothing is sent anywhere, until you press <kbd>Enter</kbd>.

To search the web without a keyword, type `?` and your search instead: `? weather tomorrow`. That always searches with Google, whichever providers are on. See [Apps, bookmarks and the web](../search/apps-bookmarks-web.md).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-youtube.webp">
  <img src="../images/light/search-youtube.webp" alt="Search showing the &quot;Search YouTube for “bread recipe”&quot; row" width="916">
</picture>

## The providers Pathbeam comes with

| Keyword | Name | On at first |
| --- | --- | --- |
| `g` | Google | Yes |
| `so` | Stack Overflow | Yes |
| `youtube` | YouTube | Yes |
| `wiki` | Wikipedia | No |
| `bing` | Bing | No |
| `b` | Baidu | No |
| `gmail` | Gmail | No |
| `twitter` | X / Twitter | No |
| `maps` | Google Maps | No |
| `amazon` | Amazon | No |
| `ebay` | eBay | No |
| `imdb` | IMDb | No |
| `facebook` | Facebook | No |

## Turn a provider on or off

1. Open **Settings → Web Search**.
2. Switch the provider's **Enabled** switch on or off.
3. Select **Apply**.

When a provider is off, its keyword is just a word, so `wiki cats` is an ordinary search of your files.

> [!TIP]
> When the first word you type is an enabled provider's keyword, search shows the web search instead of files. If that gets in your way, give the provider a longer keyword, or turn it off. To search your files for that word once, put it in quotes: `"so" notes`.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-web-search.webp">
  <img src="../images/light/settings-web-search.webp" alt="Settings → Web Search with the provider table" width="1156">
</picture>

## Add your own provider

Any website with a search box can be a provider. You need the address of its search results page.

1. In your browser, search the site for a test word, such as `pathbeamtest`, and copy the address of the results page.
2. Open **Settings → Web Search** and select **Add provider**. A new row appears at the end of the list, with the keyword `custom`, the name **New provider** and an example address.
3. Double-click each cell to change it:
   - **Keyword:** what you'll type, such as `ddg`.
   - **Name:** what search shows, such as `DuckDuckGo`.
   - **Search URL:** paste the address you copied, and replace your test word with `{query}`.
4. Switch **Enabled** on. A new provider starts off.
5. Select **Apply**.

Some search addresses that work:

| Site | Search URL |
| --- | --- |
| DuckDuckGo | `https://duckduckgo.com/?q={query}` |
| GitHub | `https://github.com/search?q={query}` |
| Wikipedia in German | `https://de.wikipedia.org/w/index.php?search={query}` |

### What a provider needs

- **Keyword:** one word with no spaces. It starts with a letter and can have letters, digits, `-` and `_`, in any alphabet. It can't be another provider's keyword or a command's.
- **Name:** anything, but not empty.
- **Search URL:** a web address starting with `https://` that contains `{query}`. Pathbeam puts your search there, encoded so that spaces and other characters arrive safely.

If something's missing, **Apply** says so: "Web providers need a unique keyword, name, and HTTPS URL containing {query}." Settings selects the cell to fix.

## Change or remove a provider

- To change a provider, double-click its keyword, name or address.
- To remove one, select it and select **Remove**.
- **Restore defaults** puts back the list Pathbeam came with. Providers you added are removed, so use it with care. Until you select **Apply**, **Cancel** brings your list back.

**Search this list**, above the table, finds a provider by anything in its row.

## Your privacy

Pathbeam never sends what you type anywhere. Only when you press <kbd>Enter</kbd> does your browser open the provider's page, with your search in its address, as if you had searched on that site yourself. See [Privacy and your data](../help/privacy.md).

---

[← Custom commands](commands.md) · [Contents](../README.md) · [Themes →](themes.md)
