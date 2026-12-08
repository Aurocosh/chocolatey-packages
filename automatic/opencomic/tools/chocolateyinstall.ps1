$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/ollm/OpenComic/releases/download/v2.0.1/OpenComic.Setup.2.0.1.exe'
  softwareName   = 'opencomic*'
  checksum64     = '69e26a3daa1c3c0a88aae9d4e2ca5edca604eac6143662b3005b34179e97f368'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs
