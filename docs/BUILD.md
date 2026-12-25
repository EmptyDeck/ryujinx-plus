# Build

You need Git and the .NET 10 SDK.

```
git clone https://git.ryujinx.app/Ryubing/Ryujinx.git
cd Ryujinx
git checkout a33bbeead07cfdfed54f5a18f72392c688d8e280
git apply ../ryujinx-plus/patches/ryujinx-canary-1.4.18.patch
dotnet publish src/Ryujinx/Ryujinx.csproj -c Release -r win-x64 --self-contained true -o build
```

If the commit is not found, fetch the full history (no `--depth`). On other versions the patch may not apply without changes.

- The shader cache of every game is translated again once, because the shader translator changed. The first start is slower.
- Back up your saves before you try a self-built emulator.

## Making a new patcher

[`patcher/makedelta.py`](../patcher/makedelta.py) compares an official program with a fixed one (`pip install bsdiff4`):

```
python patcher/makedelta.py official/Ryujinx.exe build/Ryujinx.exe patcher/windows/files/windows.delta
python patcher/makedelta.py official/Ryujinx build/Ryujinx patcher/macos/files/macos-arm64.delta
```

Then put the new SHA-256 values into `patch.ps1` (also the size) and `patch.sh`. For the Mac, first run `install_name_tool -add_rpath @executable_path/../Frameworks/` on the new program. A build can contain the folder names of the computer it was made on, so check it before sharing.
