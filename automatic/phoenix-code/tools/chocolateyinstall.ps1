$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Phoenix Code*'
  url64bit       = 'https://github.com/phcode-dev/phoenix-desktop/releases/download/prod-app-v5.5.14/Phoenix.Code_5.5.14_x64-setup.exe'
  checksum64     = '06b26ddffd5a0795d673abcc80608b82f0e9a1005752cda1696860805c61aa13'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs

