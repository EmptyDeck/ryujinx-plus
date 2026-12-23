# Professor Layton and the New World of Steam

`01007E301AA90000`, v1.0.1

| | Before | After |
|---|---|---|
| Name entry | every name rejected as a prohibited word | works |
| Garden in front of the mansion | 17.2 fps | 29.8 fps (5% low 29.5) |
| Objects vanish for single frames | often | none in 114 quick shots |
| Mouse and touch position while docked | shifted up and left | exact |
| Crash after long play | once, after 1 h 50 min | not seen again |

Needs `Ignore Missing Services` turned on in Ryujinx.

## 1. Every nickname is rejected

- **Cause:** the game calls two newer commands of the word filter service `ngc`, `Check2` (4) and `Mask2` (5). They were missing, and with missing services ignored the unset result meant "prohibited".
- **Fix:** both commands are added. They have the same layout as `Check` and `Mask`, so they call those.
- **File:** `Ngc/Ipc/Service.cs`

## 2. Low frame rate

- **How it was found:** the GPU was not the limit. Profiling showed the emulator going through the whole texture pool again and again.
- **Cause:** the game (Unreal Engine) uses a bindless array of buffer textures with 524,288 slots. On every change of the texture pool, the complete array was rebuilt, and all host descriptors were written again.
- **Fix:** only descriptors that really changed are read again, the host array is only updated if an entry is different, and slots behind the last used one are skipped.
- **Files:** `TextureBindingsArrayCache.cs`, `Pool.cs`, `TexturePool.cs`, Vulkan `TextureArray.cs`, `TextureBuffer.cs`

## 3. Flickering: objects disappear for one frame

- **Cause (most likely):** the game asks the GPU "how many pixels of this object were visible?" and hides it if the answer is 0. Ryujinx signals the game before the host GPU is finished, so the game could read an old 0. The fix is built on this explanation; the old value was not caught in the act.
- **Fix:** until the real result arrives, a growing non-zero value is written, so the object counts as visible. A late result can no longer overwrite a newer one.
- **Files:** `SemaphoreUpdater.cs`, `CounterCache.cs` (the first entry of the list was also never found: `index > 0` instead of `>= 0`)
- **Check:** 55 quick shots of a still scene, then 59 with six extra busy CPU threads, compared automatically. Only smoke and walking people changed.

## 4. Clicks land in the wrong place

- **How it was found:** clicks were sent to the window at known positions and compared with the ripple that the game draws. Magenta: clicked. White: what the game saw.

  ![before](../screenshots/layton_click_before.jpg)

  | Clicked | Game saw |
  |---|---|
  | 640, 166 | 426, 110 |
  | 320, 360 | 213, 240 |
  | 640, 710 | 426, 474 |

  Always exactly 2/3.
- **Cause:** the touch panel always reports 1280x720. While docked, this game compares that with its 1920x1080 screen without converting. Nobody can touch the screen of a docked console, so the bug is invisible there.
- **Fix:** the position is multiplied by 1.5 for this title while docked mode is on. Other games are untouched.
- **File:** `TouchScreenManager.cs`

  ![after](../screenshots/layton_click_after.jpg)

## 5. Crash: "An item with the same key has already been added"

- **Cause:** two different textures can have the same descriptor. The short term texture cache did not expect that.
- **Fix:** the newer one replaces the older one, and removing the old one leaves the new one alone.
- **File:** `AutoDeleteCache.cs`
