# SonderWeather.ps1 - holt das Wetter vom gewählten Dienst und schreibt es im weather.com-v3-Format nach Data\weather.json,
# damit alle vorhandenen WebParser-Messungen der Wetter-Skins unverändert weiterlaufen.
# Dienste: openmeteo (mit wählbarem nationalem Wettermodell), metno (MET Norway), weathercom (eigener API-Schlüssel).
param(
    [string]$Provider = 'openmeteo',
    [string]$Model = 'best_match',
    [string]$Lat = '48.21',
    [string]$Lon = '16.37',
    [string]$Units = 'm',
    [string]$Lang = 'en-US',
    [string]$ApiKey = '',
    [string]$Out = "$PSScriptRoot\Data\weather.json"
)
$ErrorActionPreference = 'Stop'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$UA = 'Rainmeter-Sonder (github.com/Hiarni/Rainmeter-Sonder)'
$Inv = [Globalization.CultureInfo]::InvariantCulture

# Alte Variables.inc kennen die neuen Variablen nicht, dann kommt "#WeatherProvider#" wörtlich an.
if ($Provider -like '#*' -or -not $Provider) { $Provider = 'openmeteo' }
if ($Model -like '#*' -or -not $Model) { $Model = 'best_match' }
if ($Units -notin 'm', 'e', 'h') { $Units = 'm' }
$DataDir = Split-Path $Out
# Komma als Dezimaltrenner (deutsche Eingabe) zulassen; ungültige Koordinaten landen in last-error.txt statt still abzubrechen
$LatD = 0.0; $LonD = 0.0
# Prüfung erst im try-Block unten: so landet der Fehler auch als Hinweis in der Quellzeile
$CoordsOk = [double]::TryParse("$Lat".Trim().Replace(',', '.'), [Globalization.NumberStyles]::Float, $Inv, [ref]$LatD) -and [double]::TryParse("$Lon".Trim().Replace(',', '.'), [Globalization.NumberStyles]::Float, $Inv, [ref]$LonD) -and [math]::Abs($LatD) -le 90 -and [math]::Abs($LonD) -le 180
$RawCoords = "$Lat,$Lon"
$Lat = $LatD.ToString('0.####', $Inv); $Lon = $LonD.ToString('0.####', $Inv)
try { $Culture = [Globalization.CultureInfo]::GetCultureInfo($Lang) } catch { $Culture = [Globalization.CultureInfo]::GetCultureInfo('en-US') }
$De = $Culture.TwoLetterISOLanguageName -eq 'de'
New-Item -ItemType Directory -Force $DataDir | Out-Null

# immer als UTF-8 lesen: PowerShell 5.1 nimmt ohne charset-Angabe Latin-1
function Get-Json([string]$Url, [int]$Timeout = 25) {
    $r = Invoke-WebRequest -Uri $Url -UserAgent $UA -TimeoutSec $Timeout -UseBasicParsing
    [Text.Encoding]::UTF8.GetString($r.RawContentStream.ToArray()) | ConvertFrom-Json
}
function T([string]$TextEn, [string]$TextDe) { if ($De) { $TextDe } else { $TextEn } }

# Texte je weather.com-Symbolnummer (keine Kommas: die Regex der Skins trennen daran)
$Phrase = @{
    3 = (T 'Severe Thunderstorms' 'Schwere Gewitter'); 4 = (T 'Thunderstorms' 'Gewitter')
    8 = (T 'Freezing Drizzle' 'Gefrierender Nieselregen'); 9 = (T 'Drizzle' 'Nieselregen')
    10 = (T 'Freezing Rain' 'Gefrierender Regen'); 11 = (T 'Light Rain' 'Leichter Regen'); 12 = (T 'Rain' 'Regen')
    13 = (T 'Snow Grains' 'Schneegriesel'); 14 = (T 'Light Snow' 'Leichter Schneefall'); 16 = (T 'Snow' 'Schneefall')
    18 = (T 'Sleet' 'Schneeregen'); 20 = (T 'Fog' 'Nebel'); 26 = (T 'Cloudy' 'Bedeckt')
    29 = (T 'Partly Cloudy' 'Teilweise bewölkt'); 30 = (T 'Partly Cloudy' 'Teilweise bewölkt')
    31 = (T 'Clear' 'Klar'); 32 = (T 'Sunny' 'Sonnig'); 33 = (T 'Mostly Clear' 'Überwiegend klar')
    34 = (T 'Mostly Sunny' 'Überwiegend sonnig'); 39 = (T 'Showers' 'Schauer'); 40 = (T 'Heavy Rain' 'Starker Regen')
    41 = (T 'Snow Showers' 'Schneeschauer'); 42 = (T 'Heavy Snow' 'Starker Schneefall'); 45 = (T 'Showers' 'Schauer')
    46 = (T 'Snow Showers' 'Schneeschauer'); 47 = (T 'Thunderstorms' 'Gewitter')
}

# WMO-Wettercode (Open-Meteo) -> weather.com-Symbol
function Convert-Wmo($code, [bool]$day) {
    if ($null -eq $code) { return 26 }
    switch ([int]$code) {
        0 { if ($day) { 32 } else { 31 } } 1 { if ($day) { 34 } else { 33 } } 2 { if ($day) { 30 } else { 29 } }
        3 { 26 } { $_ -in 45, 48 } { 20 } { $_ -in 51, 53, 55 } { 9 } { $_ -in 56, 57 } { 8 }
        61 { 11 } 63 { 12 } 65 { 40 } { $_ -in 66, 67 } { 10 } 71 { 14 } 73 { 16 } 75 { 42 } 77 { 13 }
        { $_ -in 80, 81 } { if ($day) { 39 } else { 45 } } 82 { 40 } { $_ -in 85, 86 } { if ($day) { 41 } else { 46 } }
        95 { 4 } { $_ -in 96, 99 } { 3 } default { 26 }
    }
}

# MET-Norway-Symbolname -> weather.com-Symbol
function Convert-MetSymbol([string]$s) {
    if (-not $s) { return 26 }
    $day = $s -notmatch '_night'
    if ($s -match 'thunder') { return 4 }
    if ($s -match 'sleet') { return 18 }
    if ($s -match 'snow') { if ($s -match 'heavy') { return 42 }; if ($s -match 'showers') { if ($day) { return 41 } else { return 46 } }; if ($s -match 'light') { return 14 }; return 16 }
    if ($s -match 'rain') { if ($s -match 'heavy') { return 40 }; if ($s -match 'showers') { if ($day) { return 39 } else { return 45 } }; if ($s -match 'light') { return 11 }; return 12 }
    if ($s -match 'fog') { return 20 }
    if ($s -match '^cloudy') { return 26 }
    if ($s -match 'partlycloudy') { if ($day) { return 30 } else { return 29 } }
    if ($s -match 'fair') { if ($day) { return 34 } else { return 33 } }
    if ($day) { 32 } else { 31 }
}

function U-Temp($c) { if ($null -eq $c) { return $null }; if ($Units -eq 'e') { [math]::Round($c * 9 / 5 + 32) } else { [math]::Round($c) } }
function U-Speed($kmh) { if ($null -eq $kmh) { return $null }; if ($Units -eq 'm') { [math]::Round($kmh) } else { [math]::Round($kmh / 1.609344) } }
function U-Dist($km) { if ($null -eq $km) { return $null }; if ($Units -eq 'm') { [math]::Round($km, 1) } else { [math]::Round($km / 1.609344, 1) } }
function U-Precip($mm) { if ($null -eq $mm) { return $null }; if ($Units -eq 'e') { [math]::Round($mm / 25.4, 2) } else { [math]::Round($mm, 1) } }
function U-Snow($cm) { if ($null -eq $cm) { return $null }; if ($Units -eq 'e') { [math]::Round($cm / 2.54, 1) } else { [math]::Round($cm, 1) } }
function U-Press($hpa) { if ($null -eq $hpa) { return $null }; if ($Units -eq 'e') { [math]::Round($hpa * 0.02953, 2) } else { [math]::Round($hpa, 1) } }

function Get-Cardinal($deg) {
    if ($null -eq $deg) { return $null }
    $n = 'N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE', 'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW'
    $c = $n[[int][math]::Floor((([double]$deg % 360) + 11.25) / 22.5) % 16]
    if ($De) { $c -replace 'E', 'O' } else { $c }
}
function Get-UvText($uv) {
    if ($null -eq $uv) { return $null }
    if ($uv -lt 3) { T 'Low' 'Niedrig' } elseif ($uv -lt 6) { T 'Moderate' 'Mäßig' } elseif ($uv -lt 8) { T 'High' 'Hoch' } elseif ($uv -lt 11) { T 'Very High' 'Sehr hoch' } else { T 'Extreme' 'Extrem' }
}
function Get-FeelsLike($t, $kmh, $rh) {
    if ($null -eq $t) { return $null }
    if ($t -le 10 -and $kmh -gt 4.8) { $v = [math]::Pow($kmh, 0.16); return 13.12 + 0.6215 * $t - 11.37 * $v + 0.3965 * $t * $v }
    if ($t -ge 27 -and $null -ne $rh) { return $t + 0.33 * ($rh / 100 * 6.105 * [math]::Exp(17.27 * $t / (237.7 + $t))) - 4 }
    $t
}
function Fmt-Time([DateTimeOffset]$d) { $d.ToString("yyyy-MM-dd'T'HH:mm:ss", $Inv) + $d.ToString('zzz', $Inv).Replace(':', '') }

# Mondphase aus dem Datum (synodischer Monat ab Neumond 2000-01-06 18:14 UTC)
function Get-Moon([datetime]$date) {
    $age = (($date.ToUniversalTime().AddHours(12) - [datetime]::new(2000, 1, 6, 18, 14, 0, [DateTimeKind]::Utc)).TotalDays % 29.530588853 + 29.530588853) % 29.530588853
    $i = [int][math]::Floor(($age / 29.530588853) * 8 + 0.5) % 8
    $codes = 'N', 'WXC', 'FQ', 'WXG', 'F', 'WNG', 'LQ', 'WNC'
    $names = if ($De) { 'Neumond', 'Zunehmende Sichel', 'Erstes Viertel', 'Zunehmender Mond', 'Vollmond', 'Abnehmender Mond', 'Letztes Viertel', 'Abnehmende Sichel' } else { 'New Moon', 'Waxing Crescent', 'First Quarter', 'Waxing Gibbous', 'Full Moon', 'Waning Gibbous', 'Last Quarter', 'Waning Crescent' }
    [pscustomobject]@{ Code = $codes[$i]; Name = $names[$i]; Day = [int][math]::Floor($age) }
}

# Zeitversatz des Orts an einem Tag. Die Dienste nennen nur den heutigen: stimmt er mit dem dieses PCs überein, gilt dessen Zeitumstellung mit
function Get-DayOffset([datetime]$date, [string]$offset) {
    $o = [TimeSpan]::Parse($offset.TrimStart('+'), $Inv)
    if ($o -eq [TimeZoneInfo]::Local.GetUtcOffset([DateTimeOffset]::Now)) { [TimeZoneInfo]::Local.GetUtcOffset($date.Date.AddHours(12)) } else { $o }
}
function Fmt-Offset([TimeSpan]$o) { $(if ($o.Ticks -lt 0) { '-' } else { '+' }) + $o.ToString("hh\:mm", $Inv) }

# Sonnenauf- und -untergang (NOAA-Näherung, auf etwa 3 Minuten genau); Polartag 00:00-23:59, Polarnacht 12:00-12:00
function Get-Sun([datetime]$date, [TimeSpan]$o) {
    $rad = [math]::PI / 180; $g = 2 * [math]::PI / 365 * ($date.DayOfYear - 0.5 - $LonD / 360)
    $eq = 229.18 * (0.000075 + 0.001868 * [math]::Cos($g) - 0.032077 * [math]::Sin($g) - 0.014615 * [math]::Cos(2 * $g) - 0.040849 * [math]::Sin(2 * $g))
    $dec = 0.006918 - 0.399912 * [math]::Cos($g) + 0.070257 * [math]::Sin($g) - 0.006758 * [math]::Cos(2 * $g) + 0.000907 * [math]::Sin(2 * $g) - 0.002697 * [math]::Cos(3 * $g) + 0.00148 * [math]::Sin(3 * $g)
    $c = [math]::Cos(90.833 * $rad) / ([math]::Cos($LatD * $rad) * [math]::Cos($dec)) - [math]::Tan($LatD * $rad) * [math]::Tan($dec)
    if ($c -le -1) { $a = 0; $b = 1439 } elseif ($c -ge 1) { $a = $b = 720 } else {
        $noon = 720 - 4 * $LonD - $eq + $o.TotalMinutes; $w = 4 * [math]::Acos($c) / $rad
        $a = [math]::Round($noon - $w); $b = [math]::Round($noon + $w)
    }
    foreach ($m in $a, $b) { Fmt-Time ([DateTimeOffset]::new($date.Date.AddMinutes((($m % 1440) + 1440) % 1440), $o)) }
}

# Mondzeiten von MET Norway, je Tag und Ort zwischengespeichert (die API will keine Dauerabfragen)
function Get-MoonTimes([datetime]$date, [string]$offset) {
    $cacheFile = Join-Path $DataDir 'astro-cache.json'
    $cache = @{}
    if (Test-Path $cacheFile) { try { (Get-Content $cacheFile -Raw -Encoding UTF8 | ConvertFrom-Json).PSObject.Properties | ForEach-Object { $cache[$_.Name] = $_.Value } } catch {} }
    $day = $date.ToString('yyyy-MM-dd', $Inv)
    $key = '{0}|{1}|{2}|{3}' -f $Lat, $Lon, $offset, $day
    if (-not $cache.ContainsKey($key)) {
        # nach einem Fehlschlag nicht weiter warten: Rainmeter bricht das Skript nach 90 s ab, bevor weather.json geschrieben ist
        if ($script:AstroDown) { return $null }
        try {
            $moon = Get-Json "https://api.met.no/weatherapi/sunrise/3.0/moon?lat=$Lat&lon=$Lon&date=$day&offset=$([uri]::EscapeDataString($offset))" 10
            $cache[$key] = [pscustomobject]@{ moonrise = $moon.properties.moonrise.time; moonset = $moon.properties.moonset.time }
            $keep = @{}; $cutoff = (Get-Date).AddDays(-2).ToString('yyyy-MM-dd', $Inv)
            foreach ($k in $cache.Keys) { if ($k.Split('|')[-1] -ge $cutoff) { $keep[$k] = $cache[$k] } }
            [IO.File]::WriteAllText($cacheFile, ($keep | ConvertTo-Json -Compress), (New-Object Text.UTF8Encoding $false))
        } catch { $script:AstroDown = $true; return $null }
    }
    $cache[$key]
}
function Fmt-Iso($s) { if (-not $s) { return '' }; Fmt-Time ([DateTimeOffset]::Parse($s, $Inv)) }

# Ortsname, Land und Ländercode über OpenStreetMap (einmal je Ort zwischengespeichert)
function Get-Place {
    $cacheFile = Join-Path $DataDir 'place-cache.json'
    $key = "$Lat|$Lon|$($Culture.Name)"
    if (Test-Path $cacheFile) { try { $c = Get-Content $cacheFile -Raw -Encoding UTF8 | ConvertFrom-Json; if ($c.key -eq $key) { return $c } } catch {} }
    $p = [pscustomobject]@{ key = $key; name = "$Lat / $Lon"; district = ''; districtCode = ''; country = ''; countryCode = '' }
    try {
        $r = Get-Json "https://nominatim.openstreetmap.org/reverse?format=jsonv2&zoom=10&lat=$Lat&lon=$Lon&accept-language=$($Culture.TwoLetterISOLanguageName)"
        $a = $r.address
        # auf See gibt es keine Adresse: dann bleiben die Koordinaten als Name
        $nm = @($a.city, $a.town, $a.village, $a.municipality, $a.county, $r.name | Where-Object { $_ })[0]; if ($nm) { $p.name = $nm }
        $p.district = "$($a.state)"; $p.districtCode = "$($a.'ISO3166-2-lvl4')" -replace '^.*-', ''
        $p.country = "$($a.country)"; $p.countryCode = "$($a.country_code)".ToUpper()
        [IO.File]::WriteAllText($cacheFile, ($p | ConvertTo-Json -Compress), (New-Object Text.UTF8Encoding $false))
    } catch { $script:AlertFail = $true }  # ohne Land keine Warnungen
    $p
}

# Amtliche Warnungen dort, wo der nationale Dienst eine freie Schnittstelle hat: AT (GeoSphere), DE (DWD über Bright Sky), US (NWS)
function Get-Alerts([string]$cc) {
    $list = @()
    try {
        switch ($cc) {
            'AT' {
                $r = Get-Json "https://warnungen.zamg.at/wsapp/api/getWarningsForCoords?lon=$Lon&lat=$Lat&lang=$(if ($De) { 'de' } else { 'en' })"
                foreach ($w in $r.properties.warnings) {
                    $wp = $w.properties; $lvl = [int]$wp.warnstufeid
                    $types = if ($De) { @{1 = 'Sturm'; 2 = 'Regen'; 3 = 'Schnee'; 4 = 'Glatteis'; 5 = 'Gewitter'; 6 = 'Hitze'; 7 = 'Kälte' } } else { @{1 = 'Wind'; 2 = 'Rain'; 3 = 'Snow'; 4 = 'Black ice'; 5 = 'Thunderstorm'; 6 = 'Heat'; 7 = 'Cold' } }
                    $end = $null; try { $end = [datetime]::ParseExact($wp.end, 'dd.MM.yyyy HH:mm', $Inv) } catch {}
                    $list += , @($types[[int]$wp.warntypid], $lvl, $wp.text, $end)
                }
            }
            'DE' {
                $r = Get-Json "https://api.brightsky.dev/alerts?lat=$Lat&lon=$Lon"
                foreach ($a in $r.alerts) {
                    $lvl = @{ minor = 1; moderate = 2; severe = 3; extreme = 4 }[$a.severity]
                    $ev = $Culture.TextInfo.ToTitleCase($(if ($De) { $a.event_de } else { $a.event_en }).ToLower())
                    $list += , @($ev, $lvl, $(if ($De) { $a.headline_de } else { $a.headline_en }), $(if ($a.expires) { [DateTimeOffset]::Parse($a.expires, $Inv) }))
                }
            }
            'US' {
                $r = Get-Json "https://api.weather.gov/alerts/active?point=$Lat,$Lon"
                foreach ($f in $r.features) {
                    $lvl = @{ Minor = 1; Moderate = 2; Severe = 3; Extreme = 4 }[$f.properties.severity]
                    $e = $(if ($f.properties.ends) { $f.properties.ends } else { $f.properties.expires })
                    $list += , @($f.properties.event, $lvl, $f.properties.headline, $(if ($e) { [DateTimeOffset]::Parse($e, $Inv) }))
                }
            }
        }
    } catch { $script:AlertFail = $true }  # sonst sieht ein Ausfall aus wie "keine Warnung"
    $script:AlertList = $list
    if (-not $list.Count) { return $null }
    # weather.com zählt umgekehrt: 1 = Extreme ... 4 = Minor
    $sev = @{ 1 = 'Minor'; 2 = 'Moderate'; 3 = 'Severe'; 4 = 'Extreme' }
    $i = 0
    # kein "$list | Select-Object": eine einzelne Warnung würde dabei in ihre Felder zerlegt
    $alerts = foreach ($l in $list[0..([math]::Min(8, $list.Count) - 1)]) {
        $i++
        $lvl = if ($l[1]) { [int]$l[1] } else { 1 }
        [ordered]@{ detailKey = "sonder$i"; messageTypeCode = 1; eventDescription = "$($l[0])" -replace '"', "'"; severityCode = 5 - $lvl; severity = $sev[$lvl]; source = $cc; headlineText = "$($l[2])" -replace '"', "'" -replace '\s+', ' '; areaName = '' }
    }
    # metadata steht auch im Original davor: die Regex in WeatherComJSONAlerts.inc verlangt ein Komma vor "alerts"
    [ordered]@{ metadata = $null; alerts = @($alerts) }
}

function New-Location($place, [string]$tzAbbr) {
    [ordered]@{ location = [ordered]@{ latitude = $LatD; longitude = $LonD; adminDistrict = $place.district; adminDistrictCode = $place.districtCode; country = $place.country; countryCode = $place.countryCode; displayName = $place.name; ianaTimeZone = ''; timeZoneAbbreviation = $tzAbbr } }
}

# Baut aus einheitlichen metrischen Tageswerten die weather.com-Struktur. $days: Liste mit Date, Max, Min, Rain, Snow, IconDay, IconNight, Pop, Wind, WindDir, Uv, Sunrise, Sunset
function New-Daily($days, [string]$offset) {
    $dn = $Culture.DateTimeFormat
    $d = [ordered]@{ calendarDayTemperatureMax = @(); calendarDayTemperatureMin = @(); dayOfWeek = @(); expirationTimeUtc = @(); moonPhase = @(); moonPhaseCode = @(); moonPhaseDay = @(); moonriseTimeLocal = @(); moonriseTimeUtc = @(); moonsetTimeLocal = @(); moonsetTimeUtc = @(); narrative = @(); qpf = @(); qpfSnow = @(); sunriseTimeLocal = @(); sunriseTimeUtc = @(); sunsetTimeLocal = @(); sunsetTimeUtc = @(); temperatureMax = @(); temperatureMin = @(); validTimeLocal = @(); validTimeUtc = @() }
    $p = [ordered]@{ cloudCover = @(); dayOrNight = @(); daypartName = @(); iconCode = @(); iconCodeExtend = @(); narrative = @(); precipChance = @(); precipType = @(); qpf = @(); qpfSnow = @(); qualifierCode = @(); qualifierPhrase = @(); relativeHumidity = @(); snowRange = @(); temperature = @(); temperatureHeatIndex = @(); temperatureWindChill = @(); thunderCategory = @(); thunderIndex = @(); uvDescription = @(); uvIndex = @(); windDirection = @(); windDirectionCardinal = @(); windPhrase = @(); windSpeed = @(); wxPhraseLong = @(); wxPhraseShort = @() }
    $n = 0
    foreach ($x in $days) {
        # Tag ohne Werte (Lücke im Regionalmodell): Symbol 44 "keine Daten", kein Text
        $gap = $null -eq $x.Max
        if ($gap) { $x.IconDay = $x.IconNight = 44 }
        $date = [datetime]$x.Date
        $o = Get-DayOffset $date $offset
        $astro = if ($n -lt 7) { Get-MoonTimes $date (Fmt-Offset $o) } else { $null }
        $moon = Get-Moon $date
        $sun = Get-Sun $date $o
        $sr = if ($x.Sunrise) { $x.Sunrise } else { $sun[0] }
        $ss = if ($x.Sunset) { $x.Sunset } else { $sun[1] }
        $d.calendarDayTemperatureMax += U-Temp $x.Max; $d.calendarDayTemperatureMin += U-Temp $x.Min
        $d.dayOfWeek += $dn.GetDayName($date.DayOfWeek); $d.expirationTimeUtc += 0
        $d.moonPhase += $moon.Name; $d.moonPhaseCode += $moon.Code; $d.moonPhaseDay += $moon.Day
        $mr = if ($astro) { Fmt-Iso $astro.moonrise } else { '' }; $ms = if ($astro) { Fmt-Iso $astro.moonset } else { '' }
        $d.moonriseTimeLocal += $mr; $d.moonriseTimeUtc += 0; $d.moonsetTimeLocal += $ms; $d.moonsetTimeUtc += 0
        # Kurztext für "Heute:"/Tooltips (Open-Meteo und MET liefern keinen); ohne Komma, die Skin-Regex trennt daran
        $pop = if ($null -ne $x.Pop) { ' ' + ((T 'Precipitation {0} %.' 'Niederschlag {0} %.') -f [math]::Round($x.Pop)) } else { '' }
        $d.narrative += $(if ($gap) { '' } else { '{0}. {1} {2}° / {3}°.{4}' -f $Phrase[[int]$x.IconDay], (T 'High/low' 'Höchst/Tiefst'), (U-Temp $x.Max), (U-Temp $x.Min), $pop }); $d.qpf += U-Precip $x.Rain; $d.qpfSnow += U-Snow $x.Snow
        $d.sunriseTimeLocal += $sr; $d.sunriseTimeUtc += 0; $d.sunsetTimeLocal += $ss; $d.sunsetTimeUtc += 0
        $d.temperatureMax += U-Temp $x.Max; $d.temperatureMin += U-Temp $x.Min
        $d.validTimeLocal += ($date.ToString("yyyy-MM-dd'T'07:00:00", $Inv) + $offset.Replace(':', '')); $d.validTimeUtc += 0
        foreach ($part in 'D', 'N') {
            $icon = if ($part -eq 'D') { $x.IconDay } else { $x.IconNight }
            $name = if ($n -eq 0) { if ($part -eq 'D') { T 'Today' 'Heute' } else { T 'Tonight' 'Heute Nacht' } } elseif ($part -eq 'D') { $dn.GetDayName($date.DayOfWeek) } else { (T '{0} night' '{0} Nacht') -f $dn.GetDayName($date.DayOfWeek) }
            $p.cloudCover += $null; $p.dayOrNight += $part; $p.daypartName += $name; $p.iconCode += $icon; $p.iconCodeExtend += $icon * 100
            $p.narrative += $(if ($gap) { '' } else { '{0}. {1} {2}°.{3}' -f $Phrase[[int]$icon], $(if ($part -eq 'D') { T 'High' 'Höchstwert' } else { T 'Low' 'Tiefstwert' }), (U-Temp $(if ($part -eq 'D') { $x.Max } else { $x.Min })), $pop }); $p.precipChance += $x.Pop; $p.precipType += $(if ($x.Snow -gt 0) { 'snow' } else { 'rain' })
            $p.qpf += U-Precip ($x.Rain / 2); $p.qpfSnow += U-Snow ($x.Snow / 2); $p.qualifierCode += $null; $p.qualifierPhrase += $null
            $p.relativeHumidity += $null; $p.snowRange += ''; $p.temperature += U-Temp $(if ($part -eq 'D') { $x.Max } else { $x.Min })
            $p.temperatureHeatIndex += U-Temp $x.Max; $p.temperatureWindChill += U-Temp $x.Min; $p.thunderCategory += $null; $p.thunderIndex += 0
            $p.uvDescription += Get-UvText $x.Uv; $p.uvIndex += $(if ($null -ne $x.Uv) { [math]::Round($x.Uv) } else { $null })
            $p.windDirection += $(if ($null -ne $x.WindDir) { [math]::Round($x.WindDir) } else { $null }); $p.windDirectionCardinal += Get-Cardinal $x.WindDir; $p.windPhrase += $null; $p.windSpeed += U-Speed $x.Wind
            $p.wxPhraseLong += $Phrase[[int]$icon]; $p.wxPhraseShort += $Phrase[[int]$icon]
        }
        $n++
    }
    $d.daypart = @($p)
    $d
}

function New-Current($c) {
    $icon = [int]$c.Icon
    [ordered]@{ cloudCeiling = $null; cloudCover = $(if ($null -ne $c.Cloud) { [math]::Round($c.Cloud) } else { $null }); cloudCoverPhrase = $Phrase[$icon]; dayOfWeek = $Culture.DateTimeFormat.GetDayName($c.Time.DayOfWeek); dayOrNight = $(if ($c.IsDay) { 'D' } else { 'N' }); expirationTimeUtc = 0
        iconCode = $icon; iconCodeExtend = $icon * 100; obsQualifierCode = $null; obsQualifierSeverity = $null; precip1Hour = U-Precip $c.Precip1h; precip6Hour = $null; precip24Hour = U-Precip $c.Precip24h
        pressureAltimeter = U-Press $c.Pressure; pressureChange = U-Press $c.PressureChange; pressureMeanSeaLevel = U-Press $c.Pressure
        pressureTendencyCode = $c.Tendency; pressureTendencyTrend = @((T 'Steady' 'Gleichbleibend'), (T 'Rising' 'Steigend'), (T 'Falling' 'Fallend'))[$c.Tendency]
        relativeHumidity = $(if ($null -ne $c.Humidity) { [math]::Round($c.Humidity) } else { $null }); snow1Hour = $null; snow6Hour = $null; snow24Hour = $null
        sunriseTimeLocal = $c.Sunrise; sunriseTimeUtc = 0; sunsetTimeLocal = $c.Sunset; sunsetTimeUtc = 0
        temperature = U-Temp $c.Temp; temperatureChange24Hour = $null; temperatureDewPoint = U-Temp $c.Dew; temperatureFeelsLike = U-Temp $c.Feels
        temperatureHeatIndex = U-Temp $c.Temp; temperatureMax24Hour = U-Temp $c.Max24; temperatureMaxSince7Am = U-Temp $c.Max7; temperatureMin24Hour = U-Temp $c.Min24
        temperatureWetBulbGlobe = $null; temperatureWindChill = U-Temp $c.Feels; uvDescription = Get-UvText $c.Uv; uvIndex = $(if ($null -ne $c.Uv) { [math]::Round($c.Uv) } else { $null })
        validTimeLocal = Fmt-Time $c.Time; validTimeUtc = $c.Time.ToUnixTimeSeconds(); visibility = U-Dist $c.Visibility
        windDirection = $(if ($null -ne $c.WindDir) { [math]::Round($c.WindDir) } else { $null }); windDirectionCardinal = Get-Cardinal $c.WindDir; windGust = U-Speed $c.Gust; windSpeed = U-Speed $c.Wind
        wxPhraseLong = $Phrase[$icon]; wxPhraseMedium = $Phrase[$icon]; wxPhraseShort = $Phrase[$icon] }
}

function New-Hourly($hours) {
    $h = [ordered]@{ cloudCover = @(); dayOfWeek = @(); dayOrNight = @(); expirationTimeUtc = @(); iconCode = @(); iconCodeExtend = @(); precipChance = @(); precipType = @(); pressureMeanSeaLevel = @(); qpf = @(); qpfSnow = @(); relativeHumidity = @(); temperature = @(); validTimeLocal = @(); validTimeUtc = @(); wxPhraseLong = @() }
    foreach ($x in ($hours | Select-Object -First 12)) {
        $h.cloudCover += $null; $h.dayOfWeek += $Culture.DateTimeFormat.GetDayName($x.Time.DayOfWeek); $h.dayOrNight += $(if ($x.IsDay) { 'D' } else { 'N' }); $h.expirationTimeUtc += 0
        $h.iconCode += $x.Icon; $h.iconCodeExtend += $x.Icon * 100; $h.precipChance += $(if ($null -ne $x.Pop) { [int]$x.Pop } else { 0 }); $h.precipType += 'rain'
        $h.pressureMeanSeaLevel += $null; $h.qpf += U-Precip $x.Rain; $h.qpfSnow += $null; $h.relativeHumidity += $null
        $h.temperature += U-Temp $x.Temp; $h.validTimeLocal += Fmt-Time $x.Time; $h.validTimeUtc += $x.Time.ToUnixTimeSeconds(); $h.wxPhraseLong += $Phrase[[int]$x.Icon]
    }
    $h
}

function Get-Max($a) { $v = @($a | Where-Object { $null -ne $_ }); if ($v.Count) { ($v | Measure-Object -Maximum).Maximum } else { $null } }
function Get-Min($a) { $v = @($a | Where-Object { $null -ne $_ }); if ($v.Count) { ($v | Measure-Object -Minimum).Minimum } else { $null } }
function Get-Sum($a) { $v = @($a | Where-Object { $null -ne $_ }); if ($v.Count) { ($v | Measure-Object -Sum).Sum } else { 0 } }

function Get-OpenMeteo {
    $hv = 'temperature_2m,relative_humidity_2m,dew_point_2m,apparent_temperature,precipitation_probability,precipitation,weather_code,pressure_msl,cloud_cover,visibility,wind_speed_10m,wind_direction_10m,wind_gusts_10m,uv_index,is_day'
    $dv = 'weather_code,temperature_2m_max,temperature_2m_min,sunrise,sunset,uv_index_max,precipitation_sum,snowfall_sum,precipitation_probability_max,wind_speed_10m_max,wind_direction_10m_dominant'
    $url = "https://api.open-meteo.com/v1/forecast?latitude=$Lat&longitude=$Lon&hourly=$hv&daily=$dv&timezone=auto&past_days=1&forecast_days=15&models="
    # Regionalmodelle (z. B. GeoSphere AROME) liefern außerhalb ihres Gebiets einen Fehler oder leere Werte: dann das beste Modell
    $r = $null; $script:UsedModel = $Model
    try { $r = Get-Json ($url + $Model) } catch {}
    if ($null -eq $r -or $null -eq (@($r.hourly.temperature_2m) | Where-Object { $null -ne $_ } | Select-Object -First 1)) { $r = Get-Json ($url + 'best_match'); $script:UsedModel = 'best_match' }
    # Regionalmodelle rechnen nur 2-10 Tage: Lücken danach mit dem besten Modell füllen (gleiche Zeitachse)
    elseif ($Model -ne 'best_match' -and (@($r.daily.temperature_2m_max) -contains $null -or @($r.hourly.temperature_2m) -contains $null)) {
        $b = $null
        foreach ($try in 1, 2) { try { $b = Get-Json ($url + 'best_match') 12; break } catch { $gap = $_ } }
        if ($b) {
            foreach ($sec in 'hourly', 'daily') { foreach ($p in $r.$sec.PSObject.Properties.Name) {
                $a = $r.$sec.$p; $f = $b.$sec.$p
                if ($p -eq 'time' -or $a -isnot [array] -or $f -isnot [array] -or $a.Count -ne $f.Count) { continue }
                for ($k = 0; $k -lt $a.Count; $k++) { if ($null -eq $a[$k]) { $a[$k] = $f[$k] } } } }
        # ohne Lückenfüllung fehlen Tage der 5-Tage-Ansicht: lieber die alten Daten behalten, wenn sie zu Ort und Einheit passen ([0] ist gestern)
        } elseif (@($r.daily.temperature_2m_max)[1..5] -contains $null) {
            $st = Read-State; if ($st -and $st.lat -eq $Lat -and $st.lon -eq $Lon -and $st.units -eq $Units) { throw $gap }
        }
    }
    $off = [TimeSpan]::FromSeconds($r.utc_offset_seconds)
    $offset = Fmt-Offset $off
    # Open-Meteo rechnet alle Tage mit dem heutigen Versatz: nach einer Zeitumstellung auf die neue Ortszeit umrechnen
    $sameTz = $off -eq [TimeZoneInfo]::Local.GetUtcOffset([DateTimeOffset]::Now)
    $local = { param($s) $z = [DateTimeOffset]::new([datetime]::ParseExact($s, "yyyy-MM-dd'T'HH:mm", $Inv), $off); if ($sameTz) { [TimeZoneInfo]::ConvertTime($z, [TimeZoneInfo]::Local) } else { $z } }
    $H = $r.hourly
    $times = @($H.time | ForEach-Object { & $local $_ })
    $nowLocal = [DateTimeOffset]::UtcNow.ToOffset($off)
    $i = 0; while ($i -lt $times.Count - 1 -and $times[$i + 1] -le $nowLocal) { $i++ }
    # aktuelle Stunde ist Messwert-Ersatz; fehlt ein Wert, die nächste mit Wert nehmen
    function hv($name, $idx) { $a = $H.$name; for ($k = $idx; $k -lt [math]::Min($idx + 3, $a.Count); $k++) { if ($null -ne $a[$k]) { return $a[$k] } }; $null }
    $today = $nowLocal.ToString('yyyy-MM-dd', $Inv)
    $di = [array]::IndexOf(@($r.daily.time), $today)
    $since7 = @(for ($k = 0; $k -le $i; $k++) { if ($times[$k].ToString('yyyy-MM-dd', $Inv) -eq $today -and $times[$k].Hour -ge 7) { $H.temperature_2m[$k] } })
    $p3 = $(if ($i -ge 3) { $H.pressure_msl[$i - 3] } else { $null }); $pn = hv 'pressure_msl' $i
    $pc = $(if ($null -ne $p3 -and $null -ne $pn) { $pn - $p3 } else { 0 })
    $fmtSun = { param($s) if ($s) { Fmt-Time (& $local $s) } else { '' } }
    $isDay = [bool](hv 'is_day' $i)
    $cur = [pscustomobject]@{
        Time = $times[$i]; IsDay = $isDay; Icon = (Convert-Wmo (hv 'weather_code' $i) $isDay); Temp = hv 'temperature_2m' $i; Feels = hv 'apparent_temperature' $i; Dew = hv 'dew_point_2m' $i
        Humidity = hv 'relative_humidity_2m' $i; Pressure = $pn; PressureChange = $pc; Tendency = $(if ($pc -gt 1) { 1 } elseif ($pc -lt -1) { 2 } else { 0 })
        Wind = hv 'wind_speed_10m' $i; WindDir = hv 'wind_direction_10m' $i; Gust = hv 'wind_gusts_10m' $i; Uv = hv 'uv_index' $i; Cloud = hv 'cloud_cover' $i
        Visibility = $(if ($null -ne (hv 'visibility' $i)) { (hv 'visibility' $i) / 1000 } else { $null }); Precip1h = hv 'precipitation' $i
        Precip24h = Get-Sum @($H.precipitation[[math]::Max(0, $i - 23)..$i]); Max24 = Get-Max @($H.temperature_2m[[math]::Max(0, $i - 23)..$i]); Min24 = Get-Min @($H.temperature_2m[[math]::Max(0, $i - 23)..$i])
        Max7 = $(if ($since7.Count) { Get-Max $since7 } else { hv 'temperature_2m' $i })
        Sunrise = (& $fmtSun $r.daily.sunrise[$di]); Sunset = (& $fmtSun $r.daily.sunset[$di])
    }
    $D = $r.daily
    $days = for ($k = [math]::Max(0, $di); $k -lt $D.time.Count; $k++) {
        $date = [datetime]::ParseExact($D.time[$k], 'yyyy-MM-dd', $Inv)
        # Nachtsymbol: Wetter der Stunde um Mitternacht nach diesem Tag
        $ni = [array]::IndexOf(@($H.time), $date.AddDays(1).ToString("yyyy-MM-dd'T'00:00", $Inv))
        [pscustomobject]@{ Date = $date; Max = $D.temperature_2m_max[$k]; Min = $D.temperature_2m_min[$k]; Rain = $D.precipitation_sum[$k]; Snow = $D.snowfall_sum[$k]
            IconDay = (Convert-Wmo $D.weather_code[$k] $true); IconNight = $(if ($ni -ge 0) { Convert-Wmo $H.weather_code[$ni] $false } else { Convert-Wmo $D.weather_code[$k] $false })
            Pop = $D.precipitation_probability_max[$k]; Wind = $D.wind_speed_10m_max[$k]; WindDir = $D.wind_direction_10m_dominant[$k]; Uv = $D.uv_index_max[$k]
            Sunrise = (& $fmtSun $D.sunrise[$k]); Sunset = (& $fmtSun $D.sunset[$k]) }
    }
    # Niederschlag gilt bei Open-Meteo für die Stunde VOR dem Zeitstempel: für die Stunde ab $k steht er bei $k + 1
    $hours = for ($k = $i + 1; $k -lt [math]::Min($i + 25, $times.Count); $k++) {
        $d = [bool]$H.is_day[$k]
        [pscustomobject]@{ Time = $times[$k]; IsDay = $d; Icon = (Convert-Wmo $H.weather_code[$k] $d); Pop = $H.precipitation_probability[$k + 1]; Temp = $H.temperature_2m[$k]; Rain = $H.precipitation[$k + 1]
            Feels = $H.apparent_temperature[$k]; Wind = $H.wind_speed_10m[$k]; WindDir = $H.wind_direction_10m[$k]; Gust = $H.wind_gusts_10m[$k]; Humidity = $H.relative_humidity_2m[$k]; Uv = $H.uv_index[$k]; Cloud = $H.cloud_cover[$k] }
    }
    [pscustomobject]@{ Current = $cur; Days = @($days); Hours = @($hours); Offset = $offset; TzAbbr = "$($r.timezone_abbreviation)" }
}

# shortcut: ohne probability_of_precipitation (nur Nordeuropa) gilt 'Niederschlag erwartet' als 100 %, sonst 0 %.
function Get-Pop($det) { if ($null -eq $det) { return $null }; if ($null -ne $det.probability_of_precipitation) { return [math]::Round($det.probability_of_precipitation) }; if ($det.precipitation_amount -gt 0) { 100 } else { 0 } }
function Get-MetNo {
    $r = Get-Json "https://api.met.no/weatherapi/locationforecast/2.0/complete?lat=$Lat&lon=$Lon"
    # MET liefert UTC ohne Zeitzone des Orts: den Versatz bringt Get-Nowcast mit; fällt das aus, gilt überall die Zeit dieses PCs
    $sameTz = $PlaceOff -eq [DateTimeOffset]::Now.Offset
    $ts = @($r.properties.timeseries)
    $rows = foreach ($t in $ts) {
        $time = [DateTimeOffset]::Parse($t.time, $Inv); $time = if ($sameTz) { [TimeZoneInfo]::ConvertTime($time, [TimeZoneInfo]::Local) } else { $time.ToOffset($PlaceOff) }
        $det = $t.data.instant.details
        $sym = if ($t.data.next_1_hours) { $t.data.next_1_hours.summary.symbol_code } elseif ($t.data.next_6_hours) { $t.data.next_6_hours.summary.symbol_code } else { $null }
        [pscustomobject]@{ Time = $time; T = $det.air_temperature; Rh = $det.relative_humidity; P = $det.air_pressure_at_sea_level; W = $(if ($null -ne $det.wind_speed) { $det.wind_speed * 3.6 } else { $null })
            Wd = $det.wind_from_direction; G = $(if ($null -ne $det.wind_speed_of_gust) { $det.wind_speed_of_gust * 3.6 } else { $null }); Dew = $det.dew_point_temperature; Uv = $det.ultraviolet_index_clear_sky
            Cloud = $det.cloud_area_fraction; Fog = $det.fog_area_fraction; Sym = $sym
            R1 = $t.data.next_1_hours.details.precipitation_amount; Pop1 = (Get-Pop $t.data.next_1_hours.details)
            R6 = $t.data.next_6_hours.details.precipitation_amount; Pop6 = (Get-Pop $t.data.next_6_hours.details); Hourly = [bool]$t.data.next_1_hours }
    }
    $off = $rows[0].Time.Offset
    $offset = Fmt-Offset $off
    $c = $rows[0]
    $p3 = $null; # MET liefert keine Vergangenheit: Drucktrend aus den nächsten 3 Stunden
    if ($rows.Count -gt 3 -and $null -ne $rows[3].P -and $null -ne $c.P) { $p3 = $rows[3].P - $c.P }
    $isDay = "$($c.Sym)" -notmatch '_night'
    $todayRows = @($rows | Where-Object { $_.Time.Date -eq $c.Time.Date })
    $cur = [pscustomobject]@{
        Time = $c.Time; IsDay = $isDay; Icon = (Convert-MetSymbol $c.Sym); Temp = $c.T; Feels = (Get-FeelsLike $c.T $c.W $c.Rh); Dew = $c.Dew; Humidity = $c.Rh
        Pressure = $c.P; PressureChange = $(if ($null -ne $p3) { $p3 } else { 0 }); Tendency = $(if ($p3 -gt 1) { 1 } elseif ($p3 -lt -1) { 2 } else { 0 })
        Wind = $c.W; WindDir = $c.Wd; Gust = $c.G; Uv = $c.Uv; Cloud = $c.Cloud; Visibility = $(if ($c.Fog -gt 50) { 0.5 } else { $null }); Precip1h = $c.R1
        Precip24h = $null; Max24 = (Get-Max $todayRows.T); Min24 = (Get-Min $todayRows.T); Max7 = $c.T; Sunrise = ''; Sunset = ''
    }
    $groups = @($rows | Group-Object { $_.Time.ToString('yyyy-MM-dd', $Inv) })
    $days = foreach ($g in $groups) {
        $g6 = @($g.Group); $date = $g6[0].Time.Date
        # letzter Tag hat oft nur die Zeile nach Mitternacht: kein echter Tag
        if ($g -eq $groups[-1] -and $groups.Count -gt 1 -and -not ($g6 | Where-Object { $_.Time.Hour -ge 12 })) { continue }
        $noon = $g6 | Sort-Object { [math]::Abs($_.Time.Hour - 13) } | Select-Object -First 1
        $night = $g6 | Sort-Object { [math]::Abs((($_.Time.Hour + 12) % 24) - 12) } | Select-Object -First 1
        # Zeilen nach der stündlichen Phase liegen 6 h auseinander (00/06/12/18 UTC, nicht Ortszeit): je Zeile die 6-h-Menge
        $rain = Get-Sum @($g6 | ForEach-Object { if ($_.Hourly) { $_.R1 } else { $_.R6 } })
        [pscustomobject]@{ Date = $date; Max = (Get-Max $g6.T); Min = (Get-Min $g6.T); Rain = $rain; Snow = 0
            IconDay = (Convert-MetSymbol ($noon.Sym -replace '_night', '_day')); IconNight = (Convert-MetSymbol ($night.Sym -replace '_day', '_night'))
            Pop = (Get-Max (@($g6.Pop1) + @($g6.Pop6))); Wind = (Get-Max $g6.W); WindDir = $noon.Wd; Uv = (Get-Max $g6.Uv); Sunrise = ''; Sunset = '' }
    }
    $hours = foreach ($x in ($rows | Select-Object -Skip 1 -First 24)) {
        [pscustomobject]@{ Time = $x.Time; IsDay = ("$($x.Sym)" -notmatch '_night'); Icon = (Convert-MetSymbol $x.Sym); Pop = $x.Pop1; Temp = $x.T; Rain = $x.R1
            Feels = (Get-FeelsLike $x.T $x.W $x.Rh); Wind = $x.W; WindDir = $x.Wd; Gust = $x.G; Humidity = $x.Rh; Uv = $x.Uv; Cloud = $x.Cloud }
    }
    $sun = Get-Sun $c.Time.Date $off
    $cur.Sunrise = $sun[0]; $cur.Sunset = $sun[1]
    $sr = [DateTimeOffset]::Parse($sun[0], $Inv).TimeOfDay; $ss = [DateTimeOffset]::Parse($sun[1], $Inv).TimeOfDay
    # Untergang nach Mitternacht (hoher Norden): Tag ist alles außer der kurzen Nacht dazwischen
    foreach ($h in @($hours) + $cur) { $x = $h.Time.TimeOfDay; $h.IsDay = $(if ($ss -ge $sr) { $x -ge $sr -and $x -lt $ss } else { $x -ge $sr -or $x -lt $ss }) }
    [pscustomobject]@{ Current = $cur; Days = @($days | Select-Object -First 15); Hours = @($hours); Offset = $offset; TzAbbr = '' }
}

function Write-Atomic([string]$text, [string]$path = $Out) {
    # eigener Name je Prozess und mehrere Versuche: bei Volllast kann die Sperre unten ablaufen, dann schreiben zwei Abrufe zugleich
    $tmp = "$path.$PID.tmp"
    [IO.File]::WriteAllText($tmp, $text, (New-Object Text.UTF8Encoding $false))
    for ($n = 1; ; $n++) {
        try { Move-Item -Force $tmp $path; return }
        catch { if ($n -ge 20) { Remove-Item $tmp -ErrorAction SilentlyContinue; throw }; Start-Sleep -Milliseconds (Get-Random -Minimum 20 -Maximum 120) }
    }
}

# Infozeile unter dem Wetter (Data\info.txt): Warnband, Regen in den nächsten 2 Stunden, Quelle
$SourceNames = @{ best_match = 'Open-Meteo'; geosphere_seamless = 'GeoSphere'; icon_seamless = 'DWD'
    meteoswiss_icon_seamless = 'MeteoSchweiz'; meteofrance_seamless = 'Météo-France'; italia_meteo_arpae_icon_2i = 'ItaliaMeteo'
    knmi_seamless = 'KNMI'; dmi_seamless = 'DMI'; metno_seamless = 'MET Nordic'; ukmo_seamless = 'Met Office'; gfs_seamless = 'NOAA'
    gem_seamless = 'ECCC'; jma_seamless = 'JMA'; bom_access_global = 'BOM'; ecmwf_ifs025 = 'ECMWF' }
function Get-SourceName {
    if ($Provider -eq 'weathercom') { return 'Weather.com' }
    if ($Provider -eq 'metno') { return 'MET Norway' }
    $n = $SourceNames[$script:UsedModel]; if (-not $n) { $n = $script:UsedModel }
    if ($script:UsedModel -eq 'best_match') { $n } else { "$n · Open-Meteo" }
}
# Zeitversatz des Orts: der des PCs, bis der Wetterdienst (unten) oder Get-Nowcast den richtigen liefert
$PlaceOff = [DateTimeOffset]::Now.Offset
# Uhrzeit am Ort; [datetime] ist schon Ortszeit, [DateTimeOffset] wird umgerechnet
function Fmt-Clock($t) {
    if ($t -is [DateTimeOffset]) { $t = $t.ToOffset($script:PlaceOff).DateTime }
    $hm = $t.ToString($Culture.DateTimeFormat.ShortTimePattern, $Culture)
    $days = ($t.Date - [DateTimeOffset]::UtcNow.ToOffset($script:PlaceOff).Date).Days
    if ($days -le 0) { $hm } elseif ($days -eq 1) { (T 'tomorrow ' 'morgen ') + $hm } else { $t.ToString('ddd ', $Culture) + $hm }
}
# Merkzettel des letzten erfolgreichen Abrufs: für welchen Ort und welche Einheit die Dateien gelten und wie lange Regenzeile und Warnung stimmen
function Read-State { try { Get-Content (Join-Path $DataDir 'state.json') -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json } catch { $null } }
function Write-State($warnEnd) {
    $u = [DateTimeOffset]::UtcNow
    # Warnung ohne Ende: nach 12 Stunden nicht mehr zeigen
    $we = if ($warnEnd -is [DateTimeOffset]) { $warnEnd } elseif ($warnEnd) { [DateTimeOffset]::new([datetime]::SpecifyKind($warnEnd, 'Unspecified'), $script:PlaceOff) } else { $u.AddHours(12) }
    Write-Atomic ([pscustomobject]@{ lat = $Lat; lon = $Lon; units = $Units; place = $place.name; off = ([TimeSpan]$script:PlaceOff).TotalMinutes
        time = $u.ToUnixTimeSeconds(); warnEnd = $we.ToUnixTimeSeconds() } | ConvertTo-Json -Compress) (Join-Path $DataDir 'state.json')
}
# Niederschlag der nächsten 2 Stunden in 15-Minuten-Schritten (Open-Meteo, egal welcher Dienst gewählt ist)
function Get-Nowcast {
    $none = @('', '0,0,0,0,0,0,0,0', '')
    try { $r = Get-Json "https://api.open-meteo.com/v1/forecast?latitude=$Lat&longitude=$Lon&minutely_15=precipitation,snowfall&forecast_minutely_15=97&timezone=auto" } catch {
        $script:NowcastFail = $true
        # MET Norway hat den Zeitversatz des Orts nur von hier: den letzten bekannten weiterverwenden
        $st = Read-State; if ($st -and $st.lat -eq $Lat -and $st.lon -eq $Lon) { if ($Provider -eq 'metno') { $script:PlaceOff = [TimeSpan]::FromMinutes($st.off) } }
        return $none
    }
    $off = $script:PlaceOff = [TimeSpan]::FromSeconds($r.utc_offset_seconds); $now = [DateTimeOffset]::UtcNow.ToOffset($off); $m = $r.minutely_15
    $slots = @(for ($k = 0; $k -lt @($m.time).Count; $k++) {
        $t = [DateTimeOffset]::new([datetime]::ParseExact($m.time[$k], "yyyy-MM-dd'T'HH:mm", $Inv), $off)
        # der Wert ist die Summe der 15 Minuten vor $t
        if ($t -gt $now) { [pscustomobject]@{ T = $t.AddMinutes(-15); P = [double]$m.precipitation[$k]; S = [double]$m.snowfall[$k] } }
    })
    $all = @($slots); $slots = @($all | Select-Object -First 8)
    $wet = @($slots | ForEach-Object { $_.P -ge 0.1 })
    if ($wet -notcontains $true) { return $none }
    # Ende: erste trockene Viertelstunde nach Beginn, bis zu 24 h voraus
    $on = [array]::IndexOf($wet, $true); $end = $all | Select-Object -Skip $on | Where-Object { $_.P -lt 0.1 } | Select-Object -First 1
    $max = ($slots | Measure-Object P -Maximum).Maximum
    $snow = ($slots | Measure-Object S -Sum).Sum -gt 0
    $what = if ($snow) { T 'snow' 'Schnee' } else { T 'rain' 'Regen' }
    $label = if ($max -lt 0.3) { (T 'Light ' 'Leichter ') + $what } elseif ($max -ge 2) { (T 'Heavy ' 'Starker ') + $what } else { $Culture.TextInfo.ToTitleCase($what) }
    if ($wet[0]) {
        $text = if ($end) { "$label " + (T 'until ' 'bis ') + (Fmt-Clock $end.T) } else { "$label " + (T 'for 24 h' '24 Std. lang') }
    } else {
        $text = "$label " + (T 'from ' 'ab ') + (Fmt-Clock $slots[[array]::IndexOf($wet, $true)].T)
    }
    $bars = @($slots | ForEach-Object { if ($_.P -ge 0.1) { [math]::Max(12, [math]::Min(100, [int][math]::Round([math]::Sqrt($_.P / 3) * 100))) } else { 0 } })
    while ($bars.Count -lt 8) { $bars += 0 }
    # Infokasten: Menge, stärkste Viertelstunde, Ende (falls es nicht schon in der Zeile steht)
    $uPr = $(if ($Units -eq 'e') { 'in' } else { 'mm' }); $top = $slots | Where-Object { $_.P -eq $max } | Select-Object -First 1
    $sum = U-Precip ($slots | Measure-Object P -Sum).Sum; $sum = if ($sum -gt 0) { $sum.ToString('0.##', $Culture) } else { '< ' + (0.01).ToString($Culture) }  # Spuren in Zoll
    $tip = @((T 'Precipitation {0} {1} in 2 hours' 'Niederschlag {0} {1} in 2 Std.') -f $sum, $uPr)
    if ($top.P -gt ($slots | Measure-Object P -Minimum).Minimum) { $tip += (T 'Heaviest at {0}' 'Am stärksten um {0}') -f (Fmt-Clock $top.T) }
    if (-not $wet[0] -and $end) { $tip += (T 'Ends around {0}' 'Ende gegen {0}') -f (Fmt-Clock $end.T) }
    @($text, ($bars -join ','), ($tip -join "`n"))
}
# Tage 6-15 für die aufklappbare Liste unter dem Wetter (Data\days.txt), aus der fertigen weather.com-Struktur
function Write-Days($d) {
    $lines = @(); $temps = @()
    for ($i = 5; $i -lt [math]::Min(@($d.dayOfWeek).Count, 15); $i++) {
        $ic = $d.daypart[0].iconCode[2 * $i]; if ($null -eq $ic) { $ic = $d.daypart[0].iconCode[2 * $i + 1] }
        $hi = $d.calendarDayTemperatureMax[$i]; $lo = $d.calendarDayTemperatureMin[$i]
        if ($null -eq $hi -or $null -eq $lo -or $null -eq $ic) { break }
        $date = [datetime]::ParseExact(([string]$d.validTimeLocal[$i]).Substring(0, 10), 'yyyy-MM-dd', $Inv)
        $lbl = $Culture.DateTimeFormat.GetAbbreviatedDayName($date.DayOfWeek).TrimEnd('.') + ' ' + $date.Day + $(if ($De) { '.' } else { '' })
        $lines += "d=$lbl|$ic|$lo|$hi"; $temps += $lo, $hi
    }
    $cnt = $lines.Count
    while ($lines.Count -lt 10) { $lines += 'd=|44|0|0' }
    $min = 0; $max = 1
    if ($cnt) { $min = ($temps | Measure-Object -Minimum).Minimum; $max = [math]::Max($min + 1, ($temps | Measure-Object -Maximum).Maximum) }
    $head = "count=$cnt`nrange=$min|$max`nmore=" + (T "+ $cnt days" "+ $cnt Tage") + "`nless=" + (T '− less' '− weniger') + "`n"
    Write-Atomic ($head + ($lines -join "`n") + "`nend=1`n") (Join-Path $DataDir 'days.txt')
}

# Ausführliche Tooltips (Data\tips.txt): aktuelles Wetter und je Tag; Datensätze durch eine Zeile "@@" getrennt,
# damit die Texte echte Zeilenumbrüche behalten (WebParser liest mehrzeilig)
function Write-Tips($c, $d) {
    $uSp = $(if ($Units -eq 'm') { 'km/h' } else { 'mph' }); $uPr = $(if ($Units -eq 'e') { 'in' } else { 'mm' }); $uSn = $(if ($Units -eq 'e') { 'in' } else { 'cm' })
    $uPa = $(if ($Units -eq 'e') { 'inHg' } else { 'hPa' }); $uDi = $(if ($Units -eq 'm') { 'km' } else { 'mi' })
    function N($v) { if ($null -eq $v -or "$v" -eq '') { $null } else { ([double]$v).ToString('0.##', $Culture) } }
    function Hm($iso) { if ("$iso".Length -ge 16) { "$iso".Substring(11, 5) } else { $null } }
    function Join-Lines($a) { (@($a | Where-Object { $_ }) -join "`n") }
    $L = @()
    $L += $c.wxPhraseLong
    $L += (T 'Temperature {0}° · feels like {1}°' 'Temperatur {0}° · gefühlt {1}°') -f (N $c.temperature), (N $c.temperatureFeelsLike)
    # Tageswerte wie in der Tageskachel; temperatureMax24Hour sind die letzten 24 Stunden
    $dMin = $d.calendarDayTemperatureMin[0]; $dMax = $d.calendarDayTemperatureMax[0]
    if ($null -ne $dMin -and $null -ne $dMax) { $L += (T 'Today {0}° to {1}°' 'Heute {0}° bis {1}°') -f (N $dMin), (N $dMax) }
    if ($null -ne $c.windSpeed) {
        $w = (T 'Wind {0} {1} {2}' 'Wind {0} {1} {2}') -f $c.windDirectionCardinal, (N $c.windSpeed), $uSp
        $L += $w
        if ($c.windGust) { $L += (T 'Gusts {0} {1}' 'Böen {0} {1}') -f (N $c.windGust), $uSp }
    }
    $hum = @(); if ($null -ne $c.relativeHumidity) { $hum += (T 'Humidity {0} %' 'Luftfeuchte {0} %') -f $c.relativeHumidity }; if ($null -ne $c.temperatureDewPoint) { $hum += (T 'dew point {0}°' 'Taupunkt {0}°') -f (N $c.temperatureDewPoint) }; $L += ($hum -join ' · ')
    $pa = $c.pressureMeanSeaLevel
    # weather.com liefert den Meeresspiegel-Druck auch bei US-Einheiten in hPa
    if ($null -ne $pa -and $Units -eq 'e' -and $pa -gt 100) { $pa = [math]::Round($pa / 33.8639, 2) }
    if ($null -ne $pa) { $L += (T 'Pressure {0} {1} ({2})' 'Luftdruck {0} {1} ({2})') -f (N $pa), $uPa, "$($c.pressureTendencyTrend)".ToLower($Culture) }
    $cv = @(); if ($null -ne $c.cloudCover) { $cv += (T 'Cloud cover {0} %' 'Bewölkung {0} %') -f $c.cloudCover }; if ($null -ne $c.visibility) { $cv += (T 'visibility {0} {1}' 'Sicht {0} {1}') -f (N $c.visibility), $uDi }; $L += ($cv -join ' · ')
    if ($null -ne $c.uvIndex) { $L += (T 'UV index {0} ({1})' 'UV-Index {0} ({1})') -f $c.uvIndex, $c.uvDescription }
    $sr = Hm $d.sunriseTimeLocal[0]; $ss = Hm $d.sunsetTimeLocal[0]
    if ($sr -and $ss) { $L += (T 'Sun {0} – {1}' 'Sonne {0} – {1}') -f $sr, $ss }
    # Quelle steht schon in der Infozeile
    $L += (T 'Updated {0}' 'Stand {0}') -f (Get-Date).ToString($Culture.DateTimeFormat.ShortTimePattern, $Culture)
    $recs = @('now=' + (Join-Lines $L))
    $pt = $d.daypart[0]
    for ($i = 0; $i -lt 15; $i++) {
        if ($i -ge @($d.validTimeLocal).Count -or $null -eq $d.calendarDayTemperatureMax[$i]) { $recs += "d$($i + 1)="; continue }
        $date = [datetime]::ParseExact(([string]$d.validTimeLocal[$i]).Substring(0, 10), 'yyyy-MM-dd', $Inv)
        $Day = @($date.ToString($(if ($De) { 'dddd, d. MMMM' } else { 'dddd, MMMM d' }), $Culture))
        $pd = $pt.wxPhraseLong[2 * $i]; $pn = $pt.wxPhraseLong[2 * $i + 1]
        if ($pd -and $pn -and $pd -ne $pn) { $Day += $pd; $Day += '{0}: {1}' -f (T 'Night' 'Nachts'), $pn } elseif ($pd -or $pn) { $Day += $(if ($pd) { $pd } else { $pn }) }
        $Day += (T 'High {0}° · low {1}°' 'Höchst {0}° · Tiefst {1}°') -f (N $d.calendarDayTemperatureMax[$i]), (N $d.calendarDayTemperatureMin[$i])
        $pop = Get-Max @($pt.precipChance[2 * $i], $pt.precipChance[2 * $i + 1])
        $pr = @(); if ($null -ne $d.qpf[$i]) { $pr += (T 'Precipitation {0} {1}' 'Niederschlag {0} {1}') -f (N $d.qpf[$i]), $uPr }; if ($null -ne $pop) { if ($pr) { $pr[0] += ' ({0} %)' -f $pop } else { $pr += (T 'Precipitation chance {0} %' 'Niederschlag {0} %') -f $pop } }
        $Day += ($pr -join ' · ')
        # Schnee eigene Zeile: sonst bricht der Infokasten mitten in der Angabe um
        if ($d.qpfSnow[$i] -gt 0) { $Day += (T 'Snow {0} {1}' 'Schnee {0} {1}') -f (N $d.qpfSnow[$i]), $uSn }
        $ws = Get-Max @($pt.windSpeed[2 * $i], $pt.windSpeed[2 * $i + 1]); $wd = $pt.windDirectionCardinal[2 * $i]
        if ($null -ne $ws) { $Day += $(if ($wd) { (T 'Wind up to {0} {1} from {2}' 'Wind bis {0} {1} aus {2}') -f (N $ws), $uSp, $wd } else { (T 'Wind up to {0} {1}' 'Wind bis {0} {1}') -f (N $ws), $uSp }) }
        $uv = Get-Max @($pt.uvIndex[2 * $i], $pt.uvIndex[2 * $i + 1]); if ($null -ne $uv) { $Day += (T 'UV max {0}' 'UV max {0}') -f $uv }
        $sr = Hm $d.sunriseTimeLocal[$i]; $ss = Hm $d.sunsetTimeLocal[$i]; if ($sr -and $ss) { $Day += (T 'Sun {0} – {1}' 'Sonne {0} – {1}') -f $sr, $ss }
        $recs += "d$($i + 1)=" + (Join-Lines $Day)
    }
    Write-Atomic (($recs -join "`n@@`n") + "`n@@`nend=1`n") (Join-Path $DataDir 'tips.txt')
}

# 24 Stunden für die Stundenansicht unter dem Wetter (Data\hours.txt): Uhrzeit|Temperatur|Niederschlag|Wahrscheinlichkeit|Icon
function Write-Hours($hours) {
    $hs = @($hours | Where-Object { $null -ne $_.Temp } | Select-Object -First 24)
    $lines = foreach ($x in $hs) { 'h={0}|{1}|{2}|{3}|{4}' -f $x.Time.ToString('HH', $Inv), (U-Temp $x.Temp), [math]::Round([double]$x.Rain, 1).ToString($Inv), [int]$x.Pop, [int]$x.Icon }
    # Auffüllen mit der letzten Stunde (ohne Beschriftung), damit die Kurve keinen Sprung macht
    $lines = @($lines); $pad = $(if ($lines.Count) { $lines[-1] -replace '^h=[^|]*', 'h=' } else { 'h=|0|0|0|44' }); while ($lines.Count -lt 24) { $lines += $pad }
    $t = @($hs | ForEach-Object { U-Temp $_.Temp }); $min = 0; $max = 1; $rmax = 1
    if ($hs.Count) { $min = ($t | Measure-Object -Minimum).Minimum; $max = [math]::Max($min + 1, ($t | Measure-Object -Maximum).Maximum); $rmax = [math]::Max(1, ($hs | ForEach-Object { [double]$_.Rain } | Measure-Object -Maximum).Maximum).ToString($Inv) }
    $head = "count=$($hs.Count)`nrange=$min|$max|$rmax`nbtn=" + (T "$($hs.Count) h" "$($hs.Count) Std.") + "`n"
    Write-Atomic ($head + ($lines -join "`n") + "`nend=1`n") (Join-Path $DataDir 'hours.txt')
    Write-HourTips $hs
}

# Infos je Stunde zum Überfahren der 24-Stunden-Ansicht (Data\hourtips.txt), Datensätze durch "@@" getrennt wie tips.txt
function Write-HourTips($hs) {
    $uSp = $(if ($Units -eq 'm') { 'km/h' } else { 'mph' }); $uPr = $(if ($Units -eq 'e') { 'in' } else { 'mm' })
    function N($v) { if ($null -eq $v -or "$v" -eq '') { $null } else { ([double]$v).ToString('0.##', $Culture) } }
    $recs = @(for ($k = 0; $k -lt 24; $k++) {
        $x = $hs[$k]; if ($null -eq $x) { "h$k="; continue }
        $L = @($x.Time.ToString($(if ($De) { 'dddd, HH:mm' } else { 'dddd, HH:mm' }), $Culture) + $(if ($De) { ' Uhr' } else { '' }))
        $L += $(if ($x.Phrase) { $x.Phrase } else { $Phrase[[int]$x.Icon] })
        $tl = (T 'Temperature {0}°' 'Temperatur {0}°') -f (U-Temp $x.Temp); if ($null -ne $x.Feels) { $tl += (T ' · feels like {0}°' ' · gefühlt {0}°') -f (U-Temp $x.Feels) }; $L += $tl
        # kurz, sonst wird der Infokasten so breit wie die ganze Liste
        $pr = $(if ($null -ne $x.Rain) { (T 'Precipitation {0} {1}' 'Niederschlag {0} {1}') -f (N (U-Precip $x.Rain)), $uPr } else { T 'Precipitation' 'Niederschlag' }); if ($null -ne $x.Pop) { $pr += ' ({0} %)' -f [int]$x.Pop }; $L += $pr
        $w = '–'
        if ($null -ne $x.Wind) {
            $w = (T 'Wind {0} {1}' 'Wind {0} {1}') -f (U-Speed $x.Wind), $uSp; if ($null -ne $x.WindDir) { $w += (T ' from {0}' ' aus {0}') -f (Get-Cardinal $x.WindDir) }
        }; $L += $w
        # Böen als eigene Zeile: sonst bricht der Infokasten in schmalen Skins mitten in "74 km/h" um
        if ($null -ne $x.Wind -and $x.Gust -gt $x.Wind) { $L += (T 'Gusts {0} {1}' 'Böen {0} {1}') -f (U-Speed $x.Gust), $uSp }
        $ex = @(); if ($null -ne $x.Humidity) { $ex += (T 'Humidity {0} %' 'Luftfeuchte {0} %') -f [math]::Round($x.Humidity) }; if ($null -ne $x.Cloud) { $ex += (T 'cloud cover {0} %' 'Bewölkung {0} %') -f [math]::Round($x.Cloud) }; if ($x.Uv -ge 1) { $ex += (T 'UV {0}' 'UV {0}') -f [math]::Round($x.Uv) }; $L += ($ex -join ' · ')
        # eine Zeile je Angabe, Zeile 1 = Überschrift (WeatherHover.inc zeigt bis zu 12, leere Zeilen werden ausgeblendet)
        "h$k=" + (@($L | ForEach-Object { if ("$_".Trim()) { $_ } else { '–' } }) -join "`n")
    })
    Write-Atomic (($recs -join "`n@@`n") + "`n@@`nend=1`n") (Join-Path $DataDir 'hourtips.txt')
}

# UV-Höchstwert heute und Pollen (Europa, CAMS über Open-Meteo); leer, wenn nichts zu melden ist
function Get-AirExtra {
    try {
        $a = Get-Json "https://air-quality-api.open-meteo.com/v1/air-quality?latitude=$Lat&longitude=$Lon&current=alder_pollen,birch_pollen,grass_pollen,mugwort_pollen,olive_pollen,ragweed_pollen&hourly=uv_index&forecast_days=1&timezone=auto"
    } catch { return '' }
    $parts = @()
    $uv = (@($a.hourly.uv_index) | Where-Object { $null -ne $_ } | Measure-Object -Maximum).Maximum
    # nur melden, was zählt: UV ab 3 (mäßig), Pollen ab mäßig
    if ($null -ne $uv -and [math]::Round($uv) -ge 3) {
        $uv = [math]::Round($uv)
        $lvl = if ($uv -le 2) { T 'low' 'niedrig' } elseif ($uv -le 5) { T 'moderate' 'mäßig' } elseif ($uv -le 7) { T 'high' 'hoch' } elseif ($uv -le 10) { T 'very high' 'sehr hoch' } else { T 'extreme' 'extrem' }
        $parts += (T 'UV max {0} ({1})' 'UV max {0} ({1})') -f $uv, $lvl
    }
    # shortcut: grobe Schwellen in Körnern/m³ (Bäume 30/100, Kräuter und Gräser 20/50), bei Bedarf je Art verfeinern
    $types = [ordered]@{ alder_pollen = @((T 'alder' 'Erle'), 30, 100); birch_pollen = @((T 'birch' 'Birke'), 30, 100); olive_pollen = @((T 'olive' 'Olive'), 30, 100)
                         grass_pollen = @((T 'grass' 'Gräser'), 20, 50); mugwort_pollen = @((T 'mugwort' 'Beifuß'), 20, 50); ragweed_pollen = @((T 'ragweed' 'Ambrosia'), 10, 30) }
    $hits = @()
    foreach ($k in $types.Keys) {
        $v = $a.current.$k; if ($null -eq $v) { continue }
        $d = $types[$k]
        if ($v -ge $d[2]) { $hits += "$($d[0]) " + (T 'high' 'hoch') } elseif ($v -ge $d[1]) { $hits += "$($d[0]) " + (T 'moderate' 'mäßig') }
    }
    if ($hits.Count) { $parts += 'Pollen: ' + ($hits -join ', ') }
    $parts -join '  ·  '
}

function Write-Info([string]$cc) {
    $nc = if ($script:Nowcast) { $script:Nowcast } else { Get-Nowcast }  # zuerst: liefert auch den Zeitversatz des Orts
    $warn = @(@($script:AlertList) | Where-Object { $_ } | Sort-Object { -[int]$_[1] })
    $lvl = 0; $wtext = ''; $wurl = ''
    if ($warn.Count) {
        $top = $warn[0]; $lvl = [math]::Max(1, [math]::Min(4, [int]$top[1]))
        $color = @('', (T 'Yellow' 'Gelb'), 'Orange', (T 'Red' 'Rot'), (T 'Purple' 'Violett'))[$lvl]
        $wtext = "$color · $($top[0])"
        if ($top[3]) { $wtext += ' ' + (T 'until ' 'bis ') + (Fmt-Clock $top[3]) }
        if ($warn.Count -gt 1) { $wtext += " (+$($warn.Count - 1))" }
        $wurl = @{ AT = 'https://warnungen.geosphere.at/'; DE = 'https://www.dwd.de/DE/wetter/warnungen_gemeinden/warnWetter_node.html'; US = "https://forecast.weather.gov/MapClick.php?lat=$Lat&lon=$Lon" }[$cc]
    }
    # kurz, damit die Zeile auch in schmalen Skins einzeilig bleibt; Tooltip sagt, was es ist
    $stand = (Get-Date).ToString($Culture.DateTimeFormat.ShortTimePattern, $Culture)
    if ($script:AlertFail) { $stand += ' · ⚠ ' + (T 'warnings unavailable' 'Warnungen fehlen') }
    if ($script:NowcastFail) { $stand += ' · ⚠ ' + (T 'no rain outlook' 'Regenvorschau fehlt') }
    Write-Atomic ("source=$(Get-SourceName)`nstand=$stand`nwarnlevel=$lvl`nwarntext=$($wtext -replace '\s+', ' ')`nwarnurl=$wurl`nrain=$($nc[0])`nbars=$($nc[1])`nextra=$(Get-AirExtra)`ntz=$([int]($script:PlaceOff - [DateTimeOffset]::Now.Offset).TotalMinutes)`nraintip=$($nc[2])`nend=1`n") (Join-Path $DataDir 'info.txt')
    Write-State $(if ($warn.Count) { $warn[0][3] })
}

# mehrere Wetter-Skins rufen zur selben Sekunde ab: nacheinander schreiben (Windows gibt die Sperre beim Beenden frei)
$mx = New-Object Threading.Mutex $false, 'Local\SonderWeather'
try { [void]$mx.WaitOne(40000) } catch {}
try {
    if (-not $CoordsOk) { throw ((T 'Invalid coordinates: {0}' 'Ungültige Koordinaten: {0}') -f $RawCoords) }
    if ($Provider -eq 'weathercom') {
        if ($ApiKey -notmatch '^[0-9a-f]{32}$') { throw (T 'Weather.com needs your own API key (Weather settings).' 'Weather.com braucht einen eigenen API-Schlüssel (Wetter-Einstellungen).') }
        $u = $(if ($Units -eq 'h') { 'h' } else { $Units })
        $agg = "https://api.weather.com/v3/aggcommon/v3-wx-observations-current;v3-wx-forecast-hourly-12hour;v3-wx-forecast-daily-15day;v3alertsHeadlines;v3-location-point?format=json&geocode=$Lat,$Lon&units=$u&language=$($Culture.Name)&apiKey=$ApiKey"
        $raw = (Invoke-WebRequest -Uri $agg -UserAgent $UA -UseBasicParsing -TimeoutSec 25).Content
        if ($raw -notmatch 'v3-wx-observations-current') { throw "weather.com: $raw" }
        $tzAbbr = ''
        try { $tzAbbr = (Get-Json "https://api.weather.com/v3/dateTime?geocode=$Lat,$Lon&format=json&apiKey=$ApiKey").timeZoneAbbreviation } catch {}
        $j = $raw.TrimEnd(); Write-Atomic ($j.Substring(0, $j.Length - 1) + ",`"timeZoneAbbreviation`":`"$tzAbbr`"}")
        $wc = $raw | ConvertFrom-Json
        try { $PlaceOff = [DateTimeOffset]::Parse($wc.'v3-wx-observations-current'.validTimeLocal, $Inv).Offset } catch {}
        $place = Get-Place; [void](Get-Alerts $place.countryCode); Write-Info $place.countryCode
        Write-Days $wc.'v3-wx-forecast-daily-15day'
        Write-Tips $wc.'v3-wx-observations-current' $wc.'v3-wx-forecast-daily-15day'
        $hc = $wc.'v3-wx-forecast-hourly-12hour'
        # weather.com liefert Nutzereinheiten: für Write-Hours zurück in °C, km/h und mm
        function C($v) { if ($null -eq $v) { $null } elseif ($Units -eq 'e') { ($v - 32) * 5 / 9 } else { $v } }
        function K($v) { if ($null -eq $v) { $null } elseif ($Units -eq 'm') { $v } else { $v * 1.609344 } }
        function M($v) { if ($null -eq $v) { $null } elseif ($Units -eq 'e') { $v * 25.4 } else { $v } }
        Write-Hours @(for ($j = 0; $j -lt @($hc.temperature).Count; $j++) { [pscustomobject]@{ Time = [datetime]::ParseExact($hc.validTimeLocal[$j].Substring(0, 19), "yyyy-MM-dd'T'HH:mm:ss", $Inv)
            Temp = (C $hc.temperature[$j]); Rain = (M $hc.qpf[$j]); Pop = $hc.precipChance[$j]; Icon = $hc.iconCode[$j]; Phrase = $hc.wxPhraseLong[$j]
            Feels = (C $hc.temperatureFeelsLike[$j]); Wind = (K $hc.windSpeed[$j]); WindDir = $hc.windDirection[$j]; Gust = (K $hc.windGust[$j]); Humidity = $hc.relativeHumidity[$j]; Uv = $hc.uvIndex[$j]; Cloud = $hc.cloudCover[$j] } })
    } else {
        if ($Provider -eq 'metno') { $Nowcast = Get-Nowcast }
        $w = if ($Provider -eq 'metno') { Get-MetNo } else { Get-OpenMeteo }
        if ($Provider -ne 'metno') { $PlaceOff = [TimeSpan]::Parse($w.Offset.TrimStart('+'), $Inv) }
        $place = Get-Place
        $obj = [ordered]@{
            id = "$Lat,$Lon"; source = $Provider; model = $Model
            'v3-wx-observations-current' = (New-Current $w.Current)
            'v3-wx-forecast-hourly-12hour' = (New-Hourly $w.Hours)
            'v3-wx-forecast-daily-15day' = (New-Daily $w.Days $w.Offset)
            v3alertsHeadlines = (Get-Alerts $place.countryCode)
            'v3-location-point' = (New-Location $place $w.TzAbbr)
        }
        # PowerShell 5.1 maskiert ' & < >, die Skins zeigen das wörtlich an
        Write-Atomic (($obj | ConvertTo-Json -Depth 8 -Compress) -replace '\\u0027', "'" -replace '\\u0026', '&' -replace '\\u003c', '<' -replace '\\u003e', '>')
        Write-Info $place.countryCode
        Write-Days $obj['v3-wx-forecast-daily-15day']
        Write-Tips $obj['v3-wx-observations-current'] $obj['v3-wx-forecast-daily-15day']
        Write-Hours $w.Hours
    }
    Remove-Item (Join-Path $DataDir 'last-error.txt') -ErrorAction SilentlyContinue
    exit 0
} catch {
    # alte Daten bleiben stehen, der Fehler landet daneben
    [IO.File]::WriteAllText((Join-Path $DataDir 'last-error.txt'), "$(Get-Date -Format s) [$Provider/$Model] $($_.Exception.Message)", (New-Object Text.UTF8Encoding $false))
    # in der Quellzeile sichtbar machen (Infozeile liest stand=)
    $ip = Join-Path $DataDir 'info.txt'
    $m = ($_.Exception.Message -replace '\s+', ' '); if ($m.Length -gt 60) { $m = $m.Substring(0, 60) + '…' }; $err = $m
    try {
        # erster Start ohne Netz: es gibt noch keine Datei
        $t = if (Test-Path $ip) { [IO.File]::ReadAllText($ip) } else { "source=$(Get-SourceName)`nstand=`nwarnlevel=0`nwarntext=`nwarnurl=`nrain=`nbars=0,0,0,0,0,0,0,0`nextra=`ntz=0`nend=1`n" }
        $st = Read-State; $noWarn = $false; $noRain = $false
        if ($st) {
            $now = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); $at = [DateTimeOffset]::FromUnixTimeSeconds($st.time).LocalDateTime
            $noWarn = $now -gt $st.warnEnd; $noRain = $now - $st.time -gt 7200
            $m = $(if ($at.Date -ne (Get-Date).Date) { $at.ToString('ddd ', $Culture) }) + $at.ToString($Culture.DateTimeFormat.ShortTimePattern, $Culture) + " · $m"
            # Ort oder Einheit gewechselt: die Werte im Skin gehören noch zum alten Stand
            if ($st.lat -ne $Lat -or $st.lon -ne $Lon) { $m = ((T 'still data from {0}' 'noch Daten von {0}') -f $st.place) + " · $err"; $noWarn = $noRain = $true }
            elseif ($st.units -ne $Units) { $m = (T 'still in the old units' 'noch in der alten Einheit') + " · $m" }
        }
        # Auswertung statt Text als Ersatz: ein $ in der Meldung hätte sonst eine Bedeutung
        $set = { param($k, $v) $script:t = [regex]::Replace($script:t, "(?m)^$k=.*$", [Text.RegularExpressions.MatchEvaluator] { "$k=$v" }.GetNewClosure()) }
        & $set 'stand' "⚠ $m"
        if ($noWarn) { & $set 'warnlevel' '0'; & $set 'warntext' '' }
        if ($noRain) { & $set 'rain' ''; & $set 'bars' '0,0,0,0,0,0,0,0' }
        Write-Atomic $t $ip
    } catch {}
    Write-Output "SonderWeather: $($_.Exception.Message)"
    exit 1
}
