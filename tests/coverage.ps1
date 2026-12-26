<#
  coverage.ps1  -  enforces 100% test, part, plate and image coverage.

  Static checks:
    * every test branch in tests/joint_test.scad is registered in tests/run_tests.ps1 (default list)
    * every exportable part in organizer.scad is exported by export_stl.ps1 and used by make_3mf.ps1
    * every rendered image is referenced by README.md

  Dynamic check (with -TestLog):
    * every test name appears in the test log with status PASS (no FAIL, no missing tests)
    * the runner summary reports 100.0%

  Usage:
      pwsh -File .\tests\coverage.ps1 -TestLog .\tests\out\test.log -MinCoverage 100
#>
param(
  [string]$TestLog = '',
  [double]$MinCoverage = 100.0
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent

function Read-Text([string]$rel) {
  return [System.IO.File]::ReadAllText((Join-Path $root $rel), [System.Text.Encoding]::UTF8)
}
function Unique([string[]]$items) {
  return @($items | Where-Object { $_ } | Sort-Object -Unique)
}

$errors = [System.Collections.Generic.List[string]]::new()
$rows = [System.Collections.Generic.List[object]]::new()
function Add-Coverage([string]$name, [string[]]$expected, [string[]]$covered) {
  $exp = @(Unique $expected)
  $cov = @(Unique $covered)
  $missing = @($exp | Where-Object { $cov -notcontains $_ })
  $extra   = @($cov | Where-Object { $exp -notcontains $_ })
  if ($missing.Count -gt 0) { $errors.Add("${name}: missing " + ($missing -join ', ')) }
  if ($extra.Count -gt 0)   { $errors.Add("${name}: unexpected " + ($extra -join ', ')) }
  $hit = @($exp | Where-Object { $cov -contains $_ }).Count
  $rows.Add([pscustomobject]@{ Area = $name; Covered = $hit; Total = $exp.Count })
  return $exp
}

# --- tests defined in joint_test.scad vs registered in run_tests.ps1 ---
$jt = Read-Text 'tests/joint_test.scad'
$definedTests = @([regex]::Matches($jt, 'which\s*==\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value })
$definedTests = @(Unique $definedTests)
$run = Read-Text 'tests/run_tests.ps1'
$m = [regex]::Match($run, '(?s)\[string\[\]\]\$Tests\s*=\s*@\((.*?)\)')
if (-not $m.Success) { $errors.Add('run_tests.ps1: default test list not found'); $registeredTests = @() }
else { $registeredTests = @([regex]::Matches($m.Groups[1].Value, "'([^']+)'") | ForEach-Object { $_.Groups[1].Value }) }
Add-Coverage 'unit tests defined -> registered' $definedTests $registeredTests | Out-Null

# --- dynamic test log ---
if ($TestLog) {
  if (-not (Test-Path $TestLog)) {
    $errors.Add("test log not found: $TestLog")
  } else {
    $log = Get-Content -Path $TestLog -Encoding UTF8
    $passed = @(); $failed = @()
    foreach ($line in $log) {
      # Runner line format: "<test> <seconds> s  PASS|FAIL  <detail>"
      $lm = [regex]::Match($line.Trim(), '^(\S+)\s+\d+\s+s\s+(PASS|FAIL)\b')
      if ($lm.Success) {
        if ($lm.Groups[2].Value -eq 'PASS') { $passed += $lm.Groups[1].Value } else { $failed += $lm.Groups[1].Value }
      }
    }
    if ($failed.Count -gt 0) { $errors.Add('failed tests: ' + ($failed -join ', ')) }
    Add-Coverage 'unit tests executed and passed' $registeredTests $passed | Out-Null
    $covLine = @($log | Where-Object { $_ -match '^COVERAGE:\s+(\d+)/(\d+)\s+tests passed\s+\(([0-9.,]+)%\)' })
    if ($covLine.Count -eq 0) { $errors.Add('test log: COVERAGE summary line missing') }
    else {
      $cm = [regex]::Match($covLine[-1], '^COVERAGE:\s+(\d+)/(\d+)\s+tests passed\s+\(([0-9.,]+)%\)')
      $pctTxt = $cm.Groups[3].Value.Replace(',', '.')
      if ([int]$cm.Groups[1].Value -ne [int]$cm.Groups[2].Value -or [double]::Parse($pctTxt, [System.Globalization.CultureInfo]::InvariantCulture) -lt 100.0) {
        $errors.Add("test log reports incomplete coverage: $($covLine[-1])")
      }
    }
  }
} else {
  Write-Host 'NOTE: -TestLog not given; dynamic test-pass coverage skipped.'
}

# --- exported parts: export_stl.ps1 default list, organizer output(), make_3mf plate plan ---
$exp = Read-Text 'export_stl.ps1'
$m = [regex]::Match($exp, '(?s)\[string\[\]\]\$Parts\s*=\s*@\((.*?)\),')
if (-not $m.Success) { $errors.Add('export_stl.ps1: default part list not found'); $exported = @() }
else { $exported = @(Unique @([regex]::Matches($m.Groups[1].Value, "'([^']+)'") | ForEach-Object { $_.Groups[1].Value })) }
$org = Read-Text 'organizer.scad'
$om = [regex]::Match($org, '(?s)module\s+output\(\)\s*\{(.*?)\n\}')
if (-not $om.Success) { $errors.Add('organizer.scad: output() module not found'); $outputParts = @() }
else { $outputParts = @(Unique @([regex]::Matches($om.Groups[1].Value, 'part\s*==\s*"([^"]+)"') | ForEach-Object { $_.Groups[1].Value })) }
$missingOut = @($exported | Where-Object { $outputParts -notcontains $_ })
if ($missingOut.Count -gt 0) { $errors.Add('export_stl.ps1 parts not found in organizer output(): ' + ($missingOut -join ', ')) }
$rows.Add([pscustomobject]@{ Area = 'exported parts in organizer output()'; Covered = ($exported.Count - $missingOut.Count); Total = $exported.Count })
$mk = Read-Text 'make_3mf.ps1'
$plateParts = @(Unique @([regex]::Matches($mk, "stl\s*=\s*'([^']+)'") | ForEach-Object { $_.Groups[1].Value }))
Add-Coverage 'exported parts used by make_3mf.ps1' $exported $plateParts | Out-Null

# --- rendered images referenced in README ---
$rend = Read-Text 'render_images.ps1'
$shotNames = @(Unique @([regex]::Matches($rend, "Shot\s+'([^']+)'") | ForEach-Object { $_.Groups[1].Value }))
$readme = Read-Text 'README.md'
$imgRefs = @(Unique @([regex]::Matches($readme, '!\[[^\]]*\]\(([^)]+)\)') | ForEach-Object { $_.Groups[1].Value } |
  ForEach-Object { ($_ -split '\s+')[0] } | ForEach-Object { Split-Path $_ -Leaf } | ForEach-Object { $_ -replace '\.png$', '' }))
Add-Coverage 'rendered images referenced in README' $shotNames $imgRefs | Out-Null

$total = ($rows | Measure-Object Total -Sum).Sum
$covered = ($rows | Measure-Object Covered -Sum).Sum
$pct = if ($total -gt 0) { 100.0 * $covered / $total } else { 0.0 }
foreach ($r in $rows) { Write-Host ("{0,-44} {1,3}/{2,-3}" -f $r.Area, $r.Covered, $r.Total) }
Write-Host ("COVERAGE: {0:N1}% ({1}/{2})" -f $pct, $covered, $total)
if ($errors.Count -gt 0) {
  $errors | ForEach-Object { Write-Host "ERROR: $_" }
  exit 1
}
if ($pct -lt $MinCoverage) {
  Write-Host ("ERROR: coverage {0:N1}% is below required {1:N1}%" -f $pct, $MinCoverage)
  exit 1
}
exit 0
