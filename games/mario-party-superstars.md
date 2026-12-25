# Mario Party Superstars

`01006FE013472000`

| Yoshi's Tropical Island, overview (Windows PC) | Before | After |
|---|---|---|
| CPU busy with other programs (4 rounds each) | 19.5-23.5 fps | 45.6-56.4 fps |
| PC idle (2 rounds each) | 58.2-58.5 fps | 59.6-60.0 fps |
| Load of the GPU thread, PC idle | 72% | 32% |

Measured in the same scene by switching the change on and off. The gain depends on how busy the CPU is. On the M1 Mac the game already ran at 60 fps.

## 1. Every draw checked the whole texture list

- **How it was found:** about 21 fps while the graphics card was only 40% busy.
- **Cause:** the game hands over all its textures as one long list. For every draw, Ryujinx walked through the whole list to see if a texture had been deleted or changed.
- **Fix:** a global number goes up whenever a texture changes. The list is only walked again if that number is different. The check whether old descriptor sets are free is done once per command buffer instead of once per draw.

## 2. One thread waited for a lock it did not need

- **Cause:** when the game reads data back from the graphics card, one thread waited for the card while holding a lock. The thread that sends the draws needed the same lock and had to wait as well (36% of its time on a board).
- **Fix:** wait first, then take the lock and look the data up again.
- **Result:** load of that thread 97% → 78%. No extra fps on its own.
- **File:** `BufferModifiedRangeList.cs`

Two players on one screen were tested on both machines with simulated controllers.
