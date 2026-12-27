[CmdletBinding()]
param(
    [string]$PartsDir = $PSScriptRoot,
    [string]$Output = ""
)

$ErrorActionPreference = 'Stop'
$baseName = 'gears-and-flesh-0.51-beta.mrpack'
$expectedFull = 'd51452f1d59b2a154b224b877cf1435765c29edbafc5e6efaa87f9616ed023e9'
$expectedSizes = @(95000000, 95000000, 95000000, 95000000, 95000000, 95000000, 95000000, 95000000, 81599521)
$expectedHashes = @(
    '365c52abf213340416c0743fd009b4ee56d037fd2449143504a54e59b73b00d5',
    '17f2d18c900b92e98e918781cc46d6c14a2120260e7697548af7de65ba5884b1',
    '0696950b8a910936ed77f3cebbf4e67672c6793b39e2a56d8fdac432527d99f0',
    '9248d52627fdacd4dab6f51732c6a88fdc31acddd7fdf6d7a5148a4da2426544',
    'f4636cd2539253e1f0b8aa81adee1721535291d098352d9c89f8f7962c25f981',
    '9489a4222f153266428a3b7e43854000c27f9b1e201870e1e7f5a2ea2efb37ea',
    '6ed57ce169d5493aa2a22116f4111810a4e1a7b2a5292f34d7358b06a1dc40e5',
    'fe27d9911154829a2a9290b21bc70e3dc09b8f64c64e31005bd7ed2284aea68f',
    'e591d22e30cd285467564e1de222468641c696bc38f87f2900f3cdf852414d10'
)

if (-not $Output) { $Output = Join-Path $PartsDir $baseName }
$parts = @()
Write-Host '正在校验 9 个分卷...'
for ($i = 0; $i -lt 9; $i++) {
    $name = '{0}.{1:D3}' -f $baseName, ($i + 1)
    $path = Join-Path $PartsDir $name
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
        throw "缺少分卷：$name。请把完整的 9 个分卷下载到 $PartsDir"
    }
    $size = (Get-Item -LiteralPath $path).Length
    if ($size -ne $expectedSizes[$i]) {
        throw "$name 大小不对：实际 $size 字节，应为 $($expectedSizes[$i]) 字节。请重新下载这一卷。"
    }
    $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($hash -ne $expectedHashes[$i]) {
        throw "$name 的 SHA-256 不匹配，文件已损坏。请重新下载这一卷。"
    }
    Write-Host ("  {0}  OK" -f $name)
    $parts += $path
}

if ((Test-Path -LiteralPath $Output) -and ((Get-Item -LiteralPath $Output).PSIsContainer -eq $false)) {
    # Refuse to overwrite a user's existing output, especially a possibly incomplete earlier merge.
    throw "输出文件已存在：$Output。请先确认它的哈希，或移走它后再运行脚本。"
}
if (Test-Path -LiteralPath $Output) {
    throw "输出路径已存在且不是普通文件：$Output"
}

$outputFull = [IO.Path]::GetFullPath($Output)
$temp = "$outputFull.partial-$([guid]::NewGuid().ToString('N'))"
Write-Host "正在按 001 → 009 顺序合并，请稍候..."
try {
    $outStream = [IO.File]::Open($temp, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::None)
    try {
        foreach ($part in $parts) {
            $inStream = [IO.File]::OpenRead($part)
            try {
                $inStream.CopyTo($outStream, 1048576)
            }
            finally {
                $inStream.Dispose()
            }
        }
    }
    finally {
        $outStream.Dispose()
    }
    Write-Host '正在校验合并后的完整文件...'
    $actual = (Get-FileHash -LiteralPath $temp -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($actual -ne $expectedFull) {
        throw '合并后的 SHA-256 不匹配。请重新下载全部分卷后再试。'
    }
    Move-Item -LiteralPath $temp -Destination $outputFull
}
catch {
    if (Test-Path -LiteralPath $temp) {
        Remove-Item -LiteralPath $temp -Force -ErrorAction SilentlyContinue
    }
    throw
}

$bytes = (Get-Item -LiteralPath $outputFull).Length
Write-Host ''
Write-Host '合并并校验成功！'
Write-Host "文件：$outputFull"
Write-Host "大小：$bytes 字节"
Write-Host "SHA-256：$expectedFull"
Write-Host '现在可以把完整 .mrpack 导入支持 Modrinth 格式的启动器。'
