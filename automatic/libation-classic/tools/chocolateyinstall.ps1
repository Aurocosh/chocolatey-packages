$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Classic)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.3/Libation-Classic.14.3.3-windows-classic-x64-setup.exe'
  checksum64     = '21d963554f350a05f4066702bb4202ab9c62d0fad90850c51bc62efda611a1b8'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

