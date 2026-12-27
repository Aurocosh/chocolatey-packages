$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath 'files'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $installPath
  softwareName   = 'VCEEnc*'
  # url            = 'https://github.com/rigaya/VCEEnc/releases/download/9.21/VCEEncC_9.21_Win32.7z' # x86 temporarily disabled
  # checksum       = 'fc7eb133e2975620515daca84650bb4f15e30dd2d6c005435f7d531001166d19' # x86 temporarily disabled
  # checksumType   = 'sha256' # x86 temporarily disabled
  url64bit       = 'https://github.com/rigaya/VCEEnc/releases/download/9.26/VCEEncC_9.26_x64.7z'
  checksum64     = '56897025b6048b20254bf8261a127d45b064896d5920cdfd84c4ca029fde4839'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs

$exePath64 = Join-Path $installPath 'VCEEncC64.exe'
if (Test-Path $exePath64) {
  Rename-Item -Path $exePath64 -NewName "VCEEncC.exe"
}
