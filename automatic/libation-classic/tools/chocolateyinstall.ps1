$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Classic)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.6.1/Libation-Classic.14.6.1-windows-classic-x64-setup.exe'
  checksum64     = '09c3efe28a5f26cbd8c7ca40cc4ab8d90c2c256f4468a218c494a240dae93959'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

