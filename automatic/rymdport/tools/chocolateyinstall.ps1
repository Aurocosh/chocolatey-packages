$ErrorActionPreference = 'Stop' # stop on all errors

$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath 'files'
$exeFile = Join-Path $installPath 'Rymdport.exe'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $installPath
  softwareName   = 'rymdport*'
  url64bit       = 'https://github.com/Jacalz/rymdport/releases/download/v3.9.1/rymdport-v3.9.1-windows-x86_64.zip'
  checksum64     = 'f7f462c83240b894d3e004888a5dfedc784e08a070cec63d4b523a03b742259f'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

Install-ChocolateyShortcut -ShortcutFilePath "$env:ALLUSERSPROFILE\Desktop\Rymdport.lnk" -TargetPath $exeFile -WorkingDirectory $installPath -IconLocation $exeFile
Install-ChocolateyShortcut -ShortcutFilePath "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\Rymdport.lnk" -TargetPath $exeFile -WorkingDirectory $installPath -IconLocation $exeFile
