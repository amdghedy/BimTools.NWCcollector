<#
 Builds the solution for a chosen Navisworks version (2020-2026).
 Usage:  .\build.ps1 [-NavisworksVersion 2026] [-Configuration Release]
 Needs: .NET SDK. Navisworks reference assemblies come from NuGet packages.
#>
param(
    [ValidateSet("2020","2021","2022","2023","2024","2025","2026")]
    [string]$NavisworksVersion = "2026",
    [string]$Configuration = "Release"
)
$ErrorActionPreference = "Stop"

$sln = Join-Path $PSScriptRoot "NwcFolderCollector.sln"
dotnet build $sln -c $Configuration -p:NavisworksVersion=$NavisworksVersion
if ($LASTEXITCODE -ne 0) { throw "Build failed." }
Write-Host "Build succeeded for Navisworks $NavisworksVersion." -ForegroundColor Green
