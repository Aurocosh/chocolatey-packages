$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Knovum*'
  url64bit       = 'https://github.com/madebyzan/knovum/releases/download/v0.6.1/Knovum_0.6.1_x64-setup.exe'
  checksum64     = '465e5ec702941f7c032608198938772b09f25323cd6c34eb9aa93d53efe21ea8'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs
