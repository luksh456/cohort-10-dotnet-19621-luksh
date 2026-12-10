
param(
    [string]$HostUrl = "http://localhost:9000",
    [string]$ProjectKey = "task-management-backend"
)

if (-not $env:SONAR_TOKEN) {
    throw "Set the SONAR_TOKEN environment variable first."
}

$root = Split-Path -Parent $PSScriptRoot
Push-Location $root

try {
    Remove-Item backend\TaskManagement.Api.Tests\TestResults -Recurse -Force -ErrorAction SilentlyContinue

    dotnet sonarscanner begin /k:$ProjectKey /d:sonar.host.url=$HostUrl /d:sonar.token=$env:SONAR_TOKEN `
        /d:sonar.exclusions="frontend/**,**/Migrations/**" `
        /d:sonar.coverage.exclusions="**/Migrations/**,**/Program.cs" `
        /d:sonar.cs.opencover.reportsPaths="**/coverage.opencover.xml"

    dotnet build backend\TaskManagement.slnx --no-incremental
    dotnet test backend\TaskManagement.slnx --no-build --collect:"XPlat Code Coverage;Format=opencover"
}
finally {
    dotnet sonarscanner end /d:sonar.token=$env:SONAR_TOKEN
    Pop-Location
}
