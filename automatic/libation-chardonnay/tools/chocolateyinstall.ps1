$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Chardonnay)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.2/Libation.14.3.2-windows-chardonnay-x64-setup.exe'
  checksum64     = 'f2629dea9329f5d25b317bbe4cb6166f34c025af39593a0c26e48fe23138ab59'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

