$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$cppDir = Join-Path $root 'cpp-gtest-demo'

docker build -t devops-gtest-demo $cppDir
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

docker run --rm devops-gtest-demo
