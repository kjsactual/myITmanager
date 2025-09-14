# Setup-fix-serial-file V1.1. Kyle Stewart. myITmanager 10 sept 2025 
# v1.1 added logging
# This script creates a copy of the serial.txt file as serial.bak
# Define the root directory to scan
$rootDirectory = "C:\sandbox"

# Define the log file path
$logFile = "C:\scripts\serial_copy_log.txt"

# Start logging
Add-Content -Path $logFile -Value "=== Serial File Copy Log: $(Get-Date) ===`n"

# Find all serial.txt files recursively
$serialFiles = Get-ChildItem -Path $rootDirectory -Recurse -Filter "serial.txt" -File

foreach ($file in $serialFiles) {
    $bakPath = Join-Path $file.Directory.FullName "serial.bak"
    
    try {
        Copy-Item -Path $file.FullName -Destination $bakPath -Force
        $logEntry = "Copied: $($file.FullName) to $bakPath"
    } catch {
        $logEntry = "Failed to copy: $($file.FullName) - $_"
    }

    # Write to log file
    Add-Content -Path $logFile -Value $logEntry
}

Add-Content -Path $logFile -Value "`n=== End of Log ===`n"
