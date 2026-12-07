param (
    [Parameter(Mandatory = $false)]
    [string]$Version = "1.0.0" # Version number
)

# ------------------------------------------------------------------------------
# * Modules
# ------------------------------------------------------------------------------
Import-Module -Name "PSAYX"

# ------------------------------------------------------------------------------
# * Parameters
# ------------------------------------------------------------------------------
$Name               = "Time Gate"       # Name of the package
$Author             = "Florian CARRIER" # Author
$CategoryName       = "Laboratory"      # Tool category
$Description        = "This macro enables users to cancel workflows running outside of defined business hours to prevent automated schedules from executing when it is not required."
$Icon               = "icon.png"        # Package icon
$CompressionLevel   = "Optimal"         # YXI compression level

# ------------------------------------------------------------------------------
# * Prepare package content
# ------------------------------------------------------------------------------
# Create temporary package folder
$Root    = Split-Path -Parent $PSScriptRoot
$Package = Join-Path -Path $Root -ChildPath "YXI"
$Icon    = Join-Path -Path $Root -ChildPath "Resources\$Icon"
New-Item -Path $Package -ItemType "Directory" -Force | Out-Null
# Select files to include in the package
$ExcludeDirs  = @(".git", "Resources", "YXI")
$ExcludeExact = @("README.md", "LICENSE")
$ExcludeLike  = @("*.bak", ".git*", "*.yxi")
Get-ChildItem -Path $Root -Force |
  Where-Object {
    $ItemName = $PSItem.Name
    $ItemName -notin $ExcludeDirs -and
    $ItemName -notin $ExcludeExact -and
    -not ($ExcludeLike | Where-Object { $ItemName -like $PSItem })
  } |
  Copy-Item -Destination $Package -Recurse -Force
Copy-Item -Path $Icon -Destination "$Package\icon.png" -Force
# Add localized samples (if applicable)
$SampleFolder = Join-Path -Path $Package -ChildPath "Samples"
if (Test-Path -Path $SampleFolder) {
    foreach ($Language in @("de", "es", "fr", "it", "ja", "pt", "xx", "zh")) {
        if (-not (Test-Path -Path "$SampleFolder\$Language")) {
            Copy-Item -Path "$SampleFolder\en" -Destination "$SampleFolder\$Language" -Recurse -Force
        }
    }
}
# Resolve package path
$Path = Resolve-Path -Path $Package

# ------------------------------------------------------------------------------
# * Build YXI
# ------------------------------------------------------------------------------
New-AlteryxPackage -Path $Path -Name $Name -Author $Author -Version $Version -CategoryName $CategoryName -Description $Description -Icon "icon.png" -CompressionLevel $CompressionLevel -Unattended

# ------------------------------------------------------------------------------
# * Clean-up
# ------------------------------------------------------------------------------
# Delete staged package
Remove-Item -Path $Path -Recurse -Force
# Clean-up backup files
$GitDirectory = Join-Path -Path $Root -ChildPath ".git"
Get-ChildItem -Path $Root -Filter "*.bak" -File -Recurse -Force |
  Where-Object {
    $PSItem.FullName -notlike "${GitDirectory}*"
  } |
  ForEach-Object {
    Remove-Item -LiteralPath $PSItem.FullName -Force -ErrorAction Stop
  }
