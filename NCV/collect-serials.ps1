# collect-serials V1.1 Kyle Stewart. myITmanager 10 sept 2025 
# This script reads the serial files and compares the workstation name with the directory location. 
# Outputs serial number, user and machine name as well as a match - mismatch field to a .csv
# v1.1 added last user access.
# Set the root path to search
$rootPath = "C:\sandbox"
# Set the output CSV path
$outputCsv = "C:\scripts\serial_report.csv"

# Create an array to hold results
$results = @()

# Search for all serial.txt files recursively
$serialFiles = Get-ChildItem -Path $rootPath -Filter "serial.txt" -Recurse -File

foreach ($file in $serialFiles) {
    $directoryName = Split-Path -Path $file.DirectoryName -Leaf
    $fileContent = Get-Content -Path $file.FullName -Raw

    # Extract CN, SN, UN using regex
    $cnMatch = [regex]::Match($fileContent, "CN=([^,`r`n]+)")
    $snMatch = [regex]::Match($fileContent, "SN=([^,`r`n]+)")
    $unMatch = [regex]::Match($fileContent, "UN=([^,`r`n]+)")

    $cnValue = if ($cnMatch.Success) { $cnMatch.Groups[1].Value } else { "" }
    $snValue = if ($snMatch.Success) { $snMatch.Groups[1].Value } else { "" }
    $unValue = if ($unMatch.Success) { $unMatch.Groups[1].Value } else { "" }
    $matchStatus = if ($cnValue -eq $directoryName) { "Match" } else { "Mismatch" }

    # Get last user who accessed the file (via ACL owner as a proxy)
    $acl = Get-Acl -Path $file.FullName
    $lastUser = $acl.Owner

    # Add result to array
    $results += [PSCustomObject]@{
        Directory     = $directoryName
        CN            = $cnValue
        SN            = $snValue
        UN            = $unValue
        CN_Match      = $matchStatus
        LastAccessedBy = $lastUser
        FilePath      = $file.FullName
    }
}

# Export to CSV
$results | Export-Csv -Path $outputCsv -NoTypeInformation -Encoding UTF8
Write-Host "Report saved to $outputCsv"
