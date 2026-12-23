# Pokémon Sword

`0100ABF008968000`

| | Before | After |
|---|---|---|
| Outdoors, after some play | 25.7 fps | 30.0 fps |
| GPU emulation load (FIFO) at that place | 99% | 57% |
| Random crash | after about 5 min | not seen again |

![village](../screenshots/sword_play.jpg)

## Slow outdoors

- **How it was found:** neither the CPU threads nor the GPU were full. They were waiting for each other.
- **Cause:** the game copies about 28 single pixels per frame out of its 1024x1024 shadow map. For each such frame Ryujinx stopped, waited for the GPU, and downloaded and converted the whole 4 MB texture.
- **Fix:** small copies from a texture that the GPU has changed are done on the GPU. This is only used for simple, uncompressed 2D textures, at most 64 lines, and if no other texture is at the destination.
- **Files:** `DmaClass.cs`, `TextureCache.cs`, `TextureGroup.cs`, `BufferCache.cs`, `ITexture.cs` and the Vulkan and OpenGL `TextureView.cs`
- **Not tested:** the OpenGL version.

## The emulator closes by itself

- **Cause:** for local communication the game opens and closes a network socket every 3 to 4 seconds. If another thread was using it at that moment, .NET threw an `ObjectDisposedException` that nobody caught.
- **Fix:** a closed socket now returns the error `EBADF` to the game, like on the console.
- **Files:** `ManagedSocket.cs`, `ManagedSocketPollManager.cs`
