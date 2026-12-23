# Pokémon Scarlet

`0100A3D008C5C000`, update 1.1.0. Outdoors: 29.8 fps (5% low 28.6, the game is capped at 30).

| Opening movie before | After |
|---|---|
| ![before](../screenshots/scarlet_movie_before.jpg) | ![after](../screenshots/scarlet_movie_after.jpg) |

## The movie freezes while its colours go on

- **Symptom:** the brightness part of the picture stops at a random moment, the colour part keeps playing.
- **Cause:** a race between two threads. When the video decoder writes a picture, a memory region is marked "changed" and the texture is told about it. The GPU thread could clear the mark exactly in between. The mark then stayed set but the message was lost, and because it was already set, no message was ever sent again.
- **Fix:** checking and setting the mark is now one atomic step, and a memory barrier was added where the texture reads it.
- **Files:** `RegionHandle.cs`, `ConcurrentBitmap.cs`, `MemoryTracking.cs`, `Texture.cs`
- **Check:** a debug test compared the memory with the last upload. Before, it found textures that stayed old for more than 300 uses. After, none stayed stuck.

This can affect any game that writes textures from the CPU or the video decoder.

## Found on the way

The VP9 delta Q values are signed on the hardware and were read as unsigned (`PictureInfo.cs`). This movie does not use them, so no visible change was seen.
