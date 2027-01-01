
# Mój LAB - Project Structure Initialization

$Root = Join-Path (Get-Location) "My-LAB"

$Directories = @(
    "00-project",
    "01-hardware",
    "02-infrastructure",
    "03-network",
    "04-platform",
    "05-services",
    "06-decisions/ADR"
)

$Files = @(
    "00-project/PROJECT.md",
    "00-project/ARCHITECTURE-PRINCIPLES.md",
    "00-project/ROADMAP.md",

    "01-hardware/INVENTORY.md",
    "01-hardware/COMPUTE-NODES.md",
    "01-hardware/STORAGE.md",
    "01-hardware/NETWORK-EQUIPMENT.md",

    "02-infrastructure/PROXMOX.md",
    "02-infrastructure/STORAGE-ARCHITECTURE.md",
    "02-infrastructure/NETWORK-ARCHITECTURE.md",
    "02-infrastructure/VM-INVENTORY.md",

    "03-network/VLAN.md",
    "03-network/IP-ADDRESSING.md",
    "03-network/DNS.md",
    "03-network/FIREWALL.md",

    "04-platform/KUBERNETES.md",
    "04-platform/AI-GPU.md",
    "04-platform/MONITORING.md",
    "04-platform/BACKUP.md",

    "05-services/IDENTITY.md",
    "05-services/SECURITY.md",
    "05-services/CI-CD.md"
)

# Create directories
foreach ($Directory in $Directories) {
    $Path = Join-Path $Root $Directory
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
}

# Create empty files (do not overwrite existing files)
foreach ($File in $Files) {
    $Path = Join-Path $Root $File

    if (-not (Test-Path $Path)) {
        New-Item -ItemType File -Path $Path | Out-Null
    }
}

Write-Host ""
Write-Host "My-LAB structure created successfully." -ForegroundColor Green
Write-Host "Location: $Root"
Write-Host "Directories: $($Directories.Count)"
Write-Host "Files: $($Files.Count)"
