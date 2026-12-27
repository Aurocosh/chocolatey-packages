$toolsDir = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$packagePath = $(Split-Path -parent $toolsDir)
$installPath = Join-Path $packagePath 'files'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $installPath
  softwareName   = 'rustscan*'
  url            = 'https://github.com/bee-san/RustScan/releases/download/4.0.1/x86-windows-rustscan.zip'
  checksum       = '83b8c7827969f70546b9a9f20dbd73badf703613349bb64d4ae2625d38ee70b9'
  checksumType   = 'sha256'
  url64bit       = 'https://github.com/bee-san/RustScan/releases/download/4.0.1/x86_64-windows-rustscan.zip'
  checksum64     = '1ed964316435aeb04b2ff18f29bacc819762103ee2b2e88ded048cbc103201af'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
