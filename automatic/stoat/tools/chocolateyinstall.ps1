$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Stoat*'
  url64bit       = 'https://github.com/stoatchat/for-desktop/releases/download/v1.7.0/stoat-desktop-setup.exe'
  checksum64     = '002cbd62e76a74f484a3781cff9b45be40605bff74c98083b52890b3a42d8119'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '--silent'  # Squirrel.Windows (Electron Forge)
}

Install-ChocolateyPackage @packageArgs
