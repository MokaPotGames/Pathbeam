# Game engines

★ Pathbeam Pro. Pathbeam works inside the Unity, Godot and Unreal Engine editors: Open and Save dialogs follow the folder in the editor's file browser, your search shortcut searches the project, and what you choose is shown in the editor. All three are marked Experimental.

## What works in each engine

| | Unity | Godot | Unreal Engine |
|---|---|---|---|
| Works with | The Project window | The FileSystem dock | The Content Browser |
| Open and Save dialogs follow its folder | Yes | Yes | Yes |
| Search with your search shortcut | Yes | Yes | Yes |
| Start typing to search | Yes, in the Project window | Yes, in the dock's folder tree or file list | No |
| The folder menu | Yes | Yes, unless the dock is floating | No |
| What you choose is shown there | Yes | Yes | Folders and assets |
| Add-on Pathbeam adds to the project | A package, `Packages/app.pathbeam.unity` | A plugin, `addons/pathbeam` | A plugin, `Plugins/Pathbeam` |

## Turn it on

1. Open **Settings → Integration**.
2. Under **Game engines ★**, check the switch beside each engine. With Pathbeam Pro, they're on unless you turn them off.
3. Select the arrow beside an engine to choose what Pathbeam does with it:
   - **Open and Save dialogs follow it**
   - **Its folders in “Currently opened folders”**
   - **Its folders in “Recent folders”**
   - **Open search (Double-tap Ctrl)**
   - **Open the folder menu (Middle mouse)**, for Unity and Godot. Unreal Engine doesn't have it.
4. Select **Apply**.

The words in brackets show your own shortcuts, as set in **Settings → Shortcuts**.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/settings-integration-unity.webp">
  <img src="../images/light/settings-integration-unity.webp" alt="Settings → Integration → Game engines, with Unity's options open" width="1156">
</picture>

## Add Pathbeam's add-on to a project

None of the editors tell other programs which folder their file browser shows. So when you open a project without it, Pathbeam offers to add a small add-on of its own. A notice appears in the bottom-right corner, without taking the keyboard from the editor: **Use Pathbeam with** *your project*?

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="../images/dark/unity-notice.webp">
  <img src="../images/light/unity-notice.webp" alt="The &quot;Use Pathbeam with Starfall?&quot; notice Pathbeam shows when Unity opens a project without its add-on" width="424">
</picture>

- **Install** adds the add-on to the project.
- **Not now** closes the notice. Pathbeam asks again the next time the editor opens that project.
- **Don't show again** stops asking, for that project only.

The notice closes by itself after half a minute, unless the pointer is resting on it.

After you install it:

| Engine | What happens |
|---|---|
| Unity | **Installed. Unity is loading it.** Unity picks it up straight away. |
| Godot | **Installed. Restart Godot, or turn it on in Project Settings → Plugins.** Select **Restart Godot**, or **OK** to turn the plugin on yourself. |
| Unreal Engine | **Installed. Restart Unreal to start it.** Select **Restart Unreal**, or **OK** to restart it later. |

Restarting closes the editor the way its own close button does, so it still asks about anything unsaved, then opens the project again.

Each time the editor opens the project, Pathbeam brings the add-on up to date if it needs it. The add-on and Pathbeam pass two small files to each other, in a folder the engine already keeps out of source control: `Library/Pathbeam` in Unity, `.godot/pathbeam` in Godot, and `Saved/Pathbeam` in Unreal Engine.

Without the add-on, Pathbeam only knows which project is open. Search from the editor still keeps to the project, but Pathbeam can't follow or change the editor's folder.

## Search from the editor

Press your search shortcut (double-tap <kbd>Ctrl</kbd> unless you've changed it) in the editor. In Unity and Godot you can also just start typing in the file browser, with **Type in a file list to search** on in **Settings → General**.

- **It keeps to the project.** Search from the editor leaves out files from elsewhere, apps and Control Panel tasks. Your commands still work.
- **It leaves out what the engine makes for itself:**
  - Unity: Library, Temp, Logs and the like, `.meta` files, and the `.csproj` files Unity writes.
  - Godot: the `.godot` folder, and the `.import` and `.uid` files Godot keeps beside your files.
  - Unreal Engine: `Binaries`, `Intermediate`, `Saved`, `DerivedDataCache` and `Build`, in the project and in each plugin.
- **The engine's own kinds of file come first.** This isn't a setting.
  - Unity: prefabs, then scripts and scenes, then assets such as ScriptableObjects, materials, animations and shaders, then models, textures and audio.
  - Godot: scenes, then scripts, then resources and shaders, then models, textures and audio.
  - Unreal Engine: assets and levels, then C++ files, then configuration, then the files assets are imported from.
- **What you choose is shown in the editor.**
  - Unity: a folder opens in the Project window, and a file is selected and pointed out.
  - Godot: the folder or file is shown in the FileSystem dock.
  - Unreal Engine: a folder or asset is shown in the Content Browser, in the project's Content folder or a plugin's. Code, configuration and other files open as they would anywhere.
  - Anything outside the project opens as usual.
- **Projects outside your search locations**, such as one on a USB drive, still work. Search from the editor lists the whole project as it opens. That list is only for searches from that editor, and is let go after ten minutes without one.

## Good to know about each engine

### Unity

- Open your project from Unity Hub, as usual. That's how Pathbeam knows which project the editor has open.
- Typing in Unity's own search box, or while renaming, stays with Unity.

### Godot

- Pathbeam knows the project from the editor's `--path`, or the `project.godot` it was opened with. A game you run from the editor doesn't count.
- Pathbeam turns its plugin on in `project.godot`, for the next time the project opens. In an editor that's already open, restart Godot or turn the plugin on once in **Project Settings → Plugins**.
- The folder menu needs the FileSystem dock docked in Godot's window. A floating dock doesn't get it.
- Typing in Godot's filter boxes, a rename or a dialog stays with Godot.

### Unreal Engine

- The folder menu doesn't open over the Content Browser: Unreal doesn't tell other programs where its panels are.
- Typing doesn't start a search, as Unreal's own shortcuts are single keys.
- Pathbeam's plugin is written in Unreal's Python. It turns on Unreal's Python and Editor Scripting Utilities plugins for the editor.
- If you turn Pathbeam's plugin off in the project's plugins, Pathbeam offers it again, and **Install** turns it back on.

> [!NOTE]
> Game engine support is experimental. If something doesn't work as described, please [open an issue](https://github.com/MokaPotGames/Pathbeam/issues/new/choose) and say which engine and version you use.

---

[← File managers](file-managers.md) · [Contents](../README.md) · [FAQ →](../help/faq.md)
