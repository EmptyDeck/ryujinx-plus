[Back](../README.md) | [한국어](INSTALL.ko.md)

# How to install

This changes the official Ryujinx you already have into the fixed version. There is nothing to build or install.

## What you need

1. **The official Ryujinx Canary 1.4.18**, from the [official download page](https://git.ryujinx.app/Ryubing/Canary/releases/tag/1.4.18).
   - Windows: `ryujinx-canary-1.4.18-win_x64.zip`
   - Apple Silicon Mac (M1 or later): `ryujinx-canary-1.4.18-macos_arm64.app.tar.gz`
2. **The patcher** for your computer, from [Releases](../../../releases).
3. **A backup of your saves.** The patcher does not touch them, but it is wise before changing an emulator.

There is no version for Intel Macs, Linux or Windows on ARM.

## Windows

1. **Extract the whole patcher zip.** Do not run it from inside the zip.
2. Close Ryujinx.
3. Double-click `Patch.bat`. If a blue warning appears, choose **More info > Run anyway**.
4. Choose your `Ryujinx.exe`.
5. When it says `Done`, start Ryujinx as usual.

To undo, double-click `Restore.bat` and choose the same `Ryujinx.exe`. The original is `Ryujinx.official-1.4.18.exe` in the same folder. Keep it, because the undo needs it.

## Apple Silicon Mac

1. If Ryujinx is new, open it once first. Then quit it.
2. Unzip the patcher.
3. Open **Terminal** and type `bash ` with a space after it.
4. Drag `patch.sh` into the Terminal window and press Enter.
5. Choose your `Ryujinx.app`.
6. When it says `Done`, start Ryujinx as usual.

To undo, repeat steps 3 and 4, but add ` --restore` before you press Enter. The original is in `ryujinx-plus-backup` in your home folder.

## After patching

- The first start of each game is slow because its shaders are built again. Later starts are faster.
- The patched version does not update itself. To use a newer official version, download it. It will not have these fixes.
- On a Mac, turn off "Use Hypervisor" for Zelda: Breath of the Wild.

## If something goes wrong

In every case below, your Ryujinx is left unchanged.

| Message | What to do |
|---|---|
| This is not the official Ryujinx Canary 1.4.18 | Download exactly 1.4.18 from the link above. 1.4.17 or a self-built copy will not work. |
| Ryujinx is running | Close it and try again. |
| Extract the whole zip first | Extract everything, then run it. |
| Failed (Windows) | Download the patcher again. If Ryujinx is inside `Program Files`, move it to another folder. |
| The patch file is damaged (Mac) | Download the patcher again. |
| macOS refused to change the app | Allow Terminal in System Settings > Privacy & Security > App Management. |

## How it works

The patch file holds only the difference between the official and the fixed version. The patcher checks your original, builds the result as a temporary file, checks that too, backs up the original and then swaps them. On a Mac it also signs the app again. It is a plain script, so you can [read it](../patcher).
