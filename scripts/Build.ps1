#Requires -Version 7.0
param(
    [string]$GameDirectory = $env:PROBABLY_STOLEN_DIR,
    [ValidateSet('Debug', 'Release')]
    [string]$Configuration = 'Release'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$expected = @('manifest.xml', 'ProbablyBetter.dll', 'Localization/en.csv', 'Localization/ru.csv')

if ([string]::IsNullOrWhiteSpace($GameDirectory)) {
    throw 'Pass -GameDirectory or set PROBABLY_STOLEN_DIR to the Probably Stolen installation.'
}
$managed = Join-Path (Resolve-Path -LiteralPath $GameDirectory).Path 'Probably Stolen_Data/Managed'
if (!(Test-Path -LiteralPath (Join-Path $managed 'Assembly-CSharp.dll') -PathType Leaf)) {
    throw 'Assembly-CSharp.dll was not found in the installation Managed directory.'
}

Push-Location -LiteralPath $root
try {
    & (Join-Path $PSScriptRoot 'Validate-Source.ps1')
    $build = Join-Path $root "artifacts/build/$Configuration"
    $package = Join-Path $root "artifacts/$Configuration/ProbablyBetter"
    if (Test-Path -LiteralPath $package) {
        $contents = Get-ChildItem -LiteralPath $package -File -Force -Recurse | ForEach-Object {
            [IO.Path]::GetRelativePath($package, $_.FullName).Replace('\', '/')
        }
        $unexpected = @($contents | Where-Object { $_ -cnotin $expected })
        if ($unexpected.Count -ne 0) {
            throw 'The staging directory contains unexpected files. Move it aside and rebuild.'
        }
    }

    dotnet build src/ProbablyBetter/ProbablyBetter.csproj --configuration $Configuration --output $build "-p:GameManagedPath=$managed"
    if ($LASTEXITCODE -ne 0) { throw 'Mod compilation failed.' }

    $null = New-Item -ItemType Directory -Force -Path (Join-Path $package 'Localization')
    foreach ($file in $expected) {
        $source = if ($file -eq 'ProbablyBetter.dll') { Join-Path $build $file } else { Join-Path 'mod' $file }
        Copy-Item -LiteralPath $source -Destination (Join-Path $package $file)
    }

    $verifyBuild = Join-Path $root "artifacts/tools/$Configuration"
    dotnet build tools/VerifyPackage/VerifyPackage.csproj --configuration $Configuration --output $verifyBuild "-p:GameManagedPath=$managed"
    if ($LASTEXITCODE -ne 0) { throw 'Package verifier compilation failed.' }
    dotnet (Join-Path $verifyBuild 'VerifyPackage.dll') $managed $package
    if ($LASTEXITCODE -ne 0) { throw 'Package verification failed.' }

    Write-Output "Validated mod folder at artifacts/$Configuration/ProbablyBetter."
} finally {
    Pop-Location
}
