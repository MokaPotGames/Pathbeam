$ErrorActionPreference = 'Stop'
# Pathbeam is 64-bit, for Windows 10 version 1809 (build 17763) or later. The build is read from
# the registry: Environment.OSVersion reports Windows 8 to a process whose manifest doesn't name Windows 10.
if (-not [Environment]::Is64BitOperatingSystem) { throw 'Pathbeam needs 64-bit Windows.' }
$build = [int](Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').CurrentBuildNumber
if ($build -lt 17763) { throw "Pathbeam needs Windows 10 version 1809 or later, or Windows 11 (this PC has build $build)." }
# Pathbeam installs for the Windows account that runs it: as SYSTEM (an RMM or deployment tool), nobody could use it.
if ([Security.Principal.WindowsIdentity]::GetCurrent().IsSystem) {
    throw 'Pathbeam installs for one Windows account, and choco is running as SYSTEM. Run choco as the person who will use Pathbeam.'
}
# A standard user's choco runs as an administrator's account, so Pathbeam installs for that account.
try {
    $me = [Security.Principal.WindowsIdentity]::GetCurrent().Name
    $signedIn = (Get-WmiObject Win32_ComputerSystem).UserName
} catch { $signedIn = $null }
# Exit codes: 0 installed, 3 a newer Pathbeam is already installed (left as it is).
$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'exe'
    url64bit       = 'https://github.com/MokaPotGames/Pathbeam/releases/download/v1.2.0/Pathbeam.exe'
    checksum64     = '002C08E3FB429DC823F245E1621FA6FD559FC8F49D6624B47E36FEA2B699288A'
    checksumType64 = 'sha256'
    silentArgs     = '--install --silent --from chocolatey'
    validExitCodes = @(0, 3)
    softwareName   = 'Pathbeam'
}
Install-ChocolateyPackage @packageArgs
if ($signedIn -and $signedIn -ne $me) {
    Write-Warning "Pathbeam was installed for $me, not for $signedIn, who is signed in to Windows. To install it for $signedIn, use winget, Scoop or pathbeam.app/install.ps1 from their account."
}
