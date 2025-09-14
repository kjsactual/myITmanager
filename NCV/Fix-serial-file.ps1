# Fix serials V1.1. Kyle Stewart. myITmanager 10 sept 2025 
# v1.1 added logging
# This script compares the backup of the serials file to the live one. 
# Should there be a difference it will overwrite the file and log the change. 
# Define the root directory to scan
$rootDirectory = "C:\sandbox"

# Define the log file path
$logFile = Join-Path $rootDirectory "serial_sync_log.txt"

# Start log
Add-Content -Path $logFile -Value "=== Serial File Sync Log: $(Get-Date) ===`n"

# Recursively find all serial.txt files
$serialTxtFiles = Get-ChildItem -Path $rootDirectory -Recurse -Filter "serial.txt" -File

foreach ($serialTxt in $serialTxtFiles) {
    $directory = $serialTxt.Directory.FullName
    $serialBak = Join-Path $directory "serial.bak"

    if (Test-Path $serialBak) {
        $txtContent = Get-Content $serialTxt.FullName -Raw
        $bakContent = Get-Content $serialBak -Raw
        if ($txtContent -ne $bakContent) {
            try {
                Remove-Item $serialTxt.FullName -Force
                Copy-Item $serialBak -Destination $serialTxt.FullName
                Add-Content -Path $logFile -Value "[$(Get-Date)] Replaced: $($serialTxt.FullName) with $serialBak"
            } catch {
                Add-Content -Path $logFile -Value "[$(Get-Date)] ERROR replacing: $($serialTxt.FullName) - $_"
            }
        } else {
            Add-Content -Path $logFile -Value "[$(Get-Date)] No change needed: $($serialTxt.FullName)"
        }
    } else {
        Add-Content -Path $logFile -Value "[$(Get-Date)] Missing serial.bak for: $($serialTxt.FullName)"
    }
}

Add-Content -Path $logFile -Value "`n=== End of Log ===`n"
