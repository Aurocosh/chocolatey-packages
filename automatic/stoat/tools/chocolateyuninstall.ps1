$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Stoat*'
  fileType       = 'exe'
  silentArgs     = '--uninstall'
  validExitCodes = @(0, 3010, 1605, 1614, 1641)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $uninstallString = $_.UninstallString
    if ($uninstallString -match '^"?(?<path>.*?\.exe)"?\s*(?<args>.*)$') {
      $packageArgs['file'] = $Matches['path']
      $args = $Matches['args'].Trim()
      if ($args) {
        $packageArgs['silentArgs'] = $args
      }
    }
    else {
      $packageArgs['file'] = $uninstallString
    }

    Uninstall-ChocolateyPackage @packageArgs
  }
}
elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs.packageName) has already been uninstalled by other means."
}
elseif ($key.Count -gt 1) {
  Write-Warning "$($key.Count) matches found!"
  Write-Warning "To prevent accidental data loss, no programs will be uninstalled."
  Write-Warning "Please alert package maintainer the following keys were matched:"
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}
