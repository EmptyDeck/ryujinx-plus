# The Legend of Zelda: Breath of the Wild

`01007EF00011E000`

| Great Plateau, same place | Before | After |
|---|---|---|
| Standing | 27.2 to 28.3 fps (min 21.8) | 29.9 to 30.1 fps (min 29.0) |
| Running | 24.5 / 27.9 fps (min 19.1) | 28.4 / 29.6 fps (min 23.3) |
| GPU emulation thread | about 26 ms per frame | about 21 ms per frame |

The game is capped at 30 fps and drops to 20 when it is late, so small delays are very visible.

![field](../screenshots/zelda_v29.jpg)

## Slow buffer lookup

- **How it was found:** the scene has about 5,200 draws per frame, and one emulation thread is the limit.
- **Cause:** for every buffer of every draw, `BufferCache` did a binary search through the list of all buffers.
- **Fix:** a small table remembers recently used buffers by page. It is only used by the GPU thread and is cleared when the list changes.
- **File:** `BufferCache.cs`
- **Check:** under equal background load 21.5 fps before, 25.5 after, and 20.6 with only this change switched off.

## Smaller changes on the same path

These save work, but no separate fps gain was measured:

- Setting the same graphics state again no longer hashes it to find the same pipeline (`PipelineBase.cs`).
- Vulkan fences are reused instead of created and destroyed for every command buffer (`FenceHolder.cs`, `CommandBufferPool.cs`).
- Buffer handles are read without a lock (`BufferMap.cs`), and memory protection changes can run in parallel on Windows (`PlaceholderManager.cs`).
- The FSR filter no longer creates its texture again on every frame (`FsrScalingFilter.cs`).

## Tried without success

- .NET tiered PGO: less CPU time, same fps.
- Showing late frames on the next VSync: no effect.
- Other Vulkan flush timers: the default was best.
