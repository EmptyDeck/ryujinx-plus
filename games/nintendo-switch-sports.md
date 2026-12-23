# Nintendo Switch Sports

`0100D2F00D5C0000`, update 1.5.0

| | Before | After |
|---|---|---|
| After the wrist strap screen | GPU at 99%, emulator hangs | main menu, 60 fps |
| Joy-Con calibration | never finishes | finishes |
| Tennis | not reachable | a whole match, 59.9 fps |

"Before" is a build with the fixes for the other games, but without these two. The hang matches [upstream issue #55](https://github.com/Ryubing/Issues/issues/55).

![tennis](../screenshots/sports_play.jpg)

## 1. The GPU never finishes

- **How it was found:** the shaders of the first frames were dumped and read. A geometry shader counts the visible triangles, and that number is used for the next draw.
- **Cause:** before counting, a small vertex shader sets the number back to 0. It does that through raw GPU addresses that it reads from a buffer. Ryujinx cannot translate such an address, so it silently left the write out. The number only grew, until one draw had billions of points.
- **Fix:** the shader translator recognises this pattern ("write a constant to an address from a list") and, instead of dropping the write, passes a description to the draw code, which does the writes itself before the draw.
- **Files:** `GlobalToStorage.cs`, `PointerStoreDescriptor.cs`, `ResourceManager.cs`, `DrawManager.cs`, `StateUpdater.cs`, `DiskCacheHostStorage.cs`; 8 and 16 bit stores in `InstEmit.cs` no longer use a retry loop
- **Limits:** only constants, only vertex shaders, only draws without an index buffer. This is **not** general support for global memory in shaders.

## 2. Motion sensors

- **Symptom:** "Lay the Joy-Con controllers on a flat surface" stays forever. Later: "Your Joy-Con's connection is unstable", and swings do nothing.
- **Causes:**
  1. The time between two sensor samples was always reported as 0, so "hold still for a moment" never ended.
  2. Samples were sent at irregular times. A real Joy-Con sends one every 5 ms, and the game treats anything else as a bad connection.
  3. If the game wants a pair of Joy-Cons but another controller type is configured, the right one got no data.
- **Fix:** exactly one sample per 5 ms of real time, with the correct time value, and both sides get data.
- **File:** `NpadDevices.cs`
- **Not tested:** a real Joy-Con. The match was played with simulated arm movement.
