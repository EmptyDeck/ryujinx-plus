# Metroid Prime Remastered

`010012101468C000`

| | Before | After |
|---|---|---|
| Samus, ship, arm cannon | completely black | correct light |
| Speed | not measured | 59.3 fps (5% low 57.3) |

| Before | After |
|---|---|
| ![before](../screenshots/metroid_black_before.jpg) | ![after](../screenshots/metroid_fixed_after.jpg) |

## Black characters

- **How it was found:** the buffers and textures of one black draw were dumped and compared. The light values in the buffer were all 0. They come from a vertex shader that reads six large 3D light textures.
- **Cause:** those textures are sparse: only the parts with data have memory. Ryujinx refused a texture if its *first* page had no memory, although the rest did. Every read returned 0, so there was no light.
- **Fix:** a texture with an unmapped start is only refused if its format is not valid either. Refused textures are checked again after new memory was mapped. `MemoryManager.TranslateFirstMapped` also returned the page after the first mapped one; that is corrected.
- **Files:** `TexturePool.cs`, `MemoryManager.cs`

The first start needs a few minutes to build shaders.
