$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Libation (Classic)'
  url64bit       = 'https://github.com/LibationOrg/Libation/releases/download/v14.3.0/Libation-Classic.14.3.0-windows-classic-x64-setup.exe'
  checksum64     = 'cc7bacbadc08f9e0993638966bc71053dbc570c0e90c3387aff1f5a318822b04'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-' # Inno Setup
}

Install-ChocolateyPackage @packageArgs

