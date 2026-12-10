# Languages

Pathbeam's menus, settings and messages come in nine languages. Whichever you choose, search works the same way, and plain-language search understands all nine.

## The nine languages

| Language | In the language list |
|---|---|
| English | English |
| Spanish | Español |
| French | Français |
| German | Deutsch |
| Brazilian Portuguese | Português |
| Italian | Italiano |
| Japanese | 日本語 |
| Korean | 한국어 |
| Simplified Chinese | 简体中文 |

## How Pathbeam picks a language

At first, Pathbeam uses Windows' display language when it has that language, and English when it doesn't. Any region's Spanish, French, German, Portuguese or Italian gets that language. Traditional Chinese has no translation yet, so it gets English.

## Change the language

1. Open [Settings](settings.md) and go to **General**.
2. Under **Language**, open **Display language**.
3. Choose a language, or **Windows default** to follow Windows' display language again.
4. Select **Apply** or **Done**.

Every open Pathbeam window switches at once, without a restart.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-language.webp">
  <img src="../images/light/settings-language.webp" alt="Settings → General with the Display language list open" width="1156">
</picture>

> [!TIP]
> Chose a language you can't read? **Language** is the first setting on the first page of Settings. You can also press <kbd>Ctrl</kbd>+<kbd>F</kbd> in Settings and type `language`, which finds it whatever language Pathbeam is in.

## What the language changes

- **Everything Pathbeam shows you:** Settings, the search window, the notification area icon's menu, the Explorer panel, the folder menu, the welcome tour and messages.
- **The names of Pathbeam's own items,** such as its built-in commands, the folder menu's items and the kinds of file. A name you changed yourself stays as you wrote it.
- **Find a setting** searches in the chosen language. It ignores accents, so `parametres` finds "paramètres", and it finds Japanese, Korean and Chinese words anywhere in a phrase.
- **Fonts:** Japanese, Korean and Chinese use Windows' Yu Gothic UI, Malgun Gothic and Microsoft YaHei UI.

## Plain-language search in any language

Plain-language search reads sentences in all nine languages, whatever language Pathbeam's menus are in. You could use Pathbeam in English and type `지난주에 받은 pdf` (PDFs received last week), or the other way round. The line under the search box says how it read your sentence, in Pathbeam's language.

It's on while **Read plain-language searches** is on, in **Settings → AI**. See [Search in plain language](../search/plain-language.md).

## Search syntax is the same in every language

- **Filters and their values** are typed the same way in every language: `ext:pdf`, `in:Projects`, `modified:week`, `size:>100mb`, `color:red`, and so on. The `/` list of filters describes each one in your language. See [Filters and search syntax](../search/filters.md).
- **Built-in keywords** stay the same, such as `doc:` and `pic:` for kinds of file, `g` for a Google search, and `mkdir` to create a folder.
- **Keywords you make** can be in any script. Your own filters, web searches and commands can use keywords such as `仕事:`, `검색` or `笔记`, as long as they start with a letter.

AI assistants that search with Pathbeam get its answers in English. See [AI assistants (MCP)](../advanced/ai-assistants.md).

> [!NOTE]
> Spotted a wrong or awkward translation? [Open an issue](https://github.com/MokaPotGames/Pathbeam/issues/new/choose) and say where you saw it.

---

[← Themes](themes.md) · [Contents](../README.md) · [AI assistants (MCP) →](../advanced/ai-assistants.md)
