param(
    [Parameter(Mandatory = $true)]
    [string]$Executable
)

$ErrorActionPreference = 'Stop'
$game = Get-Item -LiteralPath $Executable
if ($game.PSIsContainer) { throw 'Indique le chemin du fichier exécutable du jeu.' }

$previousGameDir = $env:VICTORY_GAME_DIR
Push-Location -LiteralPath $PSScriptRoot
try {
    $env:VICTORY_GAME_DIR = $game.DirectoryName
    & cargo run --locked --release -p victory -- run $game.FullName --execute
    $exitCode = $LASTEXITCODE
} finally {
    $env:VICTORY_GAME_DIR = $previousGameDir
    Pop-Location
}
exit $exitCode
