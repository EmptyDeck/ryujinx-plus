# ryujinx-plus

**English** | [한국어](README.ko.md)

Game fixes for the Switch emulator Ryujinx (Ryubing Canary 1.4.18). **Current work is based on an M1 Mac** (MacBook Air, 8 GB). Unofficial, not connected to the Ryujinx or Ryubing teams.

| | M1 Mac | Windows PC |
|---|---|---|
| Machine | MacBook Air M1, 8 GB, macOS 14.6.1, MoltenVK 1.4.2 | i7-8700, GTX 1070, Windows 11, Vulkan |
| Patch | [same patch](patches/ryujinx-canary-1.4.18.patch) | [available](patches/ryujinx-canary-1.4.18.patch) |
| Highlights | black world in Metroid Prime, Animal Crossing title crash, audio crackling | Layton 17 → 29.8 fps, Sword outdoors 25.7 → 30 fps, Zelda standing 27-28 → 30 fps |

## Install (no build needed)

You need the **official Ryujinx Canary 1.4.18** ([download](https://git.ryujinx.app/Ryubing/Canary/releases/tag/1.4.18)). Get the patcher from [Releases](../../releases).

- **Windows x64:** extract the zip, double-click `Patch.bat`, choose your `Ryujinx.exe`. Undo with `Restore.bat`.
- **Apple Silicon Mac:** in Terminal type `bash `, drag in `patch.sh`, press Enter, choose your `Ryujinx.app`. Undo by adding `--restore`.

**[Step-by-step guide and troubleshooting](docs/INSTALL.md)**

The patcher checks the version first, keeps the original, and changes nothing if a check fails. It does not touch games, keys or saves. Other versions are refused. The patched version does not update itself.

## Before and after (Windows PC)

| Before | After |
|---|---|
| ![Metroid Prime before: Samus is black](docs/images/win-metroid-before.jpg) | ![Metroid Prime after: Samus is lit](docs/images/win-metroid-after.jpg) |

*[Metroid Prime Remastered](games/metroid-prime-remastered.md): characters were completely black.*

| Before | After |
|---|---|
| ![Scarlet movie before: frozen picture with wrong colors](docs/images/win-scarlet-before.jpg) | ![Scarlet movie after: plays correctly](docs/images/win-scarlet-after.jpg) |

*[Pokémon Scarlet](games/pokemon-scarlet.md): frames of the opening movie, which froze while its colors went on.*

## On the M1 Mac (after the fixes)

| Metroid Prime Remastered | Animal Crossing | Zelda: BOTW |
|---|---|---|
| ![Metroid Prime on M1](docs/images/m1-metroid.jpg) | ![Animal Crossing title screen on M1](docs/images/m1-animal-crossing.jpg) | ![Zelda field on M1](docs/images/m1-zelda.jpg) |
| world was black, now drawn | crashed at this title screen | runs, but see [known issues](#known-issues) |

## Compatibility

**OK** played · **Partial** plays with problems · **Re-check** passed on an earlier Mac build, not yet repeated · `—` not tested

| Game | M1 Mac | Windows PC |
|---|---|---|
| [Metroid Prime Remastered](games/metroid-prime-remastered.md) | **OK** 60 fps | **OK** 59.3 fps |
| Animal Crossing: New Horizons | **OK** ~29 fps | **OK** 30 fps |
| [Pokémon Scarlet](games/pokemon-scarlet.md) | **OK** 30 fps (open field not seen) | **OK** 29.8 fps |
| [Pokémon Sword](games/pokemon-sword.md) | **OK** 29-30 fps | **OK** 30 fps |
| Pokémon Legends: Arceus | **OK** 29-30 fps (open field not seen) | **OK** 29.8 fps |
| [Super Mario Party Jamboree](games/super-mario-party-jamboree.md) | **OK** 53-60 fps | **OK** 57.6 fps |
| Super Mario Maker 2 | **OK** 60 fps | **OK** 59.6 fps |
| Ace Attorney Investigations Collection | **OK** 60 fps | **OK** 57.7 fps |
| Apollo Justice: Ace Attorney Trilogy | **OK** 30 fps | **OK** 29.9 fps |
| Layton's Mystery Journey DX | **OK** 55 fps | **OK** 60 fps |
| [Zelda: Breath of the Wild](games/zelda-breath-of-the-wild.md) | **Partial** 25-28 fps in the field, Hypervisor off | **OK** 30 fps standing, 28.4-29.6 running |
| [Nintendo Switch Sports](games/nintendo-switch-sports.md) | **Partial** volleyball 27 fps | **OK** 60 fps (tennis) |
| [Layton and the New World of Steam](games/layton-new-world-of-steam.md) | **Re-check** 29.9 fps | **OK** 29.8 fps |
| Super Mario Bros. Wonder | **Re-check** 57.3 fps median, first run | **OK** 59.8 fps |
| Captain Toad: Treasure Tracker | **Re-check** 60 fps | **OK** 59.8 fps |
| Kirby and the Forgotten Land | **Re-check** 30 fps median | **OK** 29.8 fps |
| Phoenix Wright: Ace Attorney Trilogy | **Re-check** 60 fps | **OK** 59.9 fps |
| Max: The Curse of Brotherhood | **Re-check** 30 fps | **OK** 29.8 fps |
| Super Mario Odyssey | **OK** 60 fps (two players) | **OK** 60 fps (two players) |
| Super Mario 3D World | **OK** 60 fps (two players) | **OK** 60 fps (two players) |
| Mario Kart 8 Deluxe | **OK** 60 fps (two players) | **OK** 60 fps (two players) |
| New Super Mario Bros. U Deluxe | **OK** 60 fps (two players) | **OK** 60 fps (two players) |
| [Mario Party Superstars](games/mario-party-superstars.md) | **OK** 60 fps (two players) | **OK** 60 fps (two players) |
| Escape Academy | **OK** 30 fps (two players) | **OK** 25-28 fps (two players) |

Two players on one screen: [games/two-players.md](games/two-players.md).

Screenshots and notes for the Windows games without a fix of their own: [games/no-patch-needed.md](games/no-patch-needed.md).

## What was fixed

**Found on the Mac (in the patch)**

- Crackling audio
- Crash with texture arrays
- Textures that were too tall
- Geometry shaders now run as compute shaders
- Vertex shaders that write to storage now run as compute shaders (the black world in Metroid Prime)
- Wrong types for placeholder vertex attributes
- Lighting seam in Captain Toad
- Animal Crossing crash at the title screen (service registered with wrong port ids; this also affects Windows)

**Windows (in the patch)**

| Game it was found in | Problem |
|---|---|
| [Layton, New World of Steam](games/layton-new-world-of-steam.md) | names rejected, 17 fps, flickering, clicks in the wrong place, crash |
| [Zelda: BOTW](games/zelda-breath-of-the-wild.md) | drops below 30 fps |
| [Metroid Prime Remastered](games/metroid-prime-remastered.md) | black characters |
| [Pokémon Scarlet](games/pokemon-scarlet.md) | opening movie freezes |
| [Pokémon Sword](games/pokemon-sword.md) | 25.7 fps outdoors, random crash |
| [Mario Party Jamboree](games/super-mario-party-jamboree.md) | GPU thread waits on visibility checks |
| [Switch Sports](games/nintendo-switch-sports.md) | hang after the first screen, motion sensors not accepted |
| [Mario Party Superstars](games/mario-party-superstars.md) | about 21 fps on a board: every draw checked the whole texture array |
| [Switch Sports, Mario Party Jamboree](games/two-players.md) | "Add User" did nothing useful, choosing a user for player 2 could crash |

Most fixes are general and may help other games. Only the click correction is limited to one title.

## Build it yourself (Windows)

You need Git and the .NET 10 SDK.

```
git clone https://git.ryujinx.app/Ryubing/Ryujinx.git
cd Ryujinx
git checkout a33bbeead07cfdfed54f5a18f72392c688d8e280
git apply ../ryujinx-plus/patches/ryujinx-canary-1.4.18.patch
dotnet publish src/Ryujinx/Ryujinx.csproj -c Release -r win-x64 --self-contained true -o build
```

Back up your saves first. More notes: [docs/BUILD.md](docs/BUILD.md). How games were tested: [docs/METHOD.md](docs/METHOD.md).

For an Apple Silicon Mac use `-r osx-arm64`. The app must be signed again with the Ryujinx entitlements (ad hoc is enough). The first start of a game after an update rebuilds its shaders and can take a minute.

## Report a problem

[Open an issue](../../issues/new/choose). English and Korean are fine.

## Known issues

**M1 Mac**

- Zelda: BOTW still freezes or crashes with "Use Hypervisor" **on**. Turn it off. Being worked on.
- Switch Sports: far spectators are black, Joy-Con calibration fails.
- Super Mario Maker 2: a save copied from the Windows test crashes the game at the title screen. A new save works.
- Metroid Prime: one orange patterned close-up frame was seen once, not reproduced.
- The Jamboree speed-up does not apply (MoltenVK lacks the needed extension).

**Windows and general**

- Only one Windows PC and one Mac were tested. No AMD, Intel or Linux.
- The OpenGL parts were compiled but not run.
- Motion was tested with simulated movement, not with a real Joy-Con.
- The cause of the Layton flicker is the most likely explanation, not a proven one.

No games, keys or firmware are included, and none can be requested here.

## License

MIT, like Ryujinx. See [LICENSE.txt](LICENSE.txt). Game pictures belong to their owners and only show the test results.
