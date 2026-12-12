param([Parameter(Mandatory=$true)][string]$Name)
$ErrorActionPreference = 'Stop'
Set-Location (Join-Path $PSScriptRoot '..')
if ($Name -cnotmatch '^[A-Za-z][A-Za-z0-9]*(\.[A-Za-z][A-Za-z0-9]*)*$') { throw 'Invalid name' }
$out = Join-Path 'generated' $Name
if (Test-Path $out) { throw 'Output already exists' }
dotnet new install ./templates/service
if ($LASTEXITCODE -ne 0) { throw 'Template installation failed' }
dotnet new reliable-api -n $Name -o $out
if ($LASTEXITCODE -ne 0) { throw 'Generation failed' }
dotnet build $out
if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
