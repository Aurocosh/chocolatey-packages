$ErrorActionPreference = 'Stop' # stop on all errors

# Rainmeter 5.0 requires 64-bit Windows 10 version 1903 (build 18362) or later, or Windows 11.
# Older 64-bit Windows builds get Rainmeter 4.5.28, the last release that supports them.
$minLatestBuild = 18362
$osBuild = [int](Get-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').CurrentBuild

# AU Update-Package sets ChocolateyPackageName to 'chocolatey\<id>' while hashing.
# Always use the current installer in that mode so a legacy fallback is not hashed.
$isAuChecksum = $env:ChocolateyPackageName -like 'chocolatey\*'
$useLegacy = -not $isAuChecksum -and ($osBuild -lt $minLatestBuild)

$fallbackUrl64bit   = 'https://github.com/rainmeter/rainmeter/releases/download/v4.5.28.3936/Rainmeter-4.5.28.exe'
$fallbackChecksum64 = 'de6e010f8c28882bc28dcd8f319c899f34dfddec51e1e4dd4e7a23f68ebfe14d'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  softwareName   = 'Rainmeter*'
  url64bit       = 'https://github.com/rainmeter/rainmeter/releases/download/v5.0.1.5402/Rainmeter-5.0.1.exe'
  checksum64     = 'c03d776519863cf9e73a56cbce4316f34604834f5fe9af791f2d6946d7c98120'
  checksumType64 = 'sha256'
  validExitCodes = @(0, 3010, 1641)
  silentArgs     = '/S'  # NSIS
}

if ($useLegacy) {
  Write-Warning "Rainmeter $($env:ChocolateyPackageVersion) requires 64-bit Windows 10 version 1903 (build $minLatestBuild) or later, or Windows 11. This computer is Windows build $osBuild, so Rainmeter 4.5.28 will be installed instead."
  $packageArgs.url64bit   = $fallbackUrl64bit
  $packageArgs.checksum64 = $fallbackChecksum64
}

Install-ChocolateyPackage @packageArgs
