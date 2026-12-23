# Super Mario Party Jamboree

`0100965017338000`

| | Before | After |
|---|---|---|
| Average | 56.2 fps | 57.6 fps (5% low 44.5, loading included) |
| GPU thread load, board | 66% | 58% |
| GPU thread load, Cookie Cutters minigame | 40% | 25% |

The load values were measured in the same scene by switching the change on and off.

![board](../screenshots/jamboree_play.jpg)

## Waiting for "is this visible?"

- **How it was found:** 35% of the GPU thread time was spent waiting in `CounterQueue.FlushTo`.
- **Cause:** the game says "draw this only if these two pixel counters are different". Ryujinx could not give that to the graphics card, so it waited for the GPU and compared on the CPU, for every such draw.
- **Fix:** if the two counters directly follow each other, their difference is just the result of the last query. The graphics card can check that alone with `VK_EXT_conditional_rendering`.
- **Files:** `ThreadedPipeline.cs`, `ThreadedCounterEvent.cs`, Vulkan `PipelineFull.cs`, `PipelineBase.cs`, `CounterQueue.cs`, `CounterQueueEvent.cs`, `VulkanInitialization.cs`
- **Limits:** devices without the extension and OpenGL work as before. Only tested on NVIDIA.
