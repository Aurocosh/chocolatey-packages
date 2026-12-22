$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $packagePath
  softwareName   = 'AdGuardHome*'
  url            = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_windows_386.zip'
  checksum       = 'febca853c5c0134e3c99ca5883c328ad7f67425bfde1a348679144d6d8b8cb50'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.3/AdGuardHome_windows_amd64.zip'
  checksum64     = 'bf945559d2fa55ac5c61ed7b53a41e05e565cb6a3c6835169d4f5d1e1e1003b1'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
