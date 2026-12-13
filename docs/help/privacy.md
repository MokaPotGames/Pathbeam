# Privacy and your data

Pathbeam works on your PC. It has no account and no telemetry, and it never goes online by itself: the web only opens when you ask for it.

## What Pathbeam keeps, and where

Everything Pathbeam keeps is in one folder, `%LOCALAPPDATA%\Pathbeam`. To open it, paste that into File Explorer's address bar and press <kbd>Enter</kbd>.

| What | File or folder | Good to know |
|---|---|---|
| Your settings: favorites, commands, filters, saved searches, search locations and the rest of Settings, plus how often you open things (so they rank higher) and where you moved search | `settings.json` | |
| The search index: the names, folders, sizes and dates of what's in your search locations | `index.bin.gz`, with a backup copy | Names and details only, never what's inside files. |
| Tags and colours | `tags.json` | [Tags and colours](../search/tags-and-colours.md) |
| What you opened through Pathbeam, for **Recent** | `recent.json` | The newest 500. Windows' own Recent items are read where Windows keeps them. |
| What was read inside files: text, and details such as authors and picture sizes | `details.db` | Only when [Inside files](../search/inside-files.md) is on. |
| Your Pathbeam Pro license, with the name and email it was bought with | `license.txt` | |
| Problem reports | `crashes` | The newest ten. |
| My themes, and their pictures and videos | `themes`, `backgrounds` | |
| The AI engine that reads plain-language searches | `engine` | Unpacked from Pathbeam.exe. |

Pathbeam itself is installed in `%LOCALAPPDATA%\Programs\Pathbeam`, just for your Windows account.

## No telemetry, and no network requests of its own

Pathbeam sends nothing anywhere. There are no usage statistics, no crash uploads and no account. Pathbeam never goes online on its own, only when you click **Check for updates** or **Update**. **Settings → About → Privacy** says it in one line: "Everything stays on your PC: no account, no telemetry, and no internet needed."

Pathbeam only reaches beyond your PC when you ask it to:

| When you | What happens |
|---|---|
| Open a web address, a bookmark or a web search (`?` or a provider keyword such as `g`) from search | Your browser opens it. Nothing opens until you press <kbd>Enter</kbd>. See [Apps, bookmarks and the web](../search/apps-bookmarks-web.md). |
| Select **Get themes**, or run the Get themes command | Your browser opens the community themes on GitHub. |
| Select **Check for updates** in **Settings → About**, or type `> update` | Pathbeam asks the way you chose for its newest version: it reads Pathbeam's latest release, or its Scoop manifest, on GitHub, or runs winget or Chocolatey to ask. Nothing about you is sent. See [Update Pathbeam](../getting-started/install.md#update-pathbeam). |
| Select **Update** in **Settings → About** | The update runs in a PowerShell window you can watch, the same way you installed Pathbeam, or your browser opens the releases page on GitHub. |
| Select **Buy Pro** or **Activate** in **Settings → About** | Your browser opens pathbeam.app. Nothing about you is added to the address. See [Activating Pathbeam Pro](#activating-pathbeam-pro). |
| Select **Email report** or **Send email** in **Settings → About** | Your email app opens a message. You decide whether to send it. |
| Add a network folder to [your search locations](../customize/search-locations.md) | Pathbeam reads that folder over your network, as File Explorer does. |
| Connect an AI assistant | The connection stays on your PC. See [AI assistants](#ai-assistants). |

Files in cloud folders, such as OneDrive, are listed by name like any other files. Reading inside files skips files that are only in the cloud, so Pathbeam never downloads them.

## Activating Pathbeam Pro

There's no account, and no key to type. Everything happens between your browser and pathbeam.app:

1. In **Settings → About**, select **Buy Pro** or **Activate**. Your browser opens pathbeam.app.
2. On the website, buy Pro, or enter the email you bought it with. For a later activation, the site emails you a one-time code to enter.
3. Select the site's **Activate in Pathbeam** button. Your browser hands the license to Pathbeam through a `pathbeam://` link. If the link doesn't open, download the license file the site offers, and open it with **License file** in **Settings → About**.
4. Pathbeam checks the license on your PC, and shows Pathbeam Pro with your name and email.

Pathbeam sends nothing back, so the website doesn't even learn whether it worked. The license stays in `license.txt`, and **Remove** in **Settings → About** takes it off this PC. The website handles your email address and payment: its [privacy policy](https://pathbeam.app/legal/privacy/) explains how. See [Pathbeam Pro](../pro/pathbeam-pro.md) for more.

## The language model runs offline

[Plain-language search](../search/plain-language.md) reads your sentences with a small language model that runs on your PC, on the processor or the graphics card. It works without the internet, and what you type is never sent anywhere. To turn it off, turn off **Settings → AI → Read plain-language searches**.

Reading text in pictures, for [Inside files](../search/inside-files.md), uses Windows' own text recognition, on your PC too.

## AI assistants

AI assistants can't use Pathbeam until you turn on **Settings → AI → Let AI assistants search with Pathbeam**. Then:

- They connect over a private connection that only your Windows account on this PC can open. Nothing goes over the network between the assistant app and Pathbeam.
- They see the names, kinds, locations and dates of what they find, and the addresses of bookmarks. They can use the same filters you type, such as tags or recent files, but Pathbeam never hands them what's inside your files.
- With **Let AI assistants change settings** on, they can also read your Pathbeam settings and themes, and ask to change them. Pathbeam asks you before it changes any setting.
- What the assistant app does next is up to it. Many assistants send your conversation, with what tools answer, to their own online service.

[AI assistants (MCP)](../advanced/ai-assistants.md) explains it all.

## Problem reports

If Pathbeam closes unexpectedly, it writes a plain-text report in `%LOCALAPPDATA%\Pathbeam\crashes`. It keeps the newest ten.

- **What's in one:** when it happened, Pathbeam's version, your Windows version, the interface language, how much memory Pathbeam was using, and the error with where in Pathbeam it happened. An error can include a file path.
- **Nothing is sent.** The next time Pathbeam starts, the notification area mentions the report once.
- **To read it:** in **Settings → About → Problem reports**, select **Show**. It selects the report in File Explorer.
- **To send it:** select **Email report**. Your email app opens a message to support@pathbeam.app with the report in it, and you choose whether to send it. Without an email app, Pathbeam copies the address for you.

## Remove your data

| To remove | Do this |
|---|---|
| What was read inside files | **Settings → File Search → Inside files → Forget what was read**. Turning **Read inside files** off keeps what was read until you forget it. |
| Tags and colours | **Settings → Tags**. Removing them never changes the files themselves. |
| Your Pro license | **Settings → About → Remove**. |
| A theme in My themes | Select the bin beside it in **Settings → Appearance → Custom**. See [Themes](../customize/themes.md). |
| Pathbeam from an assistant app | **Settings → AI**, then **Remove** beside the app. |
| Problem reports | Delete the files in the `crashes` folder. |

### Remove everything

1. Open **Settings → General**, and select **Uninstall…** beside **Uninstall Pathbeam**. You can also uninstall Pathbeam from Windows' **Installed apps**, like any app.
2. Tick **Also remove my settings, tags and license**.
3. Select **Uninstall**.

This removes Pathbeam, its Start shortcut, starting when you sign in, its entry in Windows' installed apps, its entries in assistant apps, and the whole `%LOCALAPPDATA%\Pathbeam` folder. When it's done, it says "Everything Pathbeam kept on this PC is gone." Without the tick, your settings, tags and license stay for next time, while the index and the AI engine go either way. See [Install, update and uninstall](../getting-started/install.md).

> [!NOTE]
> A few things live outside Pathbeam's folder and stay where they are: theme files you exported, the `.pathbeam-backup` copies Pathbeam kept of assistant apps' settings files, and add-ons you let Pathbeam put in [game engine projects](../pro/game-engines.md). Uninstalling with winget, Scoop or Chocolatey keeps your settings: to remove them too, delete the `%LOCALAPPDATA%\Pathbeam` folder afterwards.

## Privacy policy

The [Pathbeam privacy policy](https://pathbeam.app/legal/privacy/) on pathbeam.app is the full statement. For questions about your data, email support@pathbeam.app.

---

[← Troubleshooting](troubleshooting.md) · [Contents](../README.md)
