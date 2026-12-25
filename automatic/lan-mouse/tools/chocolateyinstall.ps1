$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath 'files'
$exeFile = Join-Path $installPath 'lan-mouse.exe'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $installPath
  softwareName   = 'lan-mouse*'
  url64bit       = 'https://github.com/feschber/lan-mouse/releases/download/v0.12.0/lan-mouse-windows-x86_64.zip'
  checksum64     = '9c28230fccdb984da367e9b951109d1bc25ecb7d0f9b2da3b32f1ffa24005871'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

$toolsPath = Join-Path $packagePath 'tools'
$iconPath = Join-Path $toolsPath 'lan-mouse.ico'

Install-ChocolateyShortcut -ShortcutFilePath "$env:ALLUSERSPROFILE\Desktop\Lan Mouse.lnk" -TargetPath $exeFile -WorkingDirectory $packagePath -IconLocation $iconPath
Install-ChocolateyShortcut -ShortcutFilePath "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\Lan Mouse.lnk" -TargetPath $exeFile -WorkingDirectory $packagePath -IconLocation $iconPath
