$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$maven = Get-Command mvn -ErrorAction SilentlyContinue

if ($maven) {
    $mvnCmd = 'mvn'
} else {
    $portableMaven = Join-Path $root 'tools\apache-maven-3.9.11\bin\mvn.cmd'
    if (Test-Path $portableMaven) {
        $mvnCmd = $portableMaven
    } else {
        throw '未找到 Maven，请先安装 Maven，或把便携版放到 tools\apache-maven-3.9.11。'
    }
}

Set-Location (Join-Path $root 'java-junit-demo')
& $mvnCmd -B test
