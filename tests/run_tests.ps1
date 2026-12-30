<#
  run_tests.ps1  -  checks the snap-fit joints of the modular system (v6, tenons at the bottom / pockets at the top).

  Each test renders the intersection of two adjacent assemblies with OpenSCAD:
  an empty intersection ("EMPTY (ok)") means the parts do not collide.
  The engage_* tests measure how much tenon volume is inside the part below (expected:
  engage_base about 1.1 cm^3, engage_stack about 0.7 cm^3, engage_rack about 0.7 cm^3, engage_fin > 0);
  drawer_pushed checks the stop (front panel against the wall front edges, about 3.8 cm^3);
  drawer_stop checks the pull-out stop (catch tabs on the stop blocks, expected > 0);
  divider_core_hex checks that the divider honeycomb cells are open in the middle core layer (empty), and
  divider_skin_bottom / divider_skin_top check that both 1-layer skins are closed (expected > 0);
  cable_wall checks that the USB slots of the front wall and the C7 hole of the rear power-supply wall are clear (empty);
  devices checks that the devices (including the wide ones overhanging front/back) do not hit the fins or
  cable holders (empty);
  pocket_closed checks that the closed pockets of all six wall types have material on both wall faces (about 0.1 cm^3);
  rack_hex checks that every hex cell of the rack plate, including the two rows between each pair of groove
  columns, is open (empty);
  fin_free checks that a fin and a watch holder fit into the continuous grooves outside the standard grid (empty);
  watch_* check the three watch holders (v6.6: display faces front, slim round stem on the right under the
  cantilevered platform, rotating adapter tray with 90-degree detents): adapter and watch case fit (empty),
  feet sit in the rack plate (about 0.6 cm^3), holders stand side by side in columns 0, 2 and 4 and collide
  with neither fins nor each other (empty), each tray sits clear on its snap pin at the four detent
  positions 0/90/180/270 degrees (empty), between the detents (45 degrees) the nubs engage the tray
  underside (watch_detent, about 21 mm^3 for the three holders, about 7 mm^3 each), and lifted by
  watch_detent_h = 0.5 mm the trays clear the nubs (watch_ride, empty); the snap pin of each base
  holds the tray axially: lifted 1.2 mm the barbs intersect the socket lip/cone (watch_snap, about
  2.0 mm^3 for the three holders, about 0.7 mm^3 each), and lifted by watch_pin_h = 2.0 mm the trays
  clear the pins for intentional removal (watch_release, empty). The stem snaps into the carrier
  disc the same way (watch_stem_fit: pin fits the socket, empty; watch_stem_snap: lifted 0.8 mm the
  barbs sit behind the socket lip, about 0.24 mm^3; watch_stem_release: lifted by
  watch_stem_pin_h = 1.4 mm the pin clears for removal, empty); three asymmetric detent nubs
  on the stem top face lock the disc's azimuth (watch_stem_turn: rotated 45/90 degrees the
  nubs hit the underside, solid); a cable of Ø watch_cable clears the tray cable slot
  (watch_tray_cable) and fits the open stem cable groove (watch_stem_cable), and the
  three cable holes in the rack plate (13.5 x 9 mm, through both layers) are open (rack_cable).

  Every test has a declared expectation (empty or solid); the run fails if any test misses its
  expectation. A 100% coverage means all tests ran and passed.

  Usage (in the project folder):
      pwsh -File .\tests\run_tests.ps1
      pwsh -File .\tests\run_tests.ps1 -OpenScad 'D:\...\OpenSCAD-2026.11-RC1-x86-64\openscad.com'   # OpenSCAD 2026 (Manifold)
      pwsh -File .\tests\run_tests.ps1 -Tests stack,rack      # only selected tests
      pwsh -File .\tests\run_tests.ps1 -Tests devices,fins -Variant 'n_slots=4,slot_4="tablet"' -Tag _v4
          # variant: additional model parameters via -D (see organizer.scad)
  The test list and its explanations are in .\tests\joint_test.scad.
  Special checks (separate scripts, see file headers):
    mirror_check.scad  right walls (mirror-image parts) rigidly mounted = modeled wall
    skin_side.scad / stl_skin.scad  honeycomb skin is inside (model) or on the print bed (STLs, where possible)
#>
param(
  [string]$OpenScad = 'openscad',
  [string[]]$Tests = @('level1','engage_base','corners','corners_open','stack','rack','rack_hex','fins','fin_free','engage_fin',
                        'drawer','drawer_pushed','drawer_parts','drawer_lid','drawer_divider','drawer_divider_clamp','divider_core_hex','divider_skin_bottom','divider_skin_top','drawer_handle_fit','drawer_pulled','drawer_stop','two_levels','engage_stack','engage_rack',
                        'devices','holder_cable','holder_pad','cable_wall','pocket_closed',
                        'watch_fit','watch_cases','watch_rack','watch_foot','watch_fins','watch_side_by_side','watch_turn','watch_detent','watch_ride','watch_snap','watch_release','watch_stem_fit','watch_stem_snap','watch_stem_release','watch_stem_turn','watch_tray_cable','watch_stem_cable','rack_cable'),
  # Variant: additional -D assignments (comma separated), e.g. 'n_slots=4,slot_4="tablet",n_usb=4'
  [string]$Variant = '',
  [string]$Tag = ''
)
$ErrorActionPreference = 'Stop'
# Allow comma-separated test lists (-Tests a,b,c)
$Tests = @($Tests | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ } | Select-Object -Unique)
$varArgs = @()
if ($Variant) { $varArgs = @($Variant -split ',' | ForEach-Object { '-D'; $_.Trim() }) }
$here = $PSScriptRoot
$outDir = Join-Path $here 'out'
New-Item -ItemType Directory -Path $outDir -Force | Out-Null

# Declared expectation per test: empty = no overlap, solid = positive engagement volume
$expectEmpty = @('level1','corners','corners_open','stack','rack','rack_hex','fins','fin_free',
                 'drawer','drawer_pulled','drawer_parts','drawer_lid','drawer_divider','divider_core_hex','two_levels',
                 'devices','holder_cable','cable_wall','watch_fit','watch_cases','watch_rack','watch_fins','watch_side_by_side','watch_turn','watch_ride','watch_release','watch_stem_fit','watch_stem_release','watch_tray_cable','watch_stem_cable','rack_cable')
$expectSolid = @('engage_base','engage_fin','engage_stack','engage_rack','drawer_pushed','drawer_stop','drawer_divider_clamp','divider_skin_bottom','divider_skin_top','drawer_handle_fit',
                 'holder_pad','pocket_closed','watch_foot','watch_detent','watch_snap','watch_stem_snap','watch_stem_turn')
$expectations = @{}
foreach ($t in $expectEmpty) { $expectations[$t] = 'empty' }
foreach ($t in $expectSolid) { $expectations[$t] = 'solid' }

$jobs = foreach ($t in $Tests) {
  $expect = if ($expectations.ContainsKey($t)) { $expectations[$t] } else { 'unknown' }
  Start-ThreadJob -ArgumentList $t, $expect, $OpenScad, $here, $outDir, $varArgs, $Tag -ScriptBlock {
    param($t, $expect, $OpenScad, $here, $outDir, $varArgs, $Tag)
    $out = Join-Path $outDir ("jt_{0}{1}_{2}.stl" -f $t, $Tag, $PID)
    if (Test-Path $out) { Remove-Item $out -Force -ErrorAction SilentlyContinue }
    $t0 = Get-Date
    $log = & $OpenScad --render -o $out '-D' ('which="{0}"' -f $t) @varArgs (Join-Path $here 'joint_test.scad') 2>&1
    $empty = [bool]($log | Select-String 'Top level object is empty')
    # OpenSCAD 2021: "ERROR:" / "Ignoring unknown"; 2026 additionally "Status: <error>" (NoError = ok)
    $err   = $log | Select-String '^\s*ERROR:|Ignoring unknown|Status:\s+(?!NoError)\S'
    $vol = if (Test-Path $out) { & (Join-Path $here 'measure_stl.ps1') -Path $out } else { '' }
    $res = if ($err) { "ERROR: $($err -join ' | ')" } elseif ($empty) { 'EMPTY (ok)' } else { "$vol" }
    $ok = $false
    if (-not $err) {
      $isEmpty = [bool]($res -match '^\s*(EMPTY|LEER)\b')
      if ($expect -eq 'empty') {
        $ok = $isEmpty
      } elseif ($expect -eq 'solid') {
        $m = [regex]::Match($res, '([0-9]+(?:[.,][0-9]+)?)\s*(cm\^3|mm\^3)')
        if ($m.Success -and -not $isEmpty) {
          $v = [double]::Parse($m.Groups[1].Value.Replace(',', '.'), [System.Globalization.CultureInfo]::InvariantCulture)
          if ($m.Groups[2].Value -eq 'mm^3') { $v = $v / 1000.0 }
          # 0.1 mm^3: the small stem snap pin (watch_stem_snap) only overlaps the socket lip by
          # about 0.24 mm^3 in total; all other solid tests are >= 1.5 mm^3, so this still
          # distinguishes a genuine engagement from an empty intersection
          $ok = $v -gt 0.0001
        }
      }
    }
    [pscustomobject]@{
      Name = $t; Sec = [int]((Get-Date) - $t0).TotalSeconds; Ok = $ok; Expect = $expect
      Result = $res
    }
  }
}
$results = @($jobs | Receive-Job -Wait -AutoRemoveJob)
$passed = 0
foreach ($r in $results) {
  $status = if ($r.Ok) { 'PASS' } else { 'FAIL' }
  if ($r.Ok) { $passed++ }
  $note = if ($r.Ok -or $r.Expect -eq 'unknown') { '' } else { "  (expected $($r.Expect))" }
  "{0,-16} {1,4} s  {2}  {3}{4}" -f $r.Name, $r.Sec, $status, $r.Result, $note
}
$total = $results.Count
$pct = if ($total -gt 0) { 100.0 * $passed / $total } else { 0.0 }
$summary = "COVERAGE: {0}/{1} tests passed ({2}%)" -f $passed, $total, $pct.ToString('0.0', [System.Globalization.CultureInfo]::InvariantCulture)
Write-Output $summary
if ($passed -ne $total -or $total -eq 0) { exit 1 }
exit 0
