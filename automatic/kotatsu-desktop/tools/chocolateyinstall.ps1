$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  softwareName   = 'KotatsuDesktop*'
  url64bit       = 'https://github.com/QuantumKish16/Kotatsu-Desktop/releases/download/v0.4.9/KotatsuDesktop-0.4.9.msi'
  checksum64     = '68a4127876f1ea67425269b1f248a268b4b12de43e3df0ff5d008ccf4013e237'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs
