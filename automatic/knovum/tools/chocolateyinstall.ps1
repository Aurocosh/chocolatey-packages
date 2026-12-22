$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Knovum*'
  url64bit       = 'https://github.com/madebyzan/knovum/releases/download/v0.6.2/Knovum_0.6.2_x64-setup.exe'
  checksum64     = 'c266f60866786a4801bd0514cbc36b1511e08b37aca3dcc78b61e429de61a8ab'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs
