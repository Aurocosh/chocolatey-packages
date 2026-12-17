#Requires -Version 5.1

$script:DefaultVmName = 'choco-test-vm'
$script:ChocoPackagesRoot = (Resolve-Path (Join-Path $PSScriptRoot '../..')).Path
$script:WinRmPort = 55985
$script:GuestWinRmPort = 5985
$script:WinRmTarget = $null
$script:GuestWinRmUser = 'vagrant'
# Guest password is "v" in this workspace (stock box uses "vagrant"). Override: $Env:au_TestVmPassword
$script:GuestWinRmPassword = if ($Env:au_TestVmPassword) { $Env:au_TestVmPassword } else { 'v' }
$script:GuestTestAllPackagesScript = '& "$env:USERPROFILE/TestAllPackages.ps1"'

$privatePath = Join-Path $PSScriptRoot 'Private'
$publicPath = Join-Path $PSScriptRoot 'Public'

Get-ChildItem -LiteralPath $privatePath -Filter '*.ps1' -File | Sort-Object Name | ForEach-Object {
    . $_.FullName
}

Get-ChildItem -LiteralPath $publicPath -Filter '*.ps1' -File | Sort-Object Name | ForEach-Object {
    . $_.FullName
}

Export-ModuleMember -Function @(
    'Start-ChocoVm',
    'Stop-ChocoVm',
    'Connect-ChocoVm',
    'Restore-ChocoVm',
    'Export-ChocoPackage',
    'Start-ChocoManualTest',
    'Test-ChocoPackageVm',
    'Clear-ChocoPackages',
    'Stop-ChocoAll'
)
