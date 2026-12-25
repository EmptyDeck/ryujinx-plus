# ryujinx-plus patcher for the official Ryujinx Canary 1.4.18 (Windows x64).
# Changes only Ryujinx.exe. Keeps the original next to it. Never touches games, keys or saves.
param([string]$Path = '', [switch]$Restore)
$ErrorActionPreference = 'Stop'
$OldHash = '875ffdebabf4608a1d1e3700b2eb779ca4dcb1c9a5fa84059e358e348b3b4247'
$NewHash = '4500c1c7556d0241a80885cc9dcd0150390e05746b65e831c270781580145103'
$NewSize = 75666901
$BackupName = 'Ryujinx.official-1.4.18.exe'

function Get-Sha([string]$f) { (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash.ToLowerInvariant() }
function Stop-With([string]$en, [string]$ko) { Write-Host ''; Write-Host $en -ForegroundColor Red; Write-Host $ko -ForegroundColor Red; exit 1 }

$tmp = $null
try {
    if (-not $Path) {
        Add-Type -AssemblyName System.Windows.Forms
        $d = New-Object System.Windows.Forms.OpenFileDialog
        $d.Title = 'Select your Ryujinx.exe (Canary 1.4.18)'
        $d.Filter = 'Ryujinx.exe|Ryujinx.exe|Programs (*.exe)|*.exe'
        if ($d.ShowDialog() -ne 'OK') { Stop-With 'Cancelled. Nothing was changed.' '취소했습니다. 바뀐 것은 없습니다.' }
        $Path = $d.FileName
    }
    if (Test-Path -LiteralPath $Path -PathType Container) { $Path = Join-Path $Path 'Ryujinx.exe' }
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { Stop-With "File not found: $Path" "파일이 없습니다: $Path" }
    $Path = (Resolve-Path -LiteralPath $Path).ProviderPath
    $dir = Split-Path -Parent $Path
    $backup = Join-Path $dir $BackupName
    Write-Host "Ryujinx: $Path"

    if (Get-Process | Where-Object { $_.Path -eq $Path }) { Stop-With 'Ryujinx is running. Close it and try again.' '류진스가 실행 중입니다. 끄고 다시 실행하세요.' }

    $have = Get-Sha $Path
    if ($Restore) {
        if ($have -eq $OldHash) { Write-Host 'This is already the official version. / 이미 공식 버전입니다.' -ForegroundColor Green; exit 0 }
        if ($have -ne $NewHash) { Stop-With 'This is not the version made by this patcher. Nothing was changed.' '이 패치로 만든 버전이 아닙니다. 바뀐 것은 없습니다.' }
        if (-not (Test-Path -LiteralPath $backup) -or (Get-Sha $backup) -ne $OldHash) { Stop-With "No valid backup: $backup" "쓸 수 있는 백업이 없습니다: $backup" }
        $tmp = "$Path.tmp"
        Copy-Item -LiteralPath $backup -Destination $tmp -Force
        if ((Get-Sha $tmp) -ne $OldHash) { Stop-With 'The copy is damaged. Nothing was changed.' '복사본이 손상되었습니다. 바뀐 것은 없습니다.' }
        Move-Item -LiteralPath $tmp -Destination $Path -Force
        Write-Host 'Restored the official version. / 공식 버전으로 되돌렸습니다.' -ForegroundColor Green
        exit 0
    }

    if ($have -eq $NewHash) { Write-Host 'Already patched. / 이미 패치되어 있습니다.' -ForegroundColor Green; exit 0 }
    if ($have -ne $OldHash) {
        Stop-With 'This is not the official Ryujinx Canary 1.4.18 for Windows x64. Nothing was changed.' '공식 류진스 카나리 1.4.18(Windows x64)이 아닙니다. 바뀐 것은 없습니다.'
    }

    Write-Host 'Patching... / 패치하는 중...'
    $old = [IO.File]::ReadAllBytes($Path)
    $in = [IO.File]::OpenRead((Join-Path $PSScriptRoot 'windows.delta'))
    $gz = New-Object IO.Compression.GZipStream($in, [IO.Compression.CompressionMode]::Decompress)
    $ms = New-Object IO.MemoryStream
    try { $gz.CopyTo($ms) } finally { $gz.Dispose(); $in.Dispose() }
    $p = $ms.ToArray()
    if ([Text.Encoding]::ASCII.GetString($p, 0, 4) -ne 'RXP1') { throw 'bad patch file' }
    $n = [BitConverter]::ToInt32($p, 4)
    $lit = New-Object 'int[]' $n; $off = New-Object 'int[]' $n; $len = New-Object 'int[]' $n
    [Buffer]::BlockCopy($p, 8, $lit, 0, 4 * $n)
    [Buffer]::BlockCopy($p, 8 + 4 * $n, $off, 0, 4 * $n)
    [Buffer]::BlockCopy($p, 8 + 8 * $n, $len, 0, 4 * $n)
    $new = New-Object 'byte[]' $NewSize
    $q = 8 + 12 * $n; $w = 0
    for ($i = 0; $i -lt $n; $i++) {
        $k = $lit[$i]; if ($k) { [Buffer]::BlockCopy($p, $q, $new, $w, $k); $q += $k; $w += $k }
        $k = $len[$i]; if ($k) { [Buffer]::BlockCopy($old, $off[$i], $new, $w, $k); $w += $k }
    }
    $tmp = "$Path.tmp"
    [IO.File]::WriteAllBytes($tmp, $new)
    if ((Get-Sha $tmp) -ne $NewHash) { throw 'the result does not match' }

    if (-not (Test-Path -LiteralPath $backup) -or (Get-Sha $backup) -ne $OldHash) {
        Copy-Item -LiteralPath $Path -Destination $backup -Force
        if ((Get-Sha $backup) -ne $OldHash) { throw 'could not make the backup' }
    }
    Move-Item -LiteralPath $tmp -Destination $Path -Force
    Write-Host ''
    Write-Host 'Done. Start Ryujinx as usual. / 끝났습니다. 평소처럼 류진스를 켜세요.' -ForegroundColor Green
    Write-Host "Original kept as / 원본: $backup"
    Write-Host 'The first start of each game rebuilds its shaders and is slower.'
    Write-Host '게임마다 처음 한 번은 셰이더를 다시 만들어서 느립니다.'
    exit 0
}
catch { Stop-With "Failed: $($_.Exception.Message). Your Ryujinx.exe was not changed." '실패했습니다. Ryujinx.exe는 바뀌지 않았습니다.' }
finally { if ($tmp -and (Test-Path -LiteralPath $tmp)) { Remove-Item -LiteralPath $tmp -Force } }
