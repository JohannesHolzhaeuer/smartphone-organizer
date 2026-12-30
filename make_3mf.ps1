<#
  make_3mf.ps1  –  creates ready-to-print Bambu Studio plates from the STLs in .\stl
  for the slot-together system v6 (parametric, tenons on the bottom / pockets on top).

  Each plate contains only a few parts lying flat - so no print takes longer
  than a few hours. Output (folder .\plates, one plate per file, open in
  Bambu Studio, slice, print), here for one drawer level:
    plate_1.3mf    Base plate (7 mm thick, bottom plate: only with closed pockets for the tenons
                    of the lowest walls)
    plate_2.3mf    Back wall + left side wall of the drawer box
    plate_3.3mf    Right side wall of the drawer box (mirrored) + drawer front panel
    plate_4.3mf    Bottom + left side wall of the drawer
    plate_5.3mf    Back wall + right side wall of the drawer (mirrored)
    plate_6.3mf    Open lid: U-shaped channel frame, pushed onto the side and back wall tops
    plate_7.3mf    Plate (power-supply compartment)
    plate_8.3mf    4 walls of the power-supply box (front with USB slot holes, back with
                    C7 power cable hole on the right, 2x the same side wall)
    plate_9.3mf    Rack plate (honeycomb layer + groove layer with 15 continuous grooves,
                    two honeycomb rows between the groove columns, with tenons on the
                    underside, flipped for printing)
    plate_10.3mf   4 fins
    plate_11.3mf   3 fins (including the tall tablet fin)
    plate_12.3mf   3 watch holder stems (upright, groove foot, honeycomb stem with a 45-degree
                    top face and a locating peg), 3 flat carrier discs (face down, peg recess,
                    snap pin, detent nubs), all for Galaxy Watch 7 / Withings ScanWatch /
                    Xplora Kidzi; plus 3 rotating adapter trays, flat, with adapter pocket + cable slot
    plate_13.3mf   Drawer divider (flat plate with a sealed honeycomb core and a 1-layer skin on
                    both faces) + separate handle (two press-fit pegs)

  Usage (in the project folder):   pwsh -File .\make_3mf.ps1
  Optional:                        pwsh -File .\make_3mf.ps1 -Open   (opens Bambu Studio directly)

  In addition, the combined project plates/smartphone-organizer_v6.6.3mf is created (all
  plates in one Bambu Studio project file): open in Bambu Studio, select the printer,
  filament and process, slice all plates and save the project -
  the saved file is the print profile (3mf) for the MakerWorld upload.
  Each file contains the printer settings as profile IDs (Bambu Lab P1S 0.4,
  0.20mm Standard, Bambu PLA Basic); other profiles via -PrinterId/-ProcessId/-FilamentId.
  Plate names must not contain any of the characters <>:/\|?* (Bambu Studio rejects them otherwise).

  Stack additional drawer level(s) below (each level = 7 plates, incl. the divider + handle plate):
                                pwsh -File .\make_3mf.ps1 -DrawerLevels 2
#>
param(
  [string]$StlDir        = (Join-Path $PSScriptRoot 'stl'),
  [string]$PlateDir      = (Join-Path $PSScriptRoot 'plates'),
  [string]$BambuExe      = 'd:\app\bambu\bambu-studio.exe',
  [int]$DrawerLevels     = 1,      # Number of drawer levels (box + drawer per level)
  [string]$PrinterId     = 'Bambu Lab P1S 0.4 nozzle',      # Printer profile (Bambu Studio system profile),
  [string]$ProcessId     = '0.20mm Standard @BBL X1C',      # Process profile (P1S uses the X1C profiles),
  [string]$FilamentId    = 'Bambu PLA Basic @BBL P1S 0.4 nozzle',   # Filament profile
  [string]$Version       = '6.6',  # Version in the file name of the combined project (smartphone-organizer_v<Version>.3mf)
  [switch]$Open
)
$ErrorActionPreference = 'Stop'

# Print bed Bambu Lab P1S / X1C: 256 x 256 mm. Bambu Studio uses
# coordinates from the bed corner (0..256), the bed center is at (128, 128).
$bedSize = 256.0
$gap     = 6.0      # Spacing between the parts on the plate
# Bed exclude area of the Bambu Lab P1S / X1C (filament cutter) in the
# front-left corner (0,0): 18 x 28 mm. Bambu Studio flags any object whose
# bounding box comes too close to it, so the layout keeps $exclClear clearance.
$exclX   = 18.0
$exclY   = 28.0
$exclClear = 6.0

# Print plan: each plate = list of parts (STL name without extension, display name).
# All parts lie flat (print orientation), the plates are stacked along Y.
# Base set: 1 drawer level (6 plates), power-supply box (2), rack (3), watch holders (1);
# each drawer level adds a divider + handle plate at the end (one plate per level, appended so the
# plate numbers above stay fixed: 13 plates for 1 level, +7 per additional level).
$plates = [System.Collections.Generic.List[object]]::new()
for ($lvl = 1; $lvl -le $DrawerLevels; $lvl++) {
  $plates.Add(@{ name = ("Plate: Base plate - Drawer level {0}" -f $lvl); items = @(
      @{ stl = 'base_plate'; label = ("Base plate {0}" -f $lvl) } ) })
  $plates.Add(@{ name = ("Plate: Drawer box walls {0} (Part 1)" -f $lvl); items = @(
      @{ stl = 'wall_back'; label = ("Box back wall {0}" -f $lvl) },
      @{ stl = 'wall_side'; label = ("Box side wall {0} left" -f $lvl) } ) })
  $plates.Add(@{ name = ("Plate: Drawer box walls {0} (Part 2) + Front panel" -f $lvl); items = @(
      @{ stl = 'wall_side_r'; label = ("Box side wall {0} right (mirrored)" -f $lvl) },
      @{ stl = 'drawer_front'; label = ("Drawer front panel {0}" -f $lvl) } ) })
  $plates.Add(@{ name = ("Plate: Drawer {0} - Bottom + Side wall" -f $lvl); items = @(
      @{ stl = 'drawer_bottom'; label = ("Drawer bottom {0}" -f $lvl) },
      @{ stl = 'drawer_side'; label = ("Drawer side wall {0} left" -f $lvl) } ) })
  $plates.Add(@{ name = ("Plate: Drawer {0} - Back wall + Side wall" -f $lvl); items = @(
      @{ stl = 'drawer_back'; label = ("Drawer back wall {0}" -f $lvl) },
      @{ stl = 'drawer_side_r'; label = ("Drawer side wall {0} right (mirrored)" -f $lvl) } ) })
  $plates.Add(@{ name = ("Plate: Drawer {0} - Lid (open frame)" -f $lvl); items = @(
      @{ stl = 'drawer_lid'; label = ("Drawer lid {0} (open frame)" -f $lvl) } ) })
}
$plates.Add(@{ name = 'Plate: Plate - Power-supply compartment'; items = @(
    @{ stl = 'plate'; label = 'Plate power-supply compartment' } ) })
$plates.Add(@{ name = 'Plate: Power-supply box walls'; items = @(
    @{ stl = 'psu_wall_front'; label = 'Power-supply wall front (USB)' },
    @{ stl = 'psu_wall_back'; label = 'Power-supply wall back (C7 right)' },
    @{ stl = 'psu_wall_side'; label = 'Power-supply wall left' },
    @{ stl = 'psu_wall_side'; label = 'Power-supply wall right' } ) })
$plates.Add(@{ name = 'Plate: Rack - Plate'; items = @(
    @{ stl = 'rack_plate'; label = 'Rack plate' } ) })
$plates.Add(@{ name = 'Plate: Rack - Fins (Part 1)'; items = @(
    @{ stl = 'fin'; label = 'Fin 1' }, @{ stl = 'fin'; label = 'Fin 2' },
    @{ stl = 'fin'; label = 'Fin 3' }, @{ stl = 'fin'; label = 'Fin 4' } ) })
$plates.Add(@{ name = 'Plate: Rack - Fins (Part 2)'; items = @(
    @{ stl = 'fin'; label = 'Fin 5' }, @{ stl = 'fin'; label = 'Fin 6' },
    @{ stl = 'fin_rear'; label = 'Fin 7 (tablet, tall)' } ) })
$plates.Add(@{ name = 'Plate: Rack - Watch holders'; grid = $true; items = @(
     @{ stl = 'watch_galaxy_stem'; label = 'Watch holder Galaxy Watch 7 stem' },
     @{ stl = 'watch_withings_stem'; label = 'Watch holder Withings ScanWatch stem' },
     @{ stl = 'watch_xplora_stem'; label = 'Watch holder Xplora Kidzi stem' },
     @{ stl = 'watch_galaxy_plate'; label = 'Watch carrier disc Galaxy Watch 7' },
     @{ stl = 'watch_withings_plate'; label = 'Watch carrier disc Withings ScanWatch' },
     @{ stl = 'watch_xplora_plate'; label = 'Watch carrier disc Xplora Kidzi' },
    @{ stl = 'watch_galaxy_tray'; label = 'Adapter tray Galaxy Watch 7' },
    @{ stl = 'watch_withings_tray'; label = 'Adapter tray Withings ScanWatch' },
    @{ stl = 'watch_xplora_tray'; label = 'Adapter tray Xplora Kidzi' } ) })
# Drawer divider + handle: one plate per drawer level (appended so the plate numbers above stay fixed)
for ($lvl = 1; $lvl -le $DrawerLevels; $lvl++) {
  $plates.Add(@{ name = ("Plate: Drawer {0} - Divider + Handle" -f $lvl); items = @(
      @{ stl = 'divider'; label = ("Drawer divider {0}" -f $lvl) },
      @{ stl = 'drawer_handle'; label = ("Drawer handle {0}" -f $lvl) } ) })
}

# ---------- Read ASCII STL, merge vertices ----------
function Read-Stl([string]$path) {
  $verts = [System.Collections.Generic.List[string]]::new()
  $tris  = [System.Collections.Generic.List[int]]::new()
  $idx   = [System.Collections.Generic.Dictionary[string,int]]::new([System.StringComparer]::Ordinal)
  $lo = @( [double]::MaxValue, [double]::MaxValue, [double]::MaxValue )
  $hi = @( [double]::MinValue, [double]::MinValue, [double]::MinValue )
  foreach ($line in [System.IO.File]::ReadLines($path)) {
    if ($line -match 'vertex\s+([-\d.eE+]+)\s+([-\d.eE+]+)\s+([-\d.eE+]+)') {
      $key = '{0} {1} {2}' -f $matches[1], $matches[2], $matches[3]
      $i = 0
      if (-not $idx.TryGetValue($key, [ref]$i)) {
        $i = $verts.Count
        $idx.Add($key, $i)
        $verts.Add($key)
        for ($k = 0; $k -lt 3; $k++) {
          $v = [double]$matches[$k + 1]
          if ($v -lt $lo[$k]) { $lo[$k] = $v }
          if ($v -gt $hi[$k]) { $hi[$k] = $v }
        }
      }
      $tris.Add($i)
    }
  }
  [pscustomobject]@{ Verts = $verts; Tris = $tris; Lo = $lo; Hi = $hi }
}

$meshCache = @{}
function Get-Mesh([string]$name) {
  if (-not $meshCache.ContainsKey($name)) {
    $meshCache[$name] = Read-Stl (Join-Path $StlDir "$name.stl")
  }
  return $meshCache[$name]
}

# ---------- Keep layouts clear of the bed exclusion area ----------
# Shifts the whole layout right (or, if that does not fit, up) until every
# part bounding box keeps $exclClear clearance from the exclusion rectangle:
# a part is safe when its left edge is at/past $exclX + $exclClear or its
# bottom edge is at/past $exclY + $exclClear.
function Avoid-ExclusionArea($layout) {
  $keepX = $exclX + $exclClear
  $keepY = $exclY + $exclClear
  $c = $bedSize / 2
  $ranges = @($layout | ForEach-Object {
    $m = Get-Mesh $_.Stl
    $w = $m.Hi[0] - $m.Lo[0]; $h = $m.Hi[1] - $m.Lo[1]
    [pscustomobject]@{ X0 = $c + $_.Cx - $w / 2; X1 = $c + $_.Cx + $w / 2; Y0 = $c + $_.Cy - $h / 2; Y1 = $c + $_.Cy + $h / 2 }
  })
  function Get-Violations($rs) { @($rs | Where-Object { $_.X0 -lt $keepX -and $_.Y0 -lt $keepY }) }
  $viol = Get-Violations $ranges
  if ($viol.Count -eq 0) { return $layout }
  $dx = ($viol | ForEach-Object { $keepX - $_.X0 } | Measure-Object -Maximum).Maximum
  $maxX1 = ($ranges | Measure-Object -Property X1 -Maximum).Maximum
  if ($maxX1 + $dx -le $bedSize) {
    foreach ($e in $layout) { $e.Cx += $dx }
    return $layout
  }
  $dy = ($viol | ForEach-Object { $keepY - $_.Y0 } | Measure-Object -Maximum).Maximum
  $maxY1 = ($ranges | Measure-Object -Property Y1 -Maximum).Maximum
  if ($maxY1 + $dy -le $bedSize) {
    foreach ($e in $layout) { $e.Cy += $dy }
    return $layout
  }
  # Neither alone fits: use the available room in X first, then in Y.
  $dxAvail = [Math]::Max(0.0, $bedSize - $maxX1)
  foreach ($e in $layout) { $e.Cx += $dxAvail }
  foreach ($r in $ranges) { $r.X0 += $dxAvail; $r.X1 += $dxAvail }
  $viol = Get-Violations $ranges
  if ($viol.Count -gt 0) {
    $dyNeeded = ($viol | ForEach-Object { $keepY - $_.Y0 } | Measure-Object -Maximum).Maximum
    $dyAvail  = [Math]::Max(0.0, $bedSize - $maxY1)
    $dyUse    = [Math]::Min($dyNeeded, $dyAvail)
    foreach ($e in $layout) { $e.Cy += $dyUse }
    foreach ($r in $ranges) { $r.Y0 += $dyUse; $r.Y1 += $dyUse }
    if ((Get-Violations $ranges).Count -gt 0) { throw "Plate layout cannot avoid the bed exclusion area ($exclX x $exclY mm + $exclClear mm clearance)" }
  }
  return $layout
}

# ---------- Layout: stack the parts of a plate along Y, centered on the bed ----------
# Returns the center of each part relative to the plate center (Cx, Cy).
function Get-GridLayout($items) {
  # Compact grid for small, roughly square parts: 3 columns on the default watch-holder plate.
  $meshes = @(foreach ($it in $items) { Get-Mesh $it.stl })
  $cols = [int][math]::Ceiling([math]::Sqrt($items.Count))
  $rows = [int][math]::Ceiling($items.Count / $cols)
  $w = @($meshes | ForEach-Object { $_.Hi[0] - $_.Lo[0] })
  $h = @($meshes | ForEach-Object { $_.Hi[1] - $_.Lo[1] })
  $cw = ($w | Measure-Object -Maximum).Maximum + $gap
  $ch = ($h | Measure-Object -Maximum).Maximum + $gap
  $gw = $cw * $cols - $gap
  $gh = $ch * $rows - $gap
  if ($gw -gt $bedSize -or $gh -gt $bedSize) {
    throw "Plate too full for grid layout: $gw x $gh mm > $bedSize mm"
  }
  $res = [System.Collections.Generic.List[object]]::new()
  for ($i = 0; $i -lt $items.Count; $i++) {
    $col = $i % $cols
    $row = [int][math]::Floor($i / $cols)
    $cx = -$gw / 2 + $col * $cw + ($cw - $gap) / 2
    $cy =  $gh / 2 - $row * $ch - ($ch - $gap) / 2
    $res.Add([pscustomobject]@{ Stl = $items[$i].stl; Label = $items[$i].label; Cx = $cx; Cy = $cy })
  }
  return (Avoid-ExclusionArea $res)
}

function Get-PlateLayout($plate) {
  $items = $plate.items
  if ($plate.grid) { return (Get-GridLayout $items) }
  $sizes = foreach ($it in $items) { $m = Get-Mesh $it.stl; ($m.Hi[1] - $m.Lo[1]) }
  $total = ($sizes | Measure-Object -Sum).Sum
  $free  = $bedSize - $total
  if ($free -lt 0) { throw "Plate too full: $total mm > $bedSize mm" }
  $n     = $sizes.Count
  $g     = [Math]::Min($gap, $free / ($n + 1))          # same spacing everywhere
  $edge  = ($free - ($n - 1) * $g) / 2                  # margin at top/bottom
  $y     = -$bedSize/2 + $edge                          # bottom edge of the first part
  # Part center relative to the plate center (bed center is added in Write-3mf)
  $res = [System.Collections.Generic.List[object]]::new()
  for ($i = 0; $i -lt $n; $i++) {
    $cy = $y + $sizes[$i]/2
    $res.Add([pscustomobject]@{ Stl = $items[$i].stl; Label = $items[$i].label; Cx = 0; Cy = $cy })
    $y += $sizes[$i] + $g
  }
  return (Avoid-ExclusionArea $res)
}

# ---------- Write 3MF ----------
# Bambu Studio uses coordinates from the bed corner (0..256); the bed center
# is at (128, 128). The parts are therefore shifted by half the bed size
# so that they are centered.
function Write-3mf([string]$path, $plateList) {
  $inv   = [System.Globalization.CultureInfo]::InvariantCulture
  $model = [System.Text.StringBuilder]::new()
  $cfg   = [System.Text.StringBuilder]::new()      # model_settings.config (objects + plates)
  $c     = $bedSize / 2

  # Structure like a project file saved by Bambu Studio (3mf version 1, all meshes in 3D/3dmodel.model).
  # Each part consists of two 3MF objects: the mesh (odd ID) and a wrapper object with
  # <components> (even ID). <item> in <build>, model_settings.config and the plate assignment
  # (object_id in <model_instance>) refer to the wrapper ID.
  #
  # Multiple plates: Bambu Studio stores the parts in WORLD coordinates and places the plates
  # side by side according to PartPlateList::compute_origin (cols = ceil(sqrt(n)); plate i (0-based)
  # at x = (i mod cols) * bed * 1.2, y = -(i div cols) * bed * 1.2, gap 1/5 of the bed size).
  # The plate membership is determined purely geometrically from the position on load
  # (PartPlateList::reload_all_objects) - without this offset all parts end up on plate 1.
  $plateCount = @($plateList).Count
  $plateCols  = [int][math]::Ceiling([math]::Sqrt($plateCount))
  $plateGap   = $bedSize * 1.2
  [void]$model.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$model.AppendLine('<model xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02" unit="millimeter" xml:lang="en-US" xmlns:BambuStudio="http://schemas.bambulab.com/package/2021">')
  [void]$model.AppendLine(' <metadata name="Application">BambuStudio-02.03.00.70</metadata>')
  [void]$model.AppendLine(' <metadata name="BambuStudio:3mfVersion">1</metadata>')
  [void]$model.AppendLine(' <resources>')

  [void]$cfg.AppendLine('<?xml version="1.0" encoding="UTF-8"?>')
  [void]$cfg.AppendLine('<config>')

  $placed = [System.Collections.Generic.List[object]]::new()   # all instances
  $id = 0
  foreach ($pl in $plateList) {
    $inst = [System.Collections.Generic.List[object]]::new()   # objects of this plate
    foreach ($it in (Get-PlateLayout $pl)) {
      $id++
      $meshId = 2 * $id - 1
      $objId  = 2 * $id
      $mesh   = Get-Mesh $it.Stl
      $label  = ConvertTo-XmlText $it.Label
      $faces  = [int]($mesh.Tris.Count / 3)

      # Mesh object
      [void]$model.AppendLine(('  <object id="{0}" type="model">' -f $meshId))
      [void]$model.AppendLine('   <mesh>')
      [void]$model.AppendLine('    <vertices>')
      foreach ($v in $mesh.Verts) {
        $parts = $v.Split(' ')
        [void]$model.AppendLine(('     <vertex x="{0}" y="{1}" z="{2}"/>' -f $parts[0], $parts[1], $parts[2]))
      }
      [void]$model.AppendLine('    </vertices>')
      [void]$model.AppendLine('    <triangles>')
      for ($t = 0; $t -lt $mesh.Tris.Count; $t += 3) {
        [void]$model.AppendLine(('     <triangle v1="{0}" v2="{1}" v3="{2}"/>' -f $mesh.Tris[$t], $mesh.Tris[$t+1], $mesh.Tris[$t+2]))
      }
      [void]$model.AppendLine('    </triangles>')
      [void]$model.AppendLine('   </mesh>')
      [void]$model.AppendLine('  </object>')
      # Wrapper object (reference to the mesh, identity matrix)
      [void]$model.AppendLine(('  <object id="{0}" type="model">' -f $objId))
      [void]$model.AppendLine('   <components>')
      [void]$model.AppendLine(('    <component objectid="{0}" transform="1 0 0 0 1 0 0 0 1 0 0 0"/>' -f $meshId))
      [void]$model.AppendLine('   </components>')
      [void]$model.AppendLine('  </object>')

      # Object metadata (as written by Bambu Studio)
      [void]$cfg.AppendLine(('  <object id="{0}">' -f $objId))
      [void]$cfg.AppendLine(('   <metadata key="name" value="{0}"/>' -f $label))
      [void]$cfg.AppendLine('   <metadata key="extruder" value="1"/>')
      [void]$cfg.AppendLine(('   <metadata face_count="{0}"/>' -f $faces))
      [void]$cfg.AppendLine(('   <part id="{0}" subtype="normal_part">' -f $objId))
      [void]$cfg.AppendLine(('    <metadata key="name" value="{0}"/>' -f $label))
      [void]$cfg.AppendLine('    <metadata key="matrix" value="1 0 0 0 0 1 0 0 0 0 1 0 0 0 0 1"/>')
      [void]$cfg.AppendLine('    <metadata key="source_object_id" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_volume_id" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_x" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_y" value="0"/>')
      [void]$cfg.AppendLine('    <metadata key="source_offset_z" value="0"/>')
      [void]$cfg.AppendLine(('    <mesh_stat face_count="{0}" edges_fixed="0" degenerate_facets="0" facets_removed="0" facets_reversed="0" backwards_edges="0"/>' -f $faces))
      [void]$cfg.AppendLine('   </part>')
      [void]$cfg.AppendLine('  </object>')

      # Translation: footprint center to (x, y) of the plate, bottom face to z = 0;
      # with multiple plates the plate origin is added (world coordinates).
      $pi = $pl.plateIndex - 1
      $ox = ($pi % $plateCols) * $plateGap
      $oy = -[math]::Floor($pi / $plateCols) * $plateGap
      $placed.Add([pscustomobject]@{
        Id = $objId; Plate = $pl.plateIndex; Label = $it.Label; Identify = 10000 + 11 * $objId
        Tx = $ox + $c + $it.Cx - ($mesh.Lo[0] + $mesh.Hi[0]) / 2
        Ty = $oy + $c + $it.Cy - ($mesh.Lo[1] + $mesh.Hi[1]) / 2
        Tz = -$mesh.Lo[2]
        Cx = $ox + $c + $it.Cx; Cy = $oy + $c + $it.Cy
      })
      $inst.Add($placed[$placed.Count - 1])
    }
    # Plate: name (without the "Plate:" prefix), lock flag, filament mapping and list of its objects
    $pname = ($pl.name -replace '^Plate:\s*', '')
    [void]$cfg.AppendLine('  <plate>')
    [void]$cfg.AppendLine(('   <metadata key="plater_id" value="{0}"/>' -f $pl.plateIndex))
    [void]$cfg.AppendLine(('   <metadata key="plater_name" value="{0}"/>' -f (ConvertTo-XmlText $pname)))
    [void]$cfg.AppendLine('   <metadata key="locked" value="false"/>')
    [void]$cfg.AppendLine('   <metadata key="filament_map_mode" value="Auto For Flush"/>')
    [void]$cfg.AppendLine('   <metadata key="filament_maps" value="1 1 1"/>')
    foreach ($o in $inst) {
      [void]$cfg.AppendLine('   <model_instance>')
      [void]$cfg.AppendLine(('    <metadata key="object_id" value="{0}"/>' -f $o.Id))
      [void]$cfg.AppendLine('    <metadata key="instance_id" value="0"/>')
      [void]$cfg.AppendLine(('    <metadata key="identify_id" value="{0}"/>' -f $o.Identify))
      [void]$cfg.AppendLine('   </model_instance>')
    }
    [void]$cfg.AppendLine('  </plate>')
  }

  [void]$model.AppendLine(' </resources>')
  [void]$model.AppendLine(' <build>')
  foreach ($o in $placed) {
    $ts = '{0} {1} {2}' -f $o.Tx.ToString('0.###', $inv), $o.Ty.ToString('0.###', $inv), $o.Tz.ToString('0.###', $inv)
    [void]$model.AppendLine(('  <item objectid="{0}" transform="1 0 0 0 1 0 0 0 1 {1}" printable="1"/>' -f $o.Id, $ts))
  }
  [void]$model.AppendLine(' </build>')
  [void]$model.AppendLine('</model>')
  [void]$cfg.AppendLine('</config>')

  $contentTypes = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
 <Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
 <Default Extension="model" ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/>
 <Default Extension="png" ContentType="image/png"/>
 <Default Extension="txt" ContentType="text/plain"/>
 <Default Extension="json" ContentType="application/json"/>
 <Default Extension="xml" ContentType="text/xml"/>
 <Default Extension="config" ContentType="application/octet-stream"/>
</Types>
'@
  $rels = @'
<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
 <Relationship Target="/3D/3dmodel.model" Id="rel-1" Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/>
</Relationships>
'@

  # Printer settings: only the profile IDs. Bambu Studio loads the system profiles on top;
  # without this file the file would be loaded as geometry only (one plate).
  $pcfg = [ordered]@{
    printer_settings_id  = $PrinterId
    print_settings_id    = $ProcessId
    filament_settings_id = @($FilamentId)
    filament_type        = @('PLA')
    filament_colour      = @('#FFFFFFFF')
    nozzle_diameter      = '0.4'
    layer_height         = '0.2'
    print_sequence       = 'by layer'
  }
  $projectConfig = $pcfg | ConvertTo-Json -Compress
  Add-Type -AssemblyName System.IO.Compression
  Add-Type -AssemblyName System.IO.Compression.FileSystem
  if (Test-Path $path) { Remove-Item $path }
  $dir = Split-Path $path -Parent
  if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
  $zip  = [System.IO.Compression.ZipFile]::Open($path, [System.IO.Compression.ZipArchiveMode]::Create)
  $utf8 = [System.Text.UTF8Encoding]::new($false)
  $entries = [ordered]@{
    '[Content_Types].xml'               = $contentTypes
    '_rels/.rels'                       = $rels
    '3D/3dmodel.model'                  = $model.ToString()
    'Metadata/model_settings.config'    = $cfg.ToString()
    'Metadata/project_settings.config'   = $projectConfig
  }
  foreach ($name in $entries.Keys) {
    $entry  = $zip.CreateEntry($name, [System.IO.Compression.CompressionLevel]::Optimal)
    $stream = $entry.Open()
    $bytes  = $utf8.GetBytes($entries[$name])
    $stream.Write($bytes, 0, $bytes.Length)
    $stream.Dispose()
  }
  $zip.Dispose()
  return $placed
}

function ConvertTo-XmlText([string]$s) {
  return $s.Replace('&','&amp;').Replace('<','&lt;').Replace('>','&gt;').Replace('"','&quot;')
}

# ---------- Assign plate numbers ----------
for ($i = 0; $i -lt $plates.Count; $i++) { $plates[$i].plateIndex = $i + 1 }

# ---------- Individual plates (standard 3MF, one plate per file) ----------
# Remove old outputs so that no plates from an earlier configuration remain
if (Test-Path $PlateDir) {
  Get-ChildItem $PlateDir -Filter 'plate_*.3mf' | Remove-Item
}
foreach ($pl in $plates) {
  $file = Join-Path $PlateDir ('plate_{0}.3mf' -f $pl.plateIndex)
  $single = @(@{ name = $pl.name; grid = $pl.grid; items = $pl.items; plateIndex = 1 })
  $placed = Write-3mf $file $single
  Write-Host ("Plate {0} created: {1}  ({2})" -f $pl.plateIndex, $file, $pl.name)
  foreach ($o in $placed) {
    Write-Host ("   {0,-20} Center ({1,6:0.0}, {2,6:0.0}) mm" -f $o.Label, $o.Cx, $o.Cy)
  }
}

# ---------- Combined project: all plates in one Bambu Studio project file ----------
# To open in Bambu Studio (select printer, filament and process, slice all plates,
# save project): the saved file is the print profile for MakerWorld.
Get-ChildItem $PlateDir -Filter 'smartphone-organizer_v*.3mf' -ErrorAction SilentlyContinue | Remove-Item
$project = Join-Path $PlateDir ('smartphone-organizer_v{0}.3mf' -f $Version)
Write-3mf $project $plates | Out-Null
Write-Host ("Project created: {0}  ({1} plates)" -f $project, $plates.Count)

if ($Open) {
  $first = Join-Path $PlateDir 'plate_1.3mf'
  if (Test-Path $BambuExe) {
    Start-Process -FilePath $BambuExe -ArgumentList ('"{0}"' -f $first)
    Write-Host "Opening Bambu Studio ..."
  } else {
    Write-Warning "Bambu Studio not found: $BambuExe"
  }
}
