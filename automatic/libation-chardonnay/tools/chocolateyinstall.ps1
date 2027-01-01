$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Chardonnay)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.6.1/Libation.14.6.1-windows-chardonnay-x64-setup.exe'
  checksum64     = '3693210d2d121f4e2caaf1661b877d9063f6fa3c074217da617cf094c35b16c2'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

