$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Fluxer*'
  url64bit       = 'https://github.com/fluxerapp/fluxer/releases/download/fluxer-desktop-stable%402026.1213.22759/Fluxer-2026.1213.22759-win-x64.exe'
  checksum64     = '414d4227b08bf85500e2e9ee969b92b0efe2605b69a099266d4d9aa4ab8efb9c'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '--silent'  # Velopack
}

Install-ChocolateyPackage @packageArgs
