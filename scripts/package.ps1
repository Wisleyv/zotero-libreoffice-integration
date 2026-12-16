$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
$root = Split-Path $PSScriptRoot
$src = Join-Path $root 'zotint'
$dist = New-Item -ItemType Directory -Force (Join-Path $root 'dist')
$files = 'description.xml', 'META-INF/manifest.xml', 'Addons.xcu'
foreach ($name in $files) {
    [xml]$xml = Get-Content -Raw -Encoding UTF8 (Join-Path $src $name)
    if ($name -eq 'description.xml') { $version = $xml.description.version.value }
}
$path = Join-Path $dist "Zotint-Writer-$version.oxt"
if (Test-Path -LiteralPath $path) { Remove-Item -LiteralPath $path }
$zip = [IO.Compression.ZipFile]::Open($path, 'Create')
try {
    foreach ($name in $files) {
        $null = [IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $src $name), $name)
    }
} finally {
    $zip.Dispose()
}
Get-FileHash -Algorithm SHA256 $path
