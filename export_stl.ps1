<#
  export_stl.ps1  –  exports all print parts of the slot-together system (v6.6, parametric)
  from organizer.scad as STL into .\stl (each part in print orientation) – 23 parts,
  including the base plate (base_plate, 7 mm thick, bottom plate, pockets only), the plate
  (plate, power-supply compartment and upper drawer levels, holes only) and the rack plate
  (rack_plate, two layers with a honeycomb layer and a groove layer, 15 continuous narrow
  grooves from left to right, with tenons, flipped for printing). The rack plate has
  2 layers with honeycomb cells (two honeycomb rows between the groove columns) and
  15 continuous grooves.
  Each watch holder consists of two parts: a base (watch_*_base) and a rotating adapter tray
  (watch_*_tray). The bases stand upright on their groove foot (3 ribs + foot plate 10 x 12 mm;
  slim round Ø10 mm stem with the platform centre offset 12 mm toward the front on the Ø50 mm carrier disc, tilted 45°
  with the display facing the front, central snap pin with four spring fingers); the trays lie flat for printing and carry
  the adapter pocket + cable slot.

  Usage (in the project folder):   pwsh -File .\export_stl.ps1
  Single parts:                    pwsh -File .\export_stl.ps1 -Parts fin,fin_rear
  Solid variant (without honeycomb): pwsh -File .\export_stl.ps1 -Solid

  OpenSCAD must be on the search path (openscad) or specified via -OpenScad.
#>
param(
  [string]$OpenScad = 'openscad',
  [string]$Scad     = (Join-Path $PSScriptRoot 'organizer.scad'),
  [string]$OutDir   = (Join-Path $PSScriptRoot 'stl'),
  [string[]]$Parts  = @('base_plate', 'plate', 'rack_plate', 'wall_back', 'wall_side', 'wall_side_r',
                       'psu_wall_front', 'psu_wall_back', 'psu_wall_side',
                       'fin', 'fin_rear',
                       'watch_galaxy_base', 'watch_galaxy_tray', 'watch_withings_base', 'watch_withings_tray',
                       'watch_xplora_base', 'watch_xplora_tray',
                        'drawer_front', 'drawer_bottom', 'drawer_side', 'drawer_side_r', 'drawer_back', 'roller'),
  [switch]$Solid
)
$ErrorActionPreference = 'Stop'
# Allow a comma-separated parts list (-Parts a,b,c)
$Parts = @($Parts | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if (-not (Test-Path $OutDir)) { New-Item -ItemType Directory -Path $OutDir | Out-Null }

foreach ($p in $Parts) {
  $out = Join-Path $OutDir "$p.stl"
  $t0  = Get-Date
  # OpenSCAD 2026, backend per part (checked with stlcheck.ps1: closed, consistently wound):
  # CGAL: clean meshes for all parts except the front panel (Manifold leaves degenerate triangles on the
  #       tangentially touching filleted tubes of the fins, the rack plate and the right walls).
  # Manifold: only the front panel (with CGAL from OpenSCAD 2026, zero-volume shells appear there;
  #       with OpenSCAD 2021.01, CGAL was clean here too).
  $backend = if ($p -eq 'drawer_front') { 'Manifold' } else { 'CGAL' }
  $args = @('-o', $out, '--render', "--backend=$backend", '-D', ('part="{0}"' -f $p))
  if ($Solid) { $args += @('-D', 'wall_style="solid"') }
  $args += $Scad
  $log = & $OpenScad @args 2>&1
  $err = $log | Select-String -Pattern '^\s*ERROR:|WARNING|Status:\s+(?!NoError)\S'
  if ($err) { Write-Host ($err -join "`n") }
  $fatal = $log | Select-String -Pattern '^\s*ERROR:|Status:\s+(?!NoError)\S'
  if ($fatal -or -not (Test-Path $out)) { throw "STL export failed for part '$p'" }
  $dt = [int]((Get-Date) - $t0).TotalSeconds
  $sz = [int]((Get-Item $out).Length / 1KB)
  Write-Host ("{0,-16} {1,5} s  {2,6} KB" -f $p, $dt, $sz)
}
