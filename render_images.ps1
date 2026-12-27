<#
  render_images.ps1  –  creates the images for the README (folder .\img, names v6_*)
  from organizer.scad and joint_detail.scad in preview mode (colors, fixed camera).
  Usage (in the project folder):
      pwsh -File .\render_images.ps1
      pwsh -File .\render_images.ps1 -OpenScad 'D:\...\OpenSCAD-2026.11-RC1-x86-64\openscad.com'
      pwsh -File .\render_images.ps1 -Only v6_section,v6_stack      # individual images
#>
param(
  [string]$OpenScad = 'openscad',
  [string]$Scad     = (Join-Path $PSScriptRoot 'organizer.scad'),
  [string]$ImgDir   = (Join-Path $PSScriptRoot 'img'),
  [string]$Detail   = (Join-Path $PSScriptRoot 'joint_detail.scad'),
  [string[]]$Only   = @()
)
$ErrorActionPreference = 'Stop'
if (-not (Test-Path $ImgDir)) { New-Item -ItemType Directory -Path $ImgDir | Out-Null }
$Only = @($Only | ForEach-Object { $_ -split ',' } | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$iso   = @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,66,0,32,0')
$top   = @('--imgsize=1600,1400', '--viewall', '--autocenter', '--projection=o', '--camera=0,0,0,0,0,0,0')
# Front and side view using the vector form (eye, center) without --viewall:
# With --viewall, OpenSCAD 2021.01 produced empty images for these view directions.
# The eye-center distance (567 mm) determines the frame in orthographic projection.
$side  = @('--imgsize=1600,1000', '--projection=o', '--camera=805,67,123,105,67,123')
$front = @('--imgsize=1600,1000', '--projection=o', '--camera=105,-633,123,105,67,123')
$cut   = @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=o', '--camera=0,0,0,70,0,20,0', '-D', 'cut_y=70')
# Section images (ortho, view from +x = from inside onto the left wall, front is on the left):
# Image height in mm = 0.39782 x eye-center distance (camera as vector eye, center)
$secS  = @('--imgsize=2000,1000', '--projection=o')                       # Crops: 40 mm image height, 80 mm width (distance 100.5)

function Shot([string]$name, [string[]]$opts, [string]$file = $Scad) {
  if ($Only.Count -gt 0 -and $Only -notcontains $name) { return }
  $out = Join-Path $ImgDir "$name.png"
  $t0 = Get-Date
  $log = & $OpenScad -o $out @opts $file 2>&1
  $err = $log | Select-String -Pattern '^\s*ERROR:|WARNING|Status:\s+(?!NoError)\S'
  if ($err) { Write-Host ($err -join "`n") }
  if (-not (Test-Path $out)) { throw "No image created: $name" }
  Write-Host ("{0,-22} {1,4} s  {2,7} KB" -f $name, [int]((Get-Date) - $t0).TotalSeconds, [int]((Get-Item $out).Length / 1KB))
}

# Assembly (preview mode, colors)
Shot 'v6_iso'          $iso
Shot 'v6_front'        ($front + @('-D', 'show_devices=false'))
Shot 'v6_side'         ($side  + @('-D', 'show_devices=false'))
Shot 'v6_top'          ($top   + @('-D', 'show_devices=false'))
Shot 'v6_cut'          $cut
Shot 'v6_exploded'     ($iso + @('-D', 'explode=1', '-D', 'show_devices=false'))
Shot 'v6_iso_2drawers' ($iso + @('-D', 'drawer_levels=2', '-D', 'show_devices=false'))
Shot 'v6_parts'        ($top + @('-D', 'part="layout"'))
Shot 'v6_rack'         @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0', '-D', 'part="rack_only"')
Shot 'v6_psu'          @('--imgsize=1600,1200', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,55,0', '-D', 'part="psu_only"')
Shot 'v6_drawer_level' ($iso + @('-D', 'part="drawer_level_only"'))
Shot 'v6_drawer'       ($iso + @('-D', 'part="drawer_exploded"'))
# Front power-supply wall in print orientation: 6 USB slot holes evenly distributed and centred on the wall, a solid frame around each hole
Shot 'v6_cable_wall'   @('--imgsize=1600,700', '--projection=o', '--camera=102,25.5,240,102,25.5,0', '-D', 'part="psu_wall_front"')

# Detail views of the plug-in connections (exploded views, preview mode = colors per part, fixed camera)
Shot 'v6_joint'       @('--imgsize=1200,1400', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,66,0,32,0',
                        '-D', 'which="tenon"', '-D', 'wall_style="solid"') $Detail
Shot 'v6_joint_rack' @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                        '-D', 'which="tenon_rack"', '-D', 'wall_style="solid"') $Detail
Shot 'v6_psu_walls'   @('--imgsize=1600,640', '--projection=o', '--camera=172,57,367,172,57,0',
                        '-D', 'which="psu_walls"') $Detail
# Roller drawer: overview (drawer with rollers on the plate), roller detail
# (rear left fork, rear roller pulled apart), pull-out stop (catch tab in front of the stop block)
Shot 'v6_roller'        @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,60,0,35,0',
                         '-D', 'which="roller"') $Detail
Shot 'v6_roller_detail' @('--imgsize=1200,900', '--projection=o', '--camera=19,121,16,70,0,35,85',
                         '-D', 'which="roller_close"') $Detail
Shot 'v6_stop'          @('--imgsize=1200,900', '--projection=o', '--camera=13,82,16,65,0,125,55',
                         '-D', 'which="stop"') $Detail
# Cable holders: overview of the holders at the front of the fin ends with demo cables, close-up of the first holder
Shot 'v6_holder'        @('--imgsize=1200,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                         '-D', 'which="holder"') $Detail
Shot 'v6_holder_detail' @('--imgsize=1200,900', '--projection=perspective', '--camera=54,52,214,31,10,197',
                         '-D', 'which="holder_close"') $Detail
# Watch holders (v6.6.6): three holders side by side with charging adapters and watches on the rack plate;
# each holder is a stem (upright on its groove foot, slim round Ø10 mm honeycomb stem, 45° top face
# with locating peg) + a flat Ø50 mm carrier disc (plug recess, snap pin, detents; platform centre offset
# 12 mm toward the front, tilted 45° with the display facing the front) + a rotating adapter tray (lighter)
# with adapter pocket + cable slot; ScanWatch and Kidzi rotated 90°
Shot 'v6_watches'     @('--imgsize=1400,900', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,60,0,35,0',
                         '-D', 'which="watches"') $Detail
Shot 'v6_watch_rack'  @('--imgsize=1600,1100', '--viewall', '--autocenter', '--projection=perspective', '--camera=0,0,0,62,0,40,0',
                         '-D', 'which="watch_rack"') $Detail

# Section images (preview mode = colors; ortho camera from +x = from inside, view onto the left wall,
# front is on the left) and stacking order
Shot 'v6_section'        @('--imgsize=1300,1600', '--projection=o', '--camera=427.5,6,75,5.5,6,75',
                            '-D', 'which="section"') $Detail
Shot 'v6_stack'          @('--imgsize=1200,1500', '--camera=0,0,0,66,0,32,0', '--viewall', '--autocenter',
                            '--projection=o', '-D', 'which="stack"') $Detail
Shot 'v6_section_base'   ($secS + @('--camera=106,8,5.5,5.5,8,5.5', '-D', 'which="section_base"')) $Detail
Shot 'v6_section_back'   @('--imgsize=2360,720', '--projection=o', '--camera=78,149,5,14,149,5',
                            '-D', 'which="section_back"') $Detail
Shot 'v6_section_plate'  ($secS + @('--camera=106,8,103,5.5,8,103', '-D', 'which="section_plate"')) $Detail
Shot 'v6_section_rack'    ($secS + @('--camera=130.5,8,150,5.5,8,150', '-D', 'which="section_rack"')) $Detail
Shot 'v6_section_drawer' @('--imgsize=2400,1500', '--projection=o', '--camera=317.2,66,57,5.5,66,57',
                            '-D', 'which="section_drawer"') $Detail
