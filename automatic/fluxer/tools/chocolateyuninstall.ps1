$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Fluxer*'
  fileType       = 'exe'
  silentArgs     = 'uninstall --silent'  # Velopack
  validExitCodes = @(0, 3010, 1605, 1614, 1641)
}

# Velopack can still show a blocking "Uninstall Complete" OK dialog; close it so
# unattended uninstalls finish. Window title is typically "Fluxer Uninstall".
$dialogWatcher = {
  while ($true) {
    Get-Process -ErrorAction SilentlyContinue |
      Where-Object { $_.MainWindowTitle -match '^Fluxer\s+(Setup|Install|Unstall|Uninstall)$' } |
      ForEach-Object { $_.CloseMainWindow() | Out-Null }
    Start-Sleep -Seconds 1
  }
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $uninstallString = $_.UninstallString
    if ($uninstallString -match '^"?(?<path>.*?\.exe)"?\s*(?<args>.*)$') {
      $packageArgs['file'] = $Matches['path']
      $args = $Matches['args'].Trim()
      if ($args) {
        # Keep registry args (usually "uninstall") but always force Velopack silent.
        if ($args -notmatch '(^|\s)(--silent|-s)(\s|$)') {
          $packageArgs['silentArgs'] = "$args --silent"
        }
        else {
          $packageArgs['silentArgs'] = $args
        }
      }
    }
    else {
      $packageArgs['file'] = $uninstallString
    }

    $jobName = 'Fluxer-CloseUninstallDialog'
    Get-Job -Name $jobName -ErrorAction SilentlyContinue | Remove-Job -Force -ErrorAction SilentlyContinue
    Start-Job -Name $jobName -ScriptBlock $dialogWatcher | Out-Null

    try {
      Uninstall-ChocolateyPackage @packageArgs
    } finally {
      Get-Job -Name $jobName -ErrorAction SilentlyContinue | Stop-Job -ErrorAction SilentlyContinue
      Get-Job -Name $jobName -ErrorAction SilentlyContinue | Remove-Job -Force -ErrorAction SilentlyContinue
    }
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
