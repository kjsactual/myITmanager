
# Set the root path where the directories are located
$rootPath = "C:\sandbox"

# Get all directories in the root path
$directories = Get-ChildItem -Path $rootPath -Directory
foreach ($dir in $directories) {
    $dirName = $dir.Name
    $serialFilePath = Join-Path -Path $dir.FullName -ChildPath "serial.txt"
    $content = "CN=$dirName"

    # Write the content to serial.txt
    Set-Content -Path $serialFilePath -Value $content
    Write-Host "Created serial.txt in '$dirName' with content: $content"
}
