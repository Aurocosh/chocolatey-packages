$ErrorActionPreference = 'Stop' # stop on all errors

$packageArgs = @{
  packageName         = $env:ChocolateyPackageName
  fileType            = 'msi'
  softwareName        = 'Proton Authenticator*'
  url64bit            = 'https://proton.me/download/authenticator/windows/ProtonAuthenticator_1.1.7_x64_en-US.msi'
  checksum64          = 'bf581ba44b2c890f0d5da64c0e8ea0fd1c6b020bdeb370f4f1c3a1a334abf594'
  checksumType64      = 'sha256'
  validExitCodes      = @(0, 3010, 1641)
  silentArgs          = '/quiet /qn /norestart'  # MSI
}

Install-ChocolateyPackage @packageArgs

