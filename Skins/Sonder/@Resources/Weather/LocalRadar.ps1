# LocalRadar.ps1 - Regenradar für die Umgebung (Skin Sonder\Radar).
# OpenStreetMap-Karte, hier abgedunkelt und entsättigt + RainViewer-Radar der letzten 2 Stunden, Ort als Punkt, Uhrzeit und Quellen eingebrannt.
# Ergebnis: Data\radarlocal\1.png (älteste) .. 13.png (neueste). Karte wird je Ort/Zoom einmal geholt und zwischengespeichert.
param([string]$Lat = '48.21', [string]$Lon = '16.37', [int]$Zoom = 7, [string]$Color = '2', [int]$W = 600, [int]$H = 400,
      [string]$OutDir = "$PSScriptRoot\Data\radarlocal")
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Add-Type -AssemblyName System.Drawing
$Inv = [Globalization.CultureInfo]::InvariantCulture
$UA = 'Rainmeter-Sonder (github.com/Hiarni/Rainmeter-Sonder)'
# RainViewer-Gratiszugang reicht bis Zoom 7
$Zoom = [math]::Max(3, [math]::Min(7, $Zoom)); if ($Color -notmatch '^\d+$') { $Color = '2' }
$W = [math]::Max(200, [math]::Min(1200, $W)); $H = [math]::Max(150, [math]::Min(900, $H))
$la = 0.0; $lo = 0.0
$ok = [double]::TryParse("$Lat".Trim().Replace(',', '.'), [Globalization.NumberStyles]::Float, $Inv, [ref]$la) -and [double]::TryParse("$Lon".Trim().Replace(',', '.'), [Globalization.NumberStyles]::Float, $Inv, [ref]$lo)
if (-not $ok -or [math]::Abs($la) -gt 85 -or [math]::Abs($lo) -gt 180) { Write-Output "LocalRadar: ungültige Koordinaten $Lat,$Lon"; exit 1 }
$cache = Join-Path $OutDir 'cache'; New-Item -ItemType Directory -Force $cache | Out-Null
$wc = New-Object Net.WebClient; $wc.Headers['User-Agent'] = $UA

# Pixel des Orts in Web-Mercator bei $Zoom (256er Kacheln)
$n = [math]::Pow(2, $Zoom) * 256
$px = ($lo + 180) / 360 * $n
$r = $la * [math]::PI / 180
$py = (1 - [math]::Log([math]::Tan($r) + 1 / [math]::Cos($r)) / [math]::PI) / 2 * $n
$x0 = [math]::Floor($px - $W / 2); $y0 = [math]::Floor($py - $H / 2)

# Kacheln eines Dienstes in ein Bild W x H legen; $url bekommt z, x, y
function Get-Tiles([scriptblock]$url) {
    $bmp = New-Object Drawing.Bitmap $W, $H
    $g = [Drawing.Graphics]::FromImage($bmp)
    $tiles = [math]::Pow(2, $Zoom)
    for ($ty = [math]::Floor($y0 / 256); $ty -le [math]::Floor(($y0 + $H - 1) / 256); $ty++) {
        if ($ty -lt 0 -or $ty -ge $tiles) { continue }
        for ($tx = [math]::Floor($x0 / 256); $tx -le [math]::Floor(($x0 + $W - 1) / 256); $tx++) {
            $wc.Headers['User-Agent'] = $UA  # WebClient vergisst den Header nach jeder Anfrage, OSM sperrt Abrufe ohne
            $ms = New-Object IO.MemoryStream (, $wc.DownloadData((& $url $Zoom ((($tx % $tiles) + $tiles) % $tiles) $ty)))
            $img = [Drawing.Image]::FromStream($ms)
            $g.DrawImage($img, [int]($tx * 256 - $x0), [int]($ty * 256 - $y0), 256, 256)
            $img.Dispose(); $ms.Dispose()
        }
    }
    $g.Dispose(); $bmp
}

# Zoomen startet einen neuen Lauf, während der alte noch lädt: nacheinander, der neueste schreibt zuletzt
$mx = New-Object Threading.Mutex $false, 'Local\SonderRadar'
try { [void]$mx.WaitOne(60000) } catch {}
# erst fertig schreiben, dann umbenennen: ein Abbruch hinterlässt sonst ein kaputtes Bild im Zwischenspeicher
function Save-Png($bmp, [string]$path) { $bmp.Save("$path.tmp", [Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose(); Move-Item -Force "$path.tmp" $path }
try {
    $key = '{0}_{1}_{2}_{3}x{4}' -f $Zoom, $la.ToString('0.###', $Inv), $lo.ToString('0.###', $Inv), $W, $H
    $baseFile = Join-Path $cache "base_$key.png"
    if (-not (Test-Path $baseFile)) {
        # OSM-Kacheln nur einmal je Ort/Zoom holen (Nutzungsregeln von tile.openstreetmap.org: wenig Abrufe, Zwischenspeicher)
        $b = Get-Tiles { param($z, $x, $y) "https://tile.openstreetmap.org/$z/$x/$y.png" }
        # Graustufen, dunkel und leicht bläulich, damit Radar und Schrift darauf gut zu sehen sind
        $d = New-Object Drawing.Bitmap $W, $H; $g = [Drawing.Graphics]::FromImage($d)
        $m = New-Object Drawing.Imaging.ColorMatrix (, [single[][]]@(
            [single[]]@(-0.09, -0.09, -0.08, 0, 0), [single[]]@(-0.18, -0.18, -0.16, 0, 0), [single[]]@(-0.03, -0.03, -0.03, 0, 0),
            [single[]]@(0, 0, 0, 1, 0), [single[]]@(0.36, 0.38, 0.44, 0, 1)))
        $ia = New-Object Drawing.Imaging.ImageAttributes; $ia.SetColorMatrix($m)
        $g.DrawImage($b, (New-Object Drawing.Rectangle 0, 0, $W, $H), 0, 0, $W, $H, 'Pixel', $ia); $g.Dispose(); $b.Dispose()
        Save-Png $d $baseFile
    }
    $maps = $wc.DownloadString('https://api.rainviewer.com/public/weather-maps.json') | ConvertFrom-Json
    $frames = @($maps.radar.past | Select-Object -Last 13)
    if (-not $frames.Count) { throw 'RainViewer: keine Radarbilder' }
    $keep = @($baseFile)
    $font = New-Object Drawing.Font 'Segoe UI', 11, ([Drawing.FontStyle]::Bold), ([Drawing.GraphicsUnit]::Pixel)
    $small = New-Object Drawing.Font 'Segoe UI', 9, ([Drawing.FontStyle]::Regular), ([Drawing.GraphicsUnit]::Pixel)
    $i = 0
    foreach ($f in $frames) {
        $i++
        $file = Join-Path $cache "$($f.time)_$($Color)_$key.png"
        if (-not (Test-Path $file)) {
            $radar = Get-Tiles { param($z, $x, $y) "$($maps.host)$($f.path)/256/$z/$x/$y/$Color/1_1.png" }
            $bf = [Drawing.Image]::FromFile($baseFile); $out = New-Object Drawing.Bitmap $bf; $bf.Dispose()
            $g = [Drawing.Graphics]::FromImage($out); $g.SmoothingMode = 'AntiAlias'; $g.TextRenderingHint = 'AntiAliasGridFit'
            $ia = New-Object Drawing.Imaging.ImageAttributes
            $cm = New-Object Drawing.Imaging.ColorMatrix; $cm.Matrix33 = 0.85; $ia.SetColorMatrix($cm)
            $g.DrawImage($radar, (New-Object Drawing.Rectangle 0, 0, $W, $H), 0, 0, $W, $H, 'Pixel', $ia); $radar.Dispose()
            # Ort: weißer Punkt mit dunklem Rand
            $cx = $px - $x0; $cy = $py - $y0
            $g.FillEllipse([Drawing.Brushes]::Black, [float]($cx - 6), [float]($cy - 6), 12, 12)
            $g.FillEllipse([Drawing.Brushes]::White, [float]($cx - 4), [float]($cy - 4), 8, 8)
            $t = [DateTimeOffset]::FromUnixTimeSeconds($f.time).LocalDateTime.ToString('HH:mm')
            $g.DrawString($t, $font, (New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(230, 255, 255, 255))), 10, $H - 24)
            $src = 'RainViewer · © OpenStreetMap'
            $sz = $g.MeasureString($src, $small)
            $g.DrawString($src, $small, (New-Object Drawing.SolidBrush ([Drawing.Color]::FromArgb(150, 255, 255, 255))), $W - $sz.Width - 8, $H - 20)
            $g.Dispose()
            Save-Png $out $file
        }
        $keep += $file
    }
    $fr = @($keep | Select-Object -Skip 1)
    for ($k = 1; $k -le 13; $k++) { Copy-Item -Force $fr[[math]::Min($k, $fr.Count) - 1] (Join-Path $OutDir "$k.png") }
    # Karten aller Zoomstufen dieses Orts behalten (höchstens 5): sonst holt jedes Hin- und Herzoomen die OSM-Kacheln neu
    $here = '_{0}_{1}_' -f $la.ToString('0.###', $Inv), $lo.ToString('0.###', $Inv)
    Get-ChildItem $cache -Filter *.png | Where-Object { $keep -notcontains $_.FullName -and -not ($_.Name -like 'base_*' -and $_.Name.Contains($here)) } | Remove-Item -Force
    exit 0
} catch {
    Write-Output "LocalRadar: $($_.Exception.Message)"
    exit 1
}
