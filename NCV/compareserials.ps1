# Compareserials V1. Kyle Stewart. myITmanager 10 sept 2025 
# Quick and dirty scan that outputs mismatching serial.txt files.
# Set the root directory to start the search
$rootPath = "C:\sandbox"

# Search for all serial.txt files recursively
$serialFiles = Get-ChildItem -Path $rootPath -Filter "serial.txt" -Recurse -File

foreach ($file in $serialFiles) {
    $directoryName = Split-Path -Path $file.DirectoryName -Leaf
    $fileContent = Get-Content -Path $file.FullName -Raw

    # Extract CN= value using regex
    $cnMatch = [regex]::Match($fileContent, "CN=([^,`r`n]+)")

    if ($cnMatch.Success) {
        $cnValue = $cnMatch.Groups[1].Value
        if ($cnValue -eq $directoryName) {
            Write-Host "Match: CN='$cnValue' == Directory='$directoryName'" -ForegroundColor Green
        } else {
            Write-Host "Mismatch: CN='$cnValue' != Directory='$directoryName'" -ForegroundColor Red
        }
    } else {
        Write-Host "No CN= value found in '$($file.FullName)'" -ForegroundColor Yellow
    }
}
