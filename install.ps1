param(
    [string]$Game
)

# Copies the Downtime addon into the WoW Forever AddOns folder. A new addon needs a full game restart to be seen (a /reload is
# enough for later changes to its Lua files). Pass -Game if WoW is installed somewhere else.
# Default: the Lutris copy on Linux (~/Games/battlenet/...), else the usual Windows folder.
if (-not $Game) {
    $lutris = Join-Path $HOME 'Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_'
    $Game = if (Test-Path $lutris) { $lutris } else { 'C:\Program Files (x86)\World of Warcraft\_forever_' }
}
$src = Join-Path $PSScriptRoot 'Downtime'
$dst = Join-Path $Game 'Interface/AddOns/Downtime'
New-Item -ItemType Directory -Force $dst | Out-Null
Copy-Item (Join-Path $src '*') $dst -Force
Write-Host "Installed to $dst. Fully restart WoW the first time so it finds the new addon and its key binding."
