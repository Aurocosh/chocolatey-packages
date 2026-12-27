$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  softwareName   = 'KotatsuDesktop*'
  url64bit       = 'https://github.com/QuantumKish16/Kotatsu-Desktop/releases/download/v0.4.8/KotatsuDesktop-0.4.8.msi'
  checksum64     = '27232c25794d5093c8cde52f579e3c2d4a2b8e2ce2d1b7aed1bb84d9abd6dddc'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs
