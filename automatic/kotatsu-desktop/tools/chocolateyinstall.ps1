$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'msi'
  softwareName   = 'KotatsuDesktop*'
  url64bit       = 'https://github.com/QuantumKish16/Kotatsu-Desktop/releases/download/v0.4.5/KotatsuDesktop-0.4.5.msi'
  checksum64     = '889ae2ee16040e42a821756f53dc3404f71010e40a89d036ad6adcf5e0bcf032'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs
