$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath 'files'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $installPath
  softwareName   = 'librespeed-cli*'
  url            = 'https://github.com/librespeed/speedtest-cli/releases/download/v1.0.16/librespeed-cli_1.0.16_windows_386.zip'
  checksum       = '0983b0108316c1cbac9d0abb195cb303807055736cd4628741242f9a621a98a2'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/librespeed/speedtest-cli/releases/download/v1.0.16/librespeed-cli_1.0.16_windows_amd64.zip'
  checksum64     = '56414b8a9274921b4e3d66125b146ab26fa28ff19b7c833a1c5e445df4b0c5b9'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
