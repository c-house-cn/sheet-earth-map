$ErrorActionPreference = 'SilentlyContinue'
$appDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$htmlPath = Join-Path $appDir 'index.html'
$desktop = [Environment]::GetFolderPath('Desktop')
$lnkPath = Join-Path $desktop 'Excel秒升维3D飞线地球看板.lnk'

# Find Edge or Chrome for crisp borderless desktop widget mode
$browser = "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe"
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe" }
if (-not (Test-Path $browser)) { $browser = "$env:ProgramFiles\Google\Chrome\Application\chrome.exe" }

$wsh = New-Object -ComObject WScript.Shell
$sc = $wsh.CreateShortcut($lnkPath)
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  $sc.TargetPath = $browser
  $sc.Arguments = "--app=`"$fileUri`" --window-size=1280,820"
} else {
  $sc.TargetPath = $htmlPath
}
$sc.WorkingDirectory = $appDir
$sc.Description = '把灰扑扑的Excel区域营收与物流明细表一键升维成60fps旋转3D点阵发光地球与实时脉冲贸易飞线大屏'
$sc.Save()

Write-Output "✅ 已成功部署【Excel秒升维3D飞线地球看板】到电脑桌面：$lnkPath"
if (Test-Path $browser) {
  $fileUri = 'file:///' + ($htmlPath -replace '\\', '/')
  Start-Process -FilePath $browser -ArgumentList "--app=`"$fileUri`" --window-size=1280,820"
} else {
  Start-Process $htmlPath
}
