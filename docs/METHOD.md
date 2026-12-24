# How the games were tested

1. **Get into real gameplay.** A title screen is not a pass. Each game was controlled for about two minutes or more.
2. **Look at the picture.** Numbers alone hide black characters and missing objects, so every measurement has screenshots.
3. **Measure the same place** before and after. If possible, switch only the one change on and off in the same session.
4. **Find what waits for what.** Many slow scenes had free CPU and GPU time. The time was lost where one waits for the other.
5. **Write down what was not proven**, for example hardware that was not available.

Watch the background load. With another program using the whole CPU, Layton fell from 30 to 11-30 fps and Zelda to 15, with the same build.

With all fixes together, Layton ran for 30 minutes without a crash and with constant memory use, and Zelda, Metroid Prime, Scarlet and Sword were checked again by eye. The other games were tested with earlier states of the patch and not all repeated.

**Windows PC:** Core i7-8700, GeForce GTX 1070 8 GB, 32 GB RAM, Windows 11, Vulkan, firmware 23.5.0. AMD, Intel and Linux were not tested.

**Mac:** MacBook Air M1, 8 GB, macOS 14.6.1, MoltenVK 1.4.2. Results are in the [README](../README.md#compatibility).
