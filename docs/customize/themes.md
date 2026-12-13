# Themes

Change how Pathbeam looks in **Settings → Appearance**. Pick a built-in theme and turn glass on or off. With ★ [Pathbeam Pro](../pro/pathbeam-pro.md) you can also make your own theme in the Theme editor: your colours and font, a picture or looping video behind each window, a frame, a glow, and effects you write yourself.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-appearance.webp">
  <img src="../images/light/settings-appearance.webp" alt="Settings → Appearance with the row of theme swatches" width="1156">
</picture>

## Choose a theme

1. Open **Settings → Appearance**. [Settings](settings.md) explains how to open it.
2. Under **Theme**, select a swatch. Pathbeam shows the theme everywhere straight away, so you can see it before you keep it.
3. Select **Apply** or **Done** to keep it, or **Cancel** to go back to the theme you had.

| Theme | Look | Needs |
|---|---|---|
| **Follow Windows** | Automatic light or dark. It switches when Windows does. This is the default. | Free |
| **Light** | Clean blue and white | Free |
| **Dark** | Soft slate and blue | Free |
| **Pearl** | Warm neutral tones | ★ Pathbeam Pro |
| **Ocean** | Cool teal and sea glass | ★ Pathbeam Pro |
| **Rose** | Blush and lavender | ★ Pathbeam Pro |
| **Midnight** | Deep violet and ink | ★ Pathbeam Pro |
| **Custom** | Your own theme. See [The Theme editor](#-the-theme-editor). | ★ Pathbeam Pro |

Pathbeam's icon in the notification area and on its windows takes the theme's accent colour, a custom one too.

### Try Pro themes without Pro

Themes with a ★ beside their name are part of [Pathbeam Pro](../pro/pathbeam-pro.md), but anyone can try them:

- Select a starred theme and Settings shows it, with a note: **Part of Pathbeam Pro**. **Get Pro** takes you to **Settings → About**.
- While you try one, search, quick actions and the folder menu keep the theme you applied. Go back to Settings and the preview comes back.
- If you select **Apply**, a message says **This theme needs Pathbeam Pro**. Any custom colours you picked are kept.

> [!NOTE]
> If Pathbeam Pro is taken off this PC, a Pro or custom theme gives way to **Follow Windows** until Pro is active again. Your custom theme is kept.

## Glass

Glass blurs the desktop behind Pathbeam's windows, tinted with your theme's colours.

| Setting | What it does |
|---|---|
| **Glass backdrop** | Blur the desktop behind softly tinted surfaces. On to start with. |
| **Opacity** | How see-through the glass is, from **Clear** to **Solid**. It works only while **Glass backdrop** is on. |

- Glass needs Windows 11, version 22H2 or later. On older Windows, Pathbeam uses the theme's solid colours instead.
- Menus, tooltips and other small popups use the same glass as the window they open from.
- With a picture or video in a custom theme, the picture follows **Opacity** too, so the blurred desktop shows through it.
- A custom theme can set its own glass in the Theme editor. Then **Glass backdrop** says "The theme in use sets its own glass. Change it in the Theme editor."

## ★ The Theme editor

Anyone can make, preview, save, export and share a custom theme. Applying one needs ★ [Pathbeam Pro](../pro/pathbeam-pro.md).

1. In **Settings → Appearance**, select **Custom**, then **Theme editor**.
2. The Theme editor shows search, quick actions, the folder menu and a Settings window on your wallpaper. Point at any part to see it outlined, and click it, or pick it from the list on the left.
3. Change it on the right. All of Pathbeam changes as you go.
4. To keep it in your list, type a name in **Name** under **My themes** in Settings and select **Save**.
5. Select **Apply** or **Done** in Settings to use it.

When you apply another theme later, your custom theme is kept, ready for next time.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/theme-editor.webp">
  <img src="../images/light/theme-editor.webp" alt="The Theme editor, with the search window outlined and its settings beside it" width="1156">
</picture>

### Start from colours you like

**Colours from**, at the top of the Theme editor, fills in every colour at once:

- one of Pathbeam's own themes, such as Ocean or Midnight;
- **My wallpaper**, or **A picture…** of your choice: Pathbeam picks colours from it;
- **A colour scheme file…**, from pywal, Windows Terminal or base16.

**Reset look** puts everything but the colours back to Pathbeam's own: the font, layout, pictures and effects. **Undo** brings them back for a few seconds after.

### What each part has

| Part | Settings |
|---|---|
| **Search window** | **Colours**: **Shading**, **Background** and **Background blend**. **Text**: the font and text size. **Shape**: width, corners, spacing and shadow. **Glass**: how see-through it is. **Position and motion**: where it opens, how it opens, how fast things move, and how it enlarges. **Picture**, and **Background effect**. |
| **Border and glow** | The border's colour, a gradient that can flow around the window, and its thickness. A **Glow** outside the window. A **Frame** and **Corner ornament** from your own pictures. |
| **Search box** | **Prompt**, such as `❯` or `λ` in place of the magnifier, the **Hint** shown before you type, the **Box** style, and the text and text cursor colours. |
| **Result names** | The text colour, the colour of the letters your search matched, and separate colours for folders, apps and files. |
| **Folders under names** | Whether each result shows its folder, and its colour. |
| **Selected result** | Its colours, whether it's **Filled**, an **Outline** or a **Bar**, and whether it **Slides** or **Jumps** between results. |
| **Icons** | Whether results have icons, and whether they're **Windows' own**, **Tinted** or **Symbols**, in your colours. |
| **Footer and scroll bar** | Whether the footer shows, how many results show, and the colours of lines and the scroll bar. |
| **Quick actions** and **Folder menu** | Their own picture and background effect, or the same as search, and whether they use the search window's frame. |
| **Buttons and switches** | The accent, button and button text colours, for Settings and Pathbeam's other windows. |

Text that's hard to read is pointed out under the colour that causes it, with what to aim for. Text should reach 4.5:1 contrast. Icons, outlines and the folder on the selected result should reach 3:1.

### Colours

Select a colour's swatch to open the colour picker. Drag in the square for saturation and brightness, and along the bar for the hue, or use the arrow keys (hold <kbd>Shift</kbd> for bigger steps). The picker shows the colour **Before** and **Now**. You can also type a hex code, such as `#1E2A44`. Colours marked **Follows the theme** take theirs from another colour until you choose one.

**Shading** sets how hovers, dividers and fields are shaded. **Light** suits pale backgrounds, and **Dark** suits deep ones.

### Font and text size

- **Font:** **Windows default**, or any font installed on your PC. Each font in the list is shown in its own style. Type in the list to search it, use <kbd>↑</kbd> and <kbd>↓</kbd> to move, and press <kbd>Enter</kbd> or click to choose.
- Japanese, Korean and Chinese text still shows in Windows' own font for that language, whatever font you choose.
- A font you install while Pathbeam runs shows up in the list by itself. If it doesn't, select **Reload fonts** beside the list.
- **Text size:** from 80% to 140%. It sizes the text in the search windows, and their rows grow to fit.

### Glass, position and motion

| Setting | Choices |
|---|---|
| **See-through** | **As set in Appearance** (the **Glass** settings above), **Blurred glass**, **Clear glass** or **Solid**. **Tint** sets how strongly the glass takes the theme's colours. |
| **Opens** | **In the middle of the screen**, **Near the top**, or **Near the bottom, results above**. |
| **Opening** | **At once**, **Fade in**, **Slide in** or **Pop in**. |
| **Motion speed** | **Fast**, **Normal** or **Slow**, for opening and moving between results. |
| **Enlarging** | **Smooth** grows and shrinks search when you enlarge or collapse it. **Snappy** changes its size at once. |
| **Enlarges** | **To the right**, **Both ways** or **To the left**. |

With **Animations** off in **Settings → Appearance**, everything changes at once.

### A picture or video behind the window

Each of three windows can have its own picture or looping video behind it: the search window, quick actions (the search panel that opens in [File Explorer](../windows/file-explorer.md)) and [the folder menu](../windows/folder-menu.md).

1. In the Theme editor, select **Search window**, **Quick actions** or **Folder menu**.
2. Under **Picture**, select **Choose…** and pick a picture or MP4 video.
3. Use **Dim picture** and **Blur picture** to keep the text easy to read.
4. **Remove** takes a window's picture away. Quick actions and the folder menu can also use the search window's picture.

| Kind of file | Largest size |
|---|---|
| PNG, JPEG, BMP or GIF picture | 10 MB |
| MP4 video | 12 MB |

- Pathbeam keeps its own copy, so you can move or delete the original file afterwards.
- The picture covers the space the window's content takes, so a picture never makes a window bigger.
- A video plays muted and looping while its window shows, and pauses while it's hidden.
- The first time a video plays, Pathbeam saves a still picture of its first frame. The still shows while the video opens, and in place of the video when **Animations** is off in **Settings → Appearance**.
- On a PC without Windows' video features (some "N" editions of Windows), the still shows if there is one. Otherwise you see only the theme's colours.

> [!TIP]
> A short video is plenty. Behind dimming and blur, a seamless 1280 × 720 loop of 5 to 20 seconds looks the same as a bigger one. It also keeps the theme small and uses less memory. A 720p video takes about 130 MB of memory.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-video-theme.webp">
  <img src="../images/light/search-video-theme.webp" alt="A video theme playing behind the search window" width="956">
</picture>

### Glow, frame and corner ornaments

Select **Border and glow** in the Theme editor.

- **Glow** is a light outside the search window. Choose its size, colour and **Glow style**: **Soft**, **Fire** or **Lightning**, each with sliders such as **Flame height** or **Arcs**, or **Your own**, drawn by code you write (see below). **Speed** sets how fast it moves.
- **Frame** is a PNG picture with a see-through middle, drawn around the window. Its corners keep their shape while its edges **Stretch** or **Repeat**. Set the **Corner size in the picture**, its **Thickness**, and how far it sits **Outside the window**.
- **Corner ornament** is a PNG for the top left corner, mirrored for the others. Choose its size, how far it reaches **Past the corner**, and which **Corners** have it.
- With both a glow and a frame, **Draw the glow** puts it **Behind the frame** or **In front of the frame**.
- Quick actions and the folder menu can use the search window's frame too.

### Effects you write

A glow and the windows' backgrounds can be drawn by a few lines of code of your own, an effect. It runs on your graphics card, so it can move smoothly.

1. For a glow, select **Border and glow**, then **Glow style → Your own**. For a background, select **Search window** (or **Quick actions** or **Folder menu**), then **Background effect → Draw with your own effect**.
2. Select **Edit code**. A code window opens with an example to start from. **Start from** gives you others.
3. Change the code. It compiles as you type: the window says **Compiles**, or where and why it fails. Pathbeam shows each change straight away.

What an effect can use is listed in the code window, with examples:

- the theme's colours, the time, and sliders you name in the code, which show in the Theme editor for anyone using the theme;
- the theme's picture or video, and what's on screen behind the window, to make glass or water;
- what happens in search: where each letter is typed or deleted, the result you move to, what you click, and search opening, with the size of each, and the button or result under the mouse. Effects can answer them, such as with ripples.

Some things to know:

- An effect that draws too slowly is turned off, and the code window says so. Change its code to try again.
- Effects hold still while **Animations** is off.
- **Open file** and **Save file** keep an effect as a `.fx` file, to share or edit elsewhere. A theme you export carries its effects inside.
- [Still Water](https://github.com/MokaPotGames/pathbeam-themes/tree/main/themes/still-water) in the community themes is an example to read: its background is the screen seen through water, with ripples from what you type, move to and click.

## My themes

**My themes**, in **Settings → Appearance → Custom** under the **Theme editor** button, keeps your themes so you can switch between them without importing them again. Select a theme in the list to preview it and change it in the Theme editor, then select **Apply** to use it.

> [!TIP]
> Save the theme you're working on before you choose another one from the list.

| To | Do this |
|---|---|
| Save the theme you're editing | Type a name in **Name** and select **Save**, or press <kbd>Enter</kbd>. A new name adds the theme to the list. |
| Update a saved theme | Save it under the same name. A message says **Updated**, and **Undo** brings back the earlier version, which is also in the Recycle Bin. |
| Import a theme file | Select **Import…** and choose the file. |
| Share or back up a theme | Select **Export…** beside **Import…**. It saves one file with the theme's pictures, videos and effects inside. |
| See the theme files | Select **Open themes folder**. Theme files you put in this folder yourself show in the list too. |
| Find a theme | Type in the search box above the list. It shows once you have more than one theme. |
| Remove a theme | Select the bin beside it. Its file goes to the Recycle Bin. The theme you're using stays as it is. |
| Find more themes | Select **Get themes**. See [Community themes](#community-themes). |

When you import a theme with the same name as one in My themes, the new one replaces it. A message warns you, **Replaced** and "You already had a theme with this name.", with **Undo**. Importing the very same theme again doesn't warn.

If a theme won't import, the message says why:

| Message | What to do |
|---|---|
| That file isn't a Pathbeam theme. | Check that you chose a theme file. |
| There's a mistake in the file near line … | The file was edited by hand and has a mistake. Download or export it again. |
| This theme needs a newer version of Pathbeam. | See [Themes from a newer Pathbeam](#themes-from-a-newer-pathbeam). |
| Pictures can be up to 10 MB, and videos 12 MB. | Choose a smaller picture or video. |
| That picture or video couldn't be opened. | Try another file, or save it again in another program. |

## Community themes

People share themes at [MokaPotGames/pathbeam-themes](https://github.com/MokaPotGames/pathbeam-themes) on GitHub. You can browse them by style, such as minimal, retro or space. **Get themes** in My themes opens the page in your browser. So does the **Get themes** command: type `> themes` in search and press <kbd>Enter</kbd>.

### Install a community theme

1. Open a theme's page and select its **Download** link. You get one `.pathbeam-theme.json` file, with its pictures and videos inside.
2. In **Settings → Appearance → Custom**, select **Import…** beside **My themes**, and choose the file. You can also put the file in the themes folder (**Open themes folder**).
3. Select **Apply** to use it. This needs ★ [Pathbeam Pro](../pro/pathbeam-pro.md). Later, you can switch back to it with `> theme`.

A theme file can carry only its own pictures. It can't bring in other files from your PC or from other computers.

### Fonts a theme names

Shared themes never include font files. They only name a font. If a theme names a font you don't have:

- the font list shows it as "*Font name* (not installed)";
- the editor says: "*Font name* isn't installed on this PC, so Windows' font shows instead. Install it, then reload fonts."

Each community theme's page says which font it uses, and links to a free download when the font doesn't come with Windows. Install the font, then select **Reload fonts** beside the font list.

### Share your theme

Anyone can share a theme. Only using one needs Pathbeam Pro.

1. Make your theme in **Settings → Appearance → Custom**.
2. Select **Export…** beside **Import…** in My themes.
3. Take a screenshot of the search window with something typed in it, cropped to the window, as a PNG.
4. Add a folder for your theme to the repository, with the exported file, the screenshot and a short description, and open a pull request. You can do all of it on GitHub's website.

The repository's [guide to sharing a theme](https://github.com/MokaPotGames/pathbeam-themes/blob/main/CONTRIBUTING.md) lists exactly what to include. Some things to know first:

- **Fonts** must come with Windows or be free to download. Never include font files.
- **Keep it small.** Aim for under 5 MB in all. Use a 1280 × 720 video, or a JPEG picture about 1920 pixels wide.
- **Your pictures and videos must be yours to share**, and suitable for everyone. Shared themes are under the CC BY 4.0 licence.

## Themes from a newer Pathbeam

A theme made by a newer version of Pathbeam may use things this version doesn't know. Pathbeam doesn't import or apply such a theme halfway. Instead it says "This theme needs a newer version of Pathbeam." [Update Pathbeam](../getting-started/install.md), then import it again. Themes you make now keep working in later versions.

## Switch themes from search

Type `> theme` in search to list the themes: Pathbeam's own, your custom theme and My themes. Type a theme's name to find it, such as `> dark` or `> forge`.

Move through the list with <kbd>↓</kbd> and <kbd>↑</kbd>, and each theme shows as you reach it. Press <kbd>Enter</kbd> to keep the one shown. Search stays open, so you can see it. To go back to the theme you had, move away from the themes or close search.

- The theme you're using is marked **In use**.
- Pro themes and custom themes are listed without Pro too, but choosing one says it needs Pathbeam Pro.
- With Pro, a theme from My themes takes your custom theme's place. If your custom theme isn't in My themes yet, Pathbeam saves it there first and tells you its name, so nothing is lost.

See [Commands, windows and themes](../search/commands-and-windows.md) for more you can do with `>`.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/search-themes.webp">
  <img src="../images/light/search-themes.webp" alt="&quot;> theme&quot; in the search window, listing themes" width="916">
</picture>

## Themes made by an assistant

An AI assistant connected to Pathbeam can make a theme for you from a description, pictures, videos and effects included. It goes into My themes and opens in Settings, or in the Theme editor if it's open, for you to look at. [AI assistants (MCP)](../advanced/ai-assistants.md#themes-made-by-an-assistant) explains how.

---

[← Web search providers](web-search.md) · [Contents](../README.md) · [Languages →](languages.md)
