$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $packagePath
  softwareName   = 'lychee*'
  url64bit       = 'https://github.com/lycheeverse/lychee/releases/download/lychee-v0.25.0/lychee-x86_64-pc-windows-msvc.zip'
  checksum64     = '2fb4987acfcd1c29a94bc094ef778614fc794707a839ceb519a842388e548b6e'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
