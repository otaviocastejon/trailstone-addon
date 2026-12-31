$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$dst = 'C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\Trailstone'
New-Item -ItemType Directory -Force -Path $dst | Out-Null
$skip = @('.git', '.github', 'tests', 'docs')
Get-ChildItem -LiteralPath $src -Force | Where-Object { $skip -notcontains $_.Name } | ForEach-Object {
	Copy-Item -LiteralPath $_.FullName -Destination $dst -Recurse -Force
}
Write-Output "Copied Trailstone to $dst"
