param(
    [Parameter(Mandatory = $true)]
    [string]$RemoteUrl
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
Set-Location $root

git status --short
git add .
git commit -m "init devops junit and gtest demo"
git branch -M main
git remote remove gitlab 2>$null
git remote add gitlab $RemoteUrl
git push -u gitlab main
