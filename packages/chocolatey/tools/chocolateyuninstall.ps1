$ErrorActionPreference = 'Stop'
# Pathbeam's own uninstaller, without a window; settings, tags and the license stay.
$installed = Join-Path $env:LOCALAPPDATA 'Programs\Pathbeam\Pathbeam.exe'
if (-not (Test-Path $installed)) {
    Write-Warning "Pathbeam isn't installed for $env:USERNAME, so there's nothing to uninstall."
    return
}
Uninstall-ChocolateyPackage -PackageName $env:ChocolateyPackageName -FileType 'exe' -SilentArgs '--uninstall --silent' -File $installed -ValidExitCodes @(0)
