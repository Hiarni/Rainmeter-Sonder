# RadarFrames.ps1 - Regenradar von RainViewer für die Weltkarte.
# RainViewer liefert nur noch Web-Mercator-Kacheln; hier werden die Kacheln der Zoomstufe 1 zusammengesetzt und
# zeilenweise in die Plattkarte (2:1, wie die Weltkarte) umgerechnet. Ergebnis: Data\radar\1.png (älteste) .. 13.png (neueste).
param([string]$Color = '2', [string]$OutDir = "$PSScriptRoot\Data\radar")
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.Drawing
$UA = 'Rainmeter-Sonder (github.com/Hiarni/Rainmeter-Sonder)'
if ($Color -notmatch '^\d+$') { $Color = '2' }
New-Item -ItemType Directory -Force (Join-Path $OutDir 'cache') | Out-Null
$wc = New-Object Net.WebClient
$wc.Headers['User-Agent'] = $UA

function Get-Frame([string]$host_, [string]$path, [string]$file) {
    # 2x2 Kacheln à 512 px = Welt in Mercator, 1024 x 1024
    $merc = New-Object Drawing.Bitmap 1024, 1024
    $g = [Drawing.Graphics]::FromImage($merc)
    foreach ($x in 0, 1) {
        foreach ($y in 0, 1) {
            $bytes = $wc.DownloadData("$host_$path/512/1/$x/$y/$Color/0_1.png")
            $ms = New-Object IO.MemoryStream (, $bytes)
            $tile = [Drawing.Image]::FromStream($ms)
            $g.DrawImage($tile, $x * 512, $y * 512, 512, 512)
            $tile.Dispose(); $ms.Dispose()
        }
    }
    $g.Dispose()
    # Plattkarte 2048 x 1024: Breitengrad je Zeile -> Mercator-Zeile
    $out = New-Object Drawing.Bitmap 2048, 1024
    $g = [Drawing.Graphics]::FromImage($out)
    $g.InterpolationMode = 'NearestNeighbor'; $g.PixelOffsetMode = 'Half'
    for ($row = 0; $row -lt 1024; $row++) {
        $lat = (90 - ($row + 0.5) * 180 / 1024) * [math]::PI / 180
        $my = (1 - [math]::Log([math]::Tan([math]::PI / 4 + $lat / 2)) / [math]::PI) / 2 * 1024
        if ($my -lt 0 -or $my -ge 1024) { continue }
        $g.DrawImage($merc, (New-Object Drawing.Rectangle 0, $row, 2048, 1), (New-Object Drawing.Rectangle 0, ([int][math]::Floor($my)), 1024, 1), 'Pixel')
    }
    $g.Dispose(); $merc.Dispose()
    # erst fertig speichern, dann umbenennen: ein Abbruch hinterlässt sonst ein kaputtes Bild im Zwischenspeicher
    $out.Save("$file.tmp", [Drawing.Imaging.ImageFormat]::Png); $out.Dispose()
    Move-Item -Force "$file.tmp" $file
}

try {
    $maps = $wc.DownloadString('https://api.rainviewer.com/public/weather-maps.json') | ConvertFrom-Json
    $frames = @($maps.radar.past | Select-Object -Last 13)
    if (-not $frames.Count) { throw 'RainViewer: keine Radarbilder' }
    $cache = Join-Path $OutDir 'cache'
    $keep = @()
    foreach ($f in $frames) {
        $file = Join-Path $cache "$($f.time)_$Color.png"
        if (-not (Test-Path $file)) { Get-Frame $maps.host $f.path $file }
        $keep += $file
    }
    # nummerierte Bilder für die Skin-Schleife; fehlen Bilder, wird das neueste wiederholt
    for ($i = 1; $i -le 13; $i++) { Copy-Item -Force $keep[[math]::Min($i, $keep.Count) - 1] (Join-Path $OutDir "$i.png") }
    Get-ChildItem $cache -File | Where-Object { $keep -notcontains $_.FullName } | Remove-Item -Force
    exit 0
} catch {
    Write-Output "RadarFrames: $($_.Exception.Message)"
    exit 1
}
