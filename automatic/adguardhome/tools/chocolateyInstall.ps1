$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $packagePath
  softwareName   = 'AdGuardHome*'
  url            = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_windows_386.zip'
  checksum       = '6c2525c05c40a588d97144ab82e520b214efc0eb8cc96ea418e36ba0b5586bd4'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.2/AdGuardHome_windows_amd64.zip'
  checksum64     = '3ebb7126f159271870586c591a5506225f9e3aeea933b3b9a21f0a00cf13c04a'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
