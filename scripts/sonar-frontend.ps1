
param(
    [string]$HostUrl = "http://localhost:9000"
)

if (-not $env:SONAR_TOKEN) {
    throw "Set the SONAR_TOKEN environment variable first."
}

$root = Split-Path -Parent $PSScriptRoot
Push-Location (Join-Path $root "frontend")

try {
    npx @sonar/scan "-Dsonar.host.url=$HostUrl" "-Dsonar.token=$env:SONAR_TOKEN"
}
finally {
    Pop-Location
}
