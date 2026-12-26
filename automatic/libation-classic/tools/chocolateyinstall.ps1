$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Classic)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.6/Libation-Classic.14.3.6-windows-classic-x64-setup.exe'
  checksum64     = '8e6b367a431482b9d2c7eb1e66161e08d994f903a2554ced6bd6ab8e2c917807'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

