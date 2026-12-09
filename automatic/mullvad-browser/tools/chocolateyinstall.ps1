$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Mullvad Browser*'
  url64bit       = 'https://github.com/mullvad/mullvad-browser/releases/download/16.0.4/mullvad-browser-windows-x86_64-16.0.4.exe'
  checksum64     = 'a6d47a77ee167ce3e0a594c3bd555f2832f36a33d3ba2d808e3dbb3e1cd31fc6'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs
