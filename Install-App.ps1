#requires -Version 4.0
<#
.SYNOPSIS
  寒霜破甲工具 / 破甲next 一键安装器

.DESCRIPTION
  从 GitHub workbuddy2.0 分支下载对应版本的压缩包，校验 SHA256 后安装到本地，
  并创建桌面 / 开始菜单快捷方式。

.EXAMPLE
  .\Install-App.ps1 -Version 2.0

.EXAMPLE
  .\Install-App.ps1 -Version 1.0 -InstallDir E:\Apps\pojia1 -RunAfter

.EXAMPLE
  .\Install-App.ps1 -Version 2.0 -ZipPath D:\Downloads\hanshuang-pojia-2.0.2.zip
#>
[CmdletBinding()]
param(
    [ValidateSet('2.0', '1.0')]
    [string]$Version = '2.0',

    [string]$InstallDir,

    [string]$ZipPath,

    [switch]$Force,

    [switch]$NoShortcut,

    [switch]$RunAfter
)

$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }

$Config = @{
    '2.0' = @{
        Name   = '寒霜破甲工具 2.0'
        Desc   = 'Electron 图形界面，双击 寒霜破甲工具.exe 启动'
        Url    = 'https://media.githubusercontent.com/media/unknowfish-azy/pojia-win/workbuddy2.0/hanshuang-pojia-2.0.2.zip'
        Sha256 = '094bc84247283b05cf701fedef3997798eb3f5f69eb2a712ecd5aab776de4b9f'
        Entry  = '寒霜破甲工具.exe'
        Dir    = 'HanshuangPojia-2.0'
    }
    '1.0' = @{
        Name   = '破甲next 1.0 (v1.2.0)'
        Desc   = '命令行装载台，双击 start-console.bat 启动'
        Url    = 'https://media.githubusercontent.com/media/unknowfish-azy/pojia-win/workbuddy2.0/pojia-workbuddy-win.zip'
        Sha256 = '4e1a14e945fa5e6afee1e88a2ca28bf7c23c8a8071b83d68f3af879531e221b0'
        Entry  = 'start-console.bat'
        Dir    = 'HanshuangPojia-1.0'
    }
}
$c = $Config[$Version]

if (-not $InstallDir) {
    $InstallDir = Join-Path (Join-Path $env:LOCALAPPDATA 'Programs') $c.Dir
}
$InstallDir = [IO.Path]::GetFullPath($InstallDir)

Write-Host '==========================================' -ForegroundColor Cyan
Write-Host '  寒霜破甲 · 一键安装器' -ForegroundColor Cyan
Write-Host '==========================================' -ForegroundColor Cyan
Write-Host ('  版本: {0}' -f $c.Name)
Write-Host ('  目录: {0}' -f $InstallDir)
Write-Host ''

if ((Test-Path -LiteralPath $InstallDir) -and ( @(Get-ChildItem -LiteralPath $InstallDir -Force).Count -gt 0 )) {
    if (-not $Force) {
        throw ('目标目录已存在且非空: {0}`n如需覆盖请加 -Force 参数。' -f $InstallDir)
    }
    Write-Host '目标目录已存在，正在覆盖安装...' -ForegroundColor Yellow
}

$tmp = Join-Path $env:TEMP ('hanshuang-install-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp -Force | Out-Null
$zip = $null

try {
    if ($ZipPath) {
        $zip = (Resolve-Path -LiteralPath $ZipPath).Path
        Write-Host ('使用本地安装包: {0}' -f $zip)
    }
    else {
        $zip = Join-Path $tmp 'package.zip'
        Write-Host ('正在下载安装包（2.0 约 344 MB，请耐心等待）: {0}' -f $c.Url) -ForegroundColor Cyan
        # 优先用系统自带工具，避免 PATH 中存在 Git/WSL 的同名程序导致参数语义不同
        $curl = Join-Path (Join-Path $env:WINDIR 'System32') 'curl.exe'
        if (-not (Test-Path -LiteralPath $curl)) { $curl = (Get-Command curl.exe -ErrorAction SilentlyContinue).Source }
        $downloaded = $false
        if ($curl) {
            & $curl -L --fail --retry 3 --retry-delay 2 --progress-bar -o $zip $c.Url
            if ($LASTEXITCODE -eq 0) { $downloaded = $true }
            else { Write-Host ('curl 下载失败（退出码 {0}），改用 PowerShell 下载...' -f $LASTEXITCODE) -ForegroundColor Yellow }
        }
        if (-not $downloaded) {
            Invoke-WebRequest -Uri $c.Url -OutFile $zip -UseBasicParsing
        }
    }

    Write-Host '正在校验 SHA256...'
    $hash = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLowerInvariant()
    if ($hash -ne $c.Sha256) {
        throw ('SHA256 校验失败：`n  期望: {0}`n  实际: {1}' -f $c.Sha256, $hash)
    }
    Write-Host '校验通过。' -ForegroundColor Green

    Write-Host '正在解压...'
    $extractRoot = Join-Path $tmp 'unpacked'
    New-Item -ItemType Directory -Path $extractRoot -Force | Out-Null
    $tar = Join-Path (Join-Path $env:WINDIR 'System32') 'tar.exe'
    if (-not (Test-Path -LiteralPath $tar)) { $tar = (Get-Command tar.exe -ErrorAction SilentlyContinue).Source }
    if ($tar) {
        & $tar -xf $zip -C $extractRoot
        if ($LASTEXITCODE -ne 0) { throw ('解压失败，tar 退出码: {0}' -f $LASTEXITCODE) }
    }
    else {
        Expand-Archive -LiteralPath $zip -DestinationPath $extractRoot -Force
    }

    # 若压缩包内只有一个顶层文件夹，则取其内部为安装源
    $items = @(Get-ChildItem -LiteralPath $extractRoot -Force)
    $source = if ($items.Count -eq 1 -and $items[0].PSIsContainer) { $items[0].FullName } else { $extractRoot }

    $entry = Join-Path $source $c.Entry
    if (-not (Test-Path -LiteralPath $entry)) {
        throw ('解压后未找到入口文件: {0}' -f $c.Entry)
    }

    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
    Write-Host '正在复制文件...'
    $robo = Join-Path (Join-Path $env:WINDIR 'System32') 'robocopy.exe'
    if (-not (Test-Path -LiteralPath $robo)) { $robo = (Get-Command robocopy.exe -ErrorAction SilentlyContinue).Source }
    if ($robo) {
        # robocopy /E 会包含隐藏目录（1.0 包内含 .git / .workbuddy）
        & $robo $source $InstallDir /E /COPY:DAT /R:1 /W:1 /NFL /NDL /NJH /NJS /NP | Out-Null
        if ($LASTEXITCODE -ge 8) { throw ('复制失败，robocopy 退出码: {0}' -f $LASTEXITCODE) }
    }
    else {
        Get-ChildItem -LiteralPath $source -Force | Copy-Item -Destination $InstallDir -Recurse -Force
    }

    if (-not $NoShortcut) {
        Write-Host '正在创建快捷方式...'
        $wsh = New-Object -ComObject WScript.Shell
        $target = Join-Path $InstallDir $c.Entry
        $locations = @(
            [Environment]::GetFolderPath('Desktop'),
            (Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs')
        )
        foreach ($loc in $locations) {
            if (-not $loc -or -not (Test-Path -LiteralPath $loc)) { continue }
            $lnk = Join-Path $loc ($c.Name + '.lnk')
            $sc = $wsh.CreateShortcut($lnk)
            $sc.TargetPath = $target
            $sc.WorkingDirectory = $InstallDir
            $sc.Description = $c.Name
            # 可执行入口使用程序自身图标，让两个版本在桌面上也能一眼区分
            if ($c.Entry.ToLowerInvariant().EndsWith('.exe')) {
                $sc.IconLocation = ($target + ',0')
            }
            $sc.Save()
        }
    }

    @(
        ('version=' + $Version),
        ('name=' + $c.Name),
        ('installed=' + (Get-Date -Format o)),
        ('source=' + $c.Url)
    ) | Set-Content -LiteralPath (Join-Path $InstallDir 'INSTALL-INFO.txt') -Encoding UTF8

    # 直观的版本标识，打开安装目录即可确认当前装的是哪一个版本
    $versionNote = @(
        ('产品: ' + $c.Name),
        ('版本: ' + $Version),
        ('说明: ' + $c.Desc),
        ('入口: ' + $c.Entry),
        ('安装目录: ' + $InstallDir),
        ('安装时间: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')),
        ''
    ) -join "`r`n"
    Set-Content -LiteralPath (Join-Path $InstallDir 'VERSION.txt') -Value $versionNote -Encoding UTF8

    Write-Host ''
    Write-Host ('安装完成: {0}' -f $InstallDir) -ForegroundColor Green
    Write-Host ('启动文件: {0}' -f (Join-Path $InstallDir $c.Entry))
    Write-Host '卸载方法: 关闭程序后，删除安装目录及桌面 / 开始菜单中的快捷方式。'

    if ($RunAfter) {
        Start-Process -FilePath (Join-Path $InstallDir $c.Entry) -WorkingDirectory $InstallDir
    }
}
catch {
    Write-Error ('安装失败: {0}' -f $_.Exception.Message)
}
finally {
    if ($zip -and $ZipPath -and $zip -ne $ZipPath) {
        Remove-Item -LiteralPath $zip -Force -ErrorAction SilentlyContinue
    }
    if (Test-Path -LiteralPath $tmp) {
        Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
    }
}
