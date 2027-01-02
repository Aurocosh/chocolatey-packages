$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  softwareName   = 'KotatsuDesktop*'
  url64bit       = 'https://github.com/QuantumKish16/Kotatsu-Desktop/releases/download/v0.5.0/KotatsuDesktop-0.5.0.msi'
  checksum64     = '223833f1bb90683b67b34fc731baed62e8220ece20206fa016cfbc498fbd03ac'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs
