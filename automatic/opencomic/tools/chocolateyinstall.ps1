$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/ollm/OpenComic/releases/download/v2.0.2/OpenComic.Setup.2.0.2.exe'
  softwareName   = 'opencomic*'
  checksum64     = 'ea639f50420c8e36ad010eaf51f70a4ffdc275f57376fca67927dbf7d905ffb7'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

Install-ChocolateyPackage @packageArgs
