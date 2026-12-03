$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $packagePath
  softwareName   = 'AdGuardHome*'
  url            = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_windows_386.zip'
  checksum       = '954c2e8e4b417f4cc4ad4ea91bcc45f1444b4382a8b25d4bd7ac3faa1998e843'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/AdguardTeam/AdGuardHome/releases/download/v1.0.1/AdGuardHome_windows_amd64.zip'
  checksum64     = '2a83212fb5216a4f8f3bd9a635bf73f8a7b78608fee5fa00194a2c28a7ba6221'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
