$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Chardonnay)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.1/Libation.14.3.1-windows-chardonnay-x64-setup.exe'
  checksum64     = '7ba92b8c10ef9cb59143efe08a6ed623f0b77214ed391e5c57a3fb3df5bcf726'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

