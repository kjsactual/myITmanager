
# Set the base path where folders will be created
$basePath = "C:\sandbox"

# Create folders NCV-AMB-01 to NCV-AMB-20
for ($i = 1; $i -le 20; $i++) {
    $folderName = "NCV-AMB-{0:D2}" -f $i
    $fullPath = Join-Path -Path $basePath -ChildPath $folderName

    if (-not (Test-Path -Path $fullPath)) {
        New-Item -Path $fullPath -ItemType Directory | Out-Null
        Write-Host "Created folder: $folderName"
    } else {
        Write-Host "Folder already exists: $folderName"
    }
}
