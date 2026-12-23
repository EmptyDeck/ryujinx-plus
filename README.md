# ryujinx-plus

[한국어](README.ko.md)

Fixes for the Switch emulator Ryujinx (Ryubing Canary 1.4.18), found by playing games and looking for what is wrong or slow. Unofficial, not connected to the Ryujinx or Ryubing teams.

![Metroid Prime before](screenshots/metroid_black_before.jpg)
*Metroid Prime Remastered before the fix: Samus and the ship are black. [After](screenshots/metroid_fixed_after.jpg)*

## What was fixed

| Game | Problem | Result |
|---|---|---|
| [Layton and the New World of Steam](games/layton-new-world-of-steam.md) | names rejected, 17 fps, flickering, clicks in the wrong place, crash | playable, 29.8 fps |
| [Zelda: Breath of the Wild](games/zelda-breath-of-the-wild.md) | drops below 30 fps | standing 27-28 → 30 fps, running 24.5-27.9 → 28.4-29.6 |
| [Metroid Prime Remastered](games/metroid-prime-remastered.md) | characters completely black | correct picture, 59 fps |
| [Pokémon Scarlet](games/pokemon-scarlet.md) | opening movie freezes with wrong colours | movie plays correctly |
| [Pokémon Sword](games/pokemon-sword.md) | 25.7 fps outdoors, random crash | 30 fps, crash not seen again |
| [Super Mario Party Jamboree](games/super-mario-party-jamboree.md) | GPU thread waits on visibility checks | less load: 40% → 25% in one minigame |
| [Nintendo Switch Sports](games/nintendo-switch-sports.md) | hangs after the first screen, motion sensors not accepted | a whole tennis match at 60 fps |

[Ten more games](games/no-patch-needed.md) were played and needed no fix of their own.

Most fixes are general and may help other games. Only the click correction is limited to one title.

## Use it

There is one patch with all changes: [`patches/ryujinx-canary-1.4.18.patch`](patches/ryujinx-canary-1.4.18.patch). See [how to build](docs/BUILD.md) and [how the games were tested](docs/METHOD.md).

No games, keys or firmware are included, and none can be requested here.

## Not proven yet

- Only tested on one PC (GTX 1070, Windows 11, Vulkan). No AMD, Intel, Linux or macOS.
- The OpenGL parts were compiled but not run.
- Motion was tested with simulated movement, not with a real Joy-Con.
- The cause of the Layton flicker is the most likely explanation, not a proven one.

## License

MIT, like Ryujinx. See [LICENSE.txt](LICENSE.txt). Game pictures belong to their owners and only show the test results.
