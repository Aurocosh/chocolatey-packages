$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Chardonnay)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.5/Libation.14.3.5-windows-chardonnay-x64-setup.exe'
  checksum64     = '2cac71d6aa606f1a16cd0e9bde3a42a9a68953d2115b94cb45c5aa35d1d87c4a'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

