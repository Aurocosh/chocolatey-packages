$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Chardonnay)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.4/Libation.14.3.4-windows-chardonnay-x64-setup.exe'
  checksum64     = '7373b102acea67c3338053e040fb659ffd68c048f6ef125b97b1522cc44680b1'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

