# Copies the addon into the game folder: only what the game needs.
$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$dst = 'C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\Trailstone'
New-Item -ItemType Directory -Force -Path $dst | Out-Null
$parts = @('*.lua', '*.toc', '*.xml', 'LICENSE', 'README.md', 'Guides', 'Locales', 'Media')
foreach ($part in $parts) {
	Copy-Item -Path (Join-Path $src $part) -Destination $dst -Recurse -Force
}
Write-Output "Copied Trailstone to $dst"
