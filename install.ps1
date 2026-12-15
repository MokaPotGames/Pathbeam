<#
Installs Pathbeam from its latest GitHub release:

    irm https://pathbeam.app/install.ps1 | iex

It downloads Pathbeam.exe (or Pathbeam-Lite.exe), checks it against the SHA-256 published with the release, and runs
it with --install, which shows its progress, installs it for this Windows account (or updates
the Pathbeam already installed, keeping its settings) and starts it. Nothing else is downloaded
or changed. With options:

    & ([scriptblock]::Create((irm https://pathbeam.app/install.ps1))) -Silent
    & ([scriptblock]::Create((irm https://pathbeam.app/install.ps1))) -Version 1.0.0
    & ([scriptblock]::Create((irm https://pathbeam.app/install.ps1))) --lite

    -Silent    no window at all; Pathbeam starts when you next sign in
    -Version   a particular release instead of the latest
    --lite     Pathbeam Lite, without the on-device AI models (from 1.2.1); either replaces the
               other and keeps its settings. -Lite works too.

Windows PowerShell 5.1 and PowerShell 7 both run it. Keep it ASCII.
#>
# Options by name only, so --lite (which PowerShell reads as a plain word) isn't taken for a version.
[CmdletBinding(PositionalBinding = $false)]
param(
    [switch]$Silent,
    [string]$Version,
    [switch]$Lite,
    # Where the releases are listed: GitHub's API for Pathbeam's releases (tests use a local copy).
    [string]$Releases = 'https://api.github.com/repos/MokaPotGames/Pathbeam/releases',
    # --lite, as installers usually spell it. Anything else is a mistake to point out.
    [Parameter(ValueFromRemainingArguments = $true)][string[]]$Words
)
foreach ($word in @($Words)) {
    if ($word -eq '--lite') { $Lite = [switch]::new($true) }
    elseif ($word) { throw "Unknown option: $word. The options are -Silent, -Version <version> and --lite." }
}

function Install-Pathbeam([switch]$Silent, [string]$Version, [switch]$Lite, [string]$Releases) {
    $ErrorActionPreference = 'Stop'
    # Windows PowerShell draws a progress bar for every downloaded block, which makes downloads crawl.
    $ProgressPreference = 'SilentlyContinue'
    if ($PSVersionTable.PSEdition -eq 'Core' -and -not $IsWindows) { throw 'Pathbeam is for Windows.' }
    # Windows PowerShell 5.1 may not offer TLS 1.2 by default, which GitHub requires.
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $headers = @{ 'User-Agent' = 'Pathbeam-installer'; 'Accept' = 'application/vnd.github+json' }

    $which = if ($Version) { "tags/v$($Version.TrimStart('v'))" } else { 'latest' }
    Write-Host 'Finding Pathbeam''s release...'
    try { $release = Invoke-RestMethod -Uri "$Releases/$which" -Headers $headers -UseBasicParsing }
    catch { throw "Couldn't read Pathbeam's releases from GitHub ($($_.Exception.Message)). Download it from https://pathbeam.app instead." }
    $name = if ($Lite) { 'Pathbeam-Lite.exe' } else { 'Pathbeam.exe' }
    $exeAsset = @($release.assets | Where-Object { $_.name -eq $name })[0]
    $sumAsset = @($release.assets | Where-Object { $_.name -eq "$name.sha256" })[0]
    if (-not $exeAsset -or -not $sumAsset) {
        if ($Lite) { throw "Release $($release.tag_name) has no Pathbeam Lite, which comes with 1.2.1 and later. Add -Version with one of those, or leave out --lite for the full Pathbeam." }
        throw "Release $($release.tag_name) has no $name with its SHA-256. Download it from https://pathbeam.app instead."
    }

    $folder = Join-Path ([IO.Path]::GetTempPath()) ('Pathbeam-install-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Path $folder -Force | Out-Null
    try {
        $exe = Join-Path $folder $name
        Write-Host ("Downloading Pathbeam{0} {1} ({2:N0} MB)..." -f $(if ($Lite) { ' Lite' } else { '' }), $release.tag_name.TrimStart('v'), ($exeAsset.size / 1MB))
        Invoke-WebRequest -Uri $exeAsset.browser_download_url -OutFile $exe -Headers @{ 'User-Agent' = 'Pathbeam-installer' } -UseBasicParsing
        # Saved and read as a file: GitHub serves every asset as binary, which Invoke-WebRequest
        # would hand back as bytes rather than text.
        $sumFile = Join-Path $folder "$name.sha256"
        Invoke-WebRequest -Uri $sumAsset.browser_download_url -OutFile $sumFile -Headers @{ 'User-Agent' = 'Pathbeam-installer' } -UseBasicParsing
        $published = [IO.File]::ReadAllText($sumFile)
        # "<hash>  Pathbeam.exe" (or Pathbeam-Lite.exe), or the hash alone. GitHub's own record of the file, when it lists one, must agree too.
        $expected = ($published.Trim() -split '\s+')[0].ToLowerInvariant()
        $actual = (Get-FileHash -Path $exe -Algorithm SHA256).Hash.ToLowerInvariant()
        $github = if ($exeAsset.digest -match '^sha256:([0-9a-fA-F]{64})$') { $Matches[1].ToLowerInvariant() } else { $actual }
        if ($expected -notmatch '^[0-9a-f]{64}$' -or $actual -ne $expected -or $actual -ne $github) {
            throw 'The download doesn''t match the SHA-256 published with the release, so it wasn''t run. Try again, or download Pathbeam from https://pathbeam.app.'
        }

        Write-Host 'Installing...'
        # --from script: Pathbeam's Update in Settings runs this script again.
        $arguments = if ($Silent) { '--install --silent --from script' } else { '--install --from script' }
        $process = [Diagnostics.Process]::Start($exe, $arguments)
        $process.WaitForExit()
        switch ($process.ExitCode) {
            0 {
                $where = Join-Path $env:LOCALAPPDATA 'Programs\Pathbeam'
                if ($Silent) { Write-Host "Pathbeam is installed in $where. It starts when you next sign in." -ForegroundColor Green }
                else { Write-Host "Pathbeam is installed in $where, and running." -ForegroundColor Green }
            }
            2 { throw 'Pathbeam is running as administrator, so it couldn''t be closed to update it. Quit it from its tray icon, then run this again.' }
            3 { Write-Host 'A newer Pathbeam is already installed, so nothing was changed.' -ForegroundColor Yellow }
            4 { Write-Host 'Installing was cancelled.' -ForegroundColor Yellow }
            default { throw "Pathbeam couldn't be installed (exit code $($process.ExitCode)). If it wrote a report, it's in $env:LOCALAPPDATA\Pathbeam\crashes." }
        }
    }
    finally {
        # The download is no longer needed: the installed copy is in Programs\Pathbeam.
        Remove-Item -LiteralPath $folder -Recurse -Force -ErrorAction SilentlyContinue
    }
}

# A function, so its variables don't stay behind in the PowerShell window it was pasted into;
# the function itself goes once it's done.
try { Install-Pathbeam -Silent:$Silent -Version $Version -Lite:$Lite -Releases $Releases }
finally { Remove-Item -Path Function:\Install-Pathbeam -ErrorAction SilentlyContinue }
