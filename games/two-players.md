# Two players on one screen

Tested on 2026-12-25 with two **simulated** controllers.

| Game | Tested | Windows PC | M1 Mac |
|---|---|---|---|
| Mario Kart 8 Deluxe | split-screen race | 60 fps | 60 fps |
| Super Mario Odyssey | Mario and Cappy | 60 fps | 60 fps |
| Super Mario 3D World | map and level | 60 fps | 60 fps |
| New Super Mario Bros. U Deluxe | level | 60 fps | 60 fps |
| Mario Party Superstars | board, turn order | 60 fps | 60 fps |
| Escape Academy | split screen, both players moving | 25-28 fps (cap 30) | 30 fps |
| Super Mario Bros. Wonder | level | 56-60 fps | — |
| Kirby and the Forgotten Land | co-op | 30 fps (cap) | — |
| Captain Toad: Treasure Tracker | co-op | 60 fps | — |
| Super Mario Party Jamboree | board, both roll the dice | 58-60 fps | — |
| Super Mario Maker 2 | Coursebot, Play Together | 60 fps | — |
| Nintendo Switch Sports | volleyball, tutorial of player 2 only | 60 fps | — |

`—` not tested with two players. Also not tested: pairs of real controllers, three or more players, Animal Crossing party play, online play.

## Tips

- Set up **both** players in Settings > Input first. Each needs their own controller.
- **Escape Academy:** player 1 chooses Ready first. Then player 2 presses A. Otherwise the game starts for one player.

## What was fixed

- **"Add User" stopped Switch Sports.** The game was told that adding users is not allowed, and there was no screen for it. Now the emulator asks for a name and creates the user.
- **Mario Party Jamboree crashed** when player 2 was linked again after unlinking. The emulator offered the user that player 1 was already using. Users that the game excludes are no longer offered.
- **Users without a picture crashed the game** that loaded them, because the path of the default picture was wrong.
