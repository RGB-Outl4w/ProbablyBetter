#Requires -Version 7.0
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot

[xml]$manifest = Get-Content -LiteralPath (Join-Path $root 'mod/manifest.xml') -Raw
[xml]$project = Get-Content -LiteralPath (Join-Path $root 'src/ProbablyBetter/ProbablyBetter.csproj') -Raw
$mod = $manifest.SelectSingleNode('/Manifest')
if ($null -eq $mod -or $mod.SelectSingleNode('ID').InnerText -cne 'probably_better') {
    throw 'The manifest must keep the stable probably_better ID.'
}
if ($mod.SelectSingleNode('ModVersion').InnerText -cne $project.SelectSingleNode('/Project/PropertyGroup/Version').InnerText) {
    throw 'The manifest and project versions must agree.'
}
$versions = $mod.SelectNodes('GameVersions/Version')
if ($versions.Count -ne 1 -or $versions[0].InnerText -notmatch '^\d+\.\d+\.\d+\.\d+$') {
    throw 'Declare one four-part game version for the foundation.'
}
$assemblies = $mod.SelectNodes('Assemblies/*')
if ($assemblies.Count -ne 1 -or $assemblies[0].Name -cne 'Assembly' -or $assemblies[0].InnerText -cne 'ProbablyBetter.dll') {
    throw 'The manifest must list only ProbablyBetter.dll.'
}
foreach ($section in 'Prerequisites', 'Capabilities') {
    $nodes = $mod.SelectNodes($section)
    if ($nodes.Count -ne 1 -or $nodes[0].HasChildNodes -or $nodes[0].HasAttributes) {
        throw "The foundation requires one empty $section element."
    }
}

$utf8 = [System.Text.UTF8Encoding]::new($false, $true)
$keys = @{}
foreach ($locale in 'en', 'ru') {
    $path = Join-Path $root "mod/Localization/$locale.csv"
    $keys[$locale] = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::Ordinal)
    foreach ($line in [IO.File]::ReadAllLines($path, $utf8)) {
        if ([string]::IsNullOrWhiteSpace($line) -or $line.StartsWith('#')) { continue }
        $key, $value = $line -split ',', 2
        if ($key -cnotmatch '^[a-z][a-z0-9_]*$' -or [string]::IsNullOrWhiteSpace($value) -or !$keys[$locale].Add($key)) {
            throw "Malformed or duplicate localization entry in $locale.csv."
        }
    }
}
if (!$keys['en'].Contains('foundation_loaded') -or !$keys['en'].SetEquals($keys['ru'])) {
    throw 'English and Russian must define the same keys, including foundation_loaded.'
}

Write-Output 'Source validation passed (manifest, version, capabilities and locale keys).'
