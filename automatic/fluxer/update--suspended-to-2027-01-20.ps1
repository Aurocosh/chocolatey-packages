Import-Module Chocolatey-AU
Import-Module "$PSScriptRoot/../../_scripts/my_functions.psm1"

function global:au_SearchReplace {
    @{
        ".\tools\chocolateyinstall.ps1" = @{
            "(?i)(^\s*url64bit\s*=\s*)('.*')"   = "`$1'$($Latest.Url64)'"
            "(?i)(^\s*checksum64\s*=\s*)('.*')" = "`$1'$($Latest.Checksum64)'"
        }
        "$($Latest.PackageName).nuspec" = @{
            "(?i)(\<releaseNotes\>).*?(\</releaseNotes\>)" = "`${1}$($Latest.ReleaseNotes)`$2"
        }
    }
}

function global:au_GetLatest {
    $url64 = Get-RedirectedUrl -URL 'https://pkgs.fluxer.com/desktop/stable/win32/x64/latest/setup'

    if ($url64 -notmatch 'Fluxer-(\d+\.\d+\.\d+)-win-x64\.exe') {
        throw "Could not parse Fluxer version from redirected URL: $url64"
    }

    $version = $Matches[1]
    $releaseNotes = "https://github.com/fluxerapp/fluxer/releases/tag/fluxer-desktop-stable@$version"

    @{
        Url64        = $url64
        Version      = $version
        ReleaseNotes = $releaseNotes
    }
}

update -ChecksumFor 64
