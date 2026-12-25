$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Classic)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.5/Libation-Classic.14.3.5-windows-classic-x64-setup.exe'
  checksum64     = 'd38b575ca916abf500b43cce9bf80989b9fa6b22f3aa5f1188a1115a5eec9db0'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

