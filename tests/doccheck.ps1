<#
  doccheck.ps1  -  Markdown and documentation checks (md/dc).

  Checks:
    * Markdown syntax: balanced code fences, headings, no broken relative links/images
    * every rendered image is referenced by README.md
    * every exported part and every 3MF plate is documented in README.md
    * version consistency: version.txt, release-please manifest and the latest CHANGELOG entry agree;
      README target version and make_3mf.ps1 default version agree with each other
    * release-please configuration and required project files exist

  Usage:
      pwsh -File .\tests\doccheck.ps1
#>
param()
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
function Read-Text([string]$rel) {
  return [System.IO.File]::ReadAllText((Join-Path $root $rel), [System.Text.Encoding]::UTF8)
}
function Unique([string[]]$items) { return @($items | Where-Object { $_ } | Sort-Object -Unique) }

$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()
function Fail([string]$msg) { $errors.Add($msg) }

# --- required files ---
$required = @('README.md','CHANGELOG.md','version.txt','.release-please-manifest.json','release-please-config.json',
              '.github/workflows/release.yml','.github/workflows/ci.yml','organizer.scad','joint_detail.scad',
              'export_stl.ps1','make_3mf.ps1','render_images.ps1','tests/run_tests.ps1','tests/joint_test.scad',
              'tests/coverage.ps1','tests/doccheck.ps1','tests/stlcheck.ps1','tests/bbscheck.ps1')
foreach ($f in $required) { if (-not (Test-Path (Join-Path $root $f))) { Fail "required file missing: $f" } }

$readme = Read-Text 'README.md'
$changelog = Read-Text 'CHANGELOG.md'
$rend = Read-Text 'render_images.ps1'
$shotNames = @(Unique @([regex]::Matches($rend, "Shot\s+'([^']+)'") | ForEach-Object { $_.Groups[1].Value }))

# --- Markdown checks ---
function Check-Markdown([string]$name, [string]$text) {
  # balanced fenced code blocks
  $fences = @($text -split "`r?`n" | Where-Object { $_ -match '^\s*```' })
  if ($fences.Count % 2 -ne 0) { Fail "${name}: unbalanced code fences ($($fences.Count))" }
  # heading markers need a space (ignore fenced blocks roughly by pattern)
  $inFence = $false
  foreach ($line in ($text -split "`r?`n")) {
    if ($line -match '^\s*```') { $inFence = -not $inFence; continue }
    if (-not $inFence -and $line -match '^#{1,6}[^#\s]') { Fail "${name}: heading without space: $line" }
  }
  # relative links and image targets
  foreach ($m in [regex]::Matches($text, '!?\[[^\]]*\]\(([^)]+)\)')) {
    $target = ($m.Groups[1].Value.Trim() -split '\s+')[0]
    if ($target -match '^(https?:|mailto:|#)') { continue }
    $path = ($target -split '#')[0]
    if (-not $path) { continue }
    if ($path -match '^img/') {
      $base = [System.IO.Path]::GetFileNameWithoutExtension($path)
      if ($shotNames -notcontains $base) { Fail "${name}: image '$path' is not produced by render_images.ps1" }
      $imgDir = Join-Path $root 'img'
      if (Test-Path $imgDir) {
        $png = Join-Path $root $path
        if (-not (Test-Path $png)) { Fail "${name}: referenced image file missing: $path" }
      }
    } elseif (-not (Test-Path (Join-Path $root $path))) {
      Fail "${name}: broken relative link: $target"
    }
  }
}
Check-Markdown 'README.md' $readme
Check-Markdown 'CHANGELOG.md' $changelog

# --- image documentation coverage ---
$imgRefs = @(Unique @([regex]::Matches($readme, '!\[[^\]]*\]\(([^)]+)\)') | ForEach-Object { $_.Groups[1].Value } |
  ForEach-Object { ($_ -split '\s+')[0] } | ForEach-Object { Split-Path $_ -Leaf } | ForEach-Object { $_ -replace '\.png$', '' }))
foreach ($s in $shotNames) { if ($imgRefs -notcontains $s) { Fail "README.md: rendered image not referenced: $s.png" } }
foreach ($r in $imgRefs) { if ($shotNames -notcontains $r) { Fail "README.md: image not produced by render_images.ps1: $r.png" } }

# --- part and plate documentation coverage ---
$exp = Read-Text 'export_stl.ps1'
$m = [regex]::Match($exp, '(?s)\[string\[\]\]\$Parts\s*=\s*@\((.*?)\),')
$parts = if ($m.Success) { @(Unique @([regex]::Matches($m.Groups[1].Value, "'([^']+)'") | ForEach-Object { $_.Groups[1].Value })) } else { @() }
if ($parts.Count -eq 0) { Fail 'export_stl.ps1: default part list not found' }
foreach ($p in $parts) { if ($readme -notmatch [regex]::Escape($p)) { Fail "README.md: exported part not documented: $p" } }

$mk = Read-Text 'make_3mf.ps1'
$plateCount = ([regex]::Matches($mk, "\`$plates\.Add\(")).Count
if ($plateCount -lt 12) { Fail "make_3mf.ps1: expected at least 12 plate definitions, found $plateCount" }
for ($i = 1; $i -le 12; $i++) {
  if ($readme -notmatch [regex]::Escape("plate_$i.3mf")) { Fail "README.md: plate file not documented: plate_$i.3mf" }
}
if ($readme -notmatch 'smartphone-organizer_v\d+\.\d+\.3mf') { Fail 'README.md: combined 3MF project file not documented' }

# --- version consistency ---
$verTxt = (Read-Text 'version.txt').Trim()
$manifest = Read-Text '.release-please-manifest.json' | ConvertFrom-Json
$manVer = [string]$manifest.PSObject.Properties['.'].Value
if ($verTxt -ne $manVer) { Fail "version mismatch: version.txt=$verTxt, manifest=$manVer" }
$cm = [regex]::Match($changelog, '(?m)^##\s+\[?v?([0-9]+\.[0-9]+\.[0-9]+)')
if (-not $cm.Success) { Fail 'CHANGELOG.md: no released version heading found' }
elseif ($cm.Groups[1].Value -ne $verTxt) { Fail "CHANGELOG.md top version $($cm.Groups[1].Value) != version.txt $verTxt" }
$relCfg = Read-Text 'release-please-config.json' | ConvertFrom-Json
if ($relCfg.'release-type' -ne 'simple') { Fail 'release-please-config.json: release-type must be simple' }
if (-not $relCfg.packages.PSObject.Properties['.']) { Fail 'release-please-config.json: package "." missing' }
$mkVerMatch = [regex]::Match($mk, "\[string\]\`$Version\s*=\s*'([^']+)'")
$mkVer = if ($mkVerMatch.Success) { $mkVerMatch.Groups[1].Value } else { '' }
$readmeVer = [regex]::Match($readme, 'v([0-9]+\.[0-9]+)')
if (-not $readmeVer.Success) { Fail 'README.md: no version (vX.Y) mentioned' }
elseif ($mkVer -and $readmeVer.Groups[1].Value -ne $mkVer) { Fail "README.md version v$($readmeVer.Groups[1].Value) != make_3mf.ps1 default version $mkVer" }
if ($mkVer -and (($verTxt -split '\.')[0..1] -join '.') -ne $mkVer -and $verTxt -notlike "$mkVer.*") {
  $warnings.Add("version.txt $verTxt differs from upcoming target $mkVer (expected before the release PR)")
}

# --- workflow sanity ---
$rel = Read-Text '.github/workflows/release.yml'
if ($rel -notmatch 'googleapis/release-please-action') { Fail 'release.yml: release-please action missing' }
if ($rel -notmatch 'gh release upload') { Fail 'release.yml: release asset upload missing' }
$ci = Read-Text '.github/workflows/ci.yml'
foreach ($needle in @('run_tests.ps1','coverage.ps1','doccheck.ps1','on:', 'push:')) {
  if ($ci -notmatch [regex]::Escape($needle)) { Fail "ci.yml: expected '$needle'" }
}

foreach ($w in $warnings) { Write-Host "WARN: $w" }
if ($errors.Count -gt 0) {
  $errors | ForEach-Object { Write-Host "ERROR: $_" }
  Write-Host "DOCCHECK: FAILED ($($errors.Count) errors)"
  exit 1
}
Write-Host "DOCCHECK: OK (README, CHANGELOG, $($shotNames.Count) images, $($parts.Count) parts, $plateCount plate definitions, version $verTxt)"
exit 0
