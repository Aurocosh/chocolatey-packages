$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  softwareName   = 'KotatsuDesktop*'
  url64bit       = 'https://github.com/QuantumKish16/Kotatsu-Desktop/releases/download/v0.4.6/KotatsuDesktop-0.4.6.msi'
  checksum64     = '20814b7dc6e29e2495534fc43ad5ca657fac8ddddf86a1142820053d59416523'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs
