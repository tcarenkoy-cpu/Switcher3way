$ErrorActionPreference = "Stop"

$dotnet = "$env:LOCALAPPDATA\Microsoft\dotnet\dotnet.exe"

if (-not (Test-Path $dotnet)) {
    $dotnet = (Get-Command dotnet -ErrorAction Stop).Source
}

$project = Join-Path $PSScriptRoot "windows\src\Switcher3way.App\Switcher3way.App.csproj"
$output = Join-Path (Split-Path $PSScriptRoot -Parent) "Portable_Rebuild_0.7.2"

if (Test-Path $output) {
    throw "Output folder already exists: $output"
}

& $dotnet --version
& $dotnet publish $project `
    -c Release `
    -r win-x64 `
    --self-contained true `
    -p:WindowsAppSDKSelfContained=true `
    -p:WindowsPackageType=None `
    -p:EnableMsixTooling=true `
    -p:PublishTrimmed=false `
    -p:PublishSingleFile=false `
    -o $output

if ($LASTEXITCODE -ne 0) {
    throw "Build failed."
}

Write-Host "Build completed: $output" -ForegroundColor Green
