# Sonder: Sensoren von LibreHardwareMonitor (Webserver, data.json) erkennen und als Variablen nach LHM-Sensors.inc schreiben.
# Die System-Skins lesen die Werte dann per WebParser über die SensorId (Rohwert "RawValue", feste Einheiten).
# Ausgabe: "ok" (Datei neu geschrieben), "same" (nichts geändert), dahinter "none", wenn die CPU-Temperatur fehlt; "offline" (Webserver nicht erreichbar) oder "error".
# -DisksOnly 1: nur die Laufwerke neu zuordnen, alles andere in der Datei bleibt.
param([int]$Port = 8085, [string]$Out = (Join-Path $PSScriptRoot '..\LHM-Sensors.inc'), [string]$Json = '', [int]$Threads = [Environment]::ProcessorCount, [int]$DisksOnly = 0, [string]$Stamp = '')
$ErrorActionPreference = 'Stop'
trap { 'error'; exit 1 }  # etwa Datei gesperrt oder schreibgeschützt: die Einstellungen zeigen es an
try {
    if ($Json) { $j = Get-Content -Raw -Encoding UTF8 $Json | ConvertFrom-Json }
    else { $j = Invoke-RestMethod -Uri "http://127.0.0.1:$Port/data.json" -TimeoutSec 5 -UseBasicParsing }
} catch { 'offline'; exit 1 }

# Baum flach machen: jede Hardware (auch Unter-Hardware wie der Super-I/O-Chip) mit ihren Sensoren
$hw = New-Object System.Collections.ArrayList
function Add-Node($n, $h) {
    if ($n.HardwareId) { $h = [pscustomobject]@{ Id = [string]$n.HardwareId; Name = [string]$n.Text; Sensors = (New-Object System.Collections.ArrayList) }; [void]$hw.Add($h) }
    elseif ($n.SensorId -and $h) { [void]$h.Sensors.Add($n) }
    foreach ($c in @($n.Children)) { if ($c) { Add-Node $c $h } }
}
Add-Node $j $null

# erster Sensor des Typs, dessen Name auf eines der Muster passt (Muster der Reihe nach)
function Find-Sensor($h, [string[]]$types, [string[]]$patterns) {
    if (-not $h) { return $null }
    foreach ($p in $patterns) {
        foreach ($s in $h.Sensors) { if ($types -contains $s.Type -and $s.Text -match $p) { return $s } }
    }
    $null
}
# SensorId so, wie sie im JSON steht, als Regex-Teil (WebParser sucht danach)
function Get-Rx($s) { if ($s) { [regex]::Escape(([string]$s.SensorId).Replace('\', '\\')) } else { 'none' } }
function Get-Raw($s) { if ($s -and "$($s.RawValue)" -match '^-?[\d.]+$') { [double]$s.RawValue } else { $null } }

$v = [ordered]@{}
$v['lhmFound'] = 0
# Aufbau dieser Datei; nach einem Update mit neuem Aufbau erkennt der Skin die Sensoren von selbst neu
$v['lhmFormat'] = 2
$v['lhmPort'] = $Port

$cpu = $hw | Where-Object { $_.Id -match '^/(intel|amd|generic)cpu/' } | Select-Object -First 1
$pkg = Find-Sensor $cpu @('Temperature') @('^CPU Package$', '^Core \(Tctl/Tdie\)$', '^Core \(Tdie\)$', '^Core \(Tctl\)$', '^Core Max$', '^CPU Core$', '.')
$v['LHM-CPU0-PackageTemp'] = Get-Rx $pkg
# ohne CPU-Temperatur (LibreHardwareMonitor ohne Adminrechte) beim nächsten Laden erneut suchen
$v['lhmFound'] = [int][bool]$pkg
$cpuVolt = Find-Sensor $cpu @('Voltage') @('^CPU Core$', '^Core \(SVI\d TFN\)$', '^Core VIDs$')
# Kerne der Reihe nach; Intel-Hybrid heißt "P-Core #1" … "E-Core #1"
$cores = @(if ($cpu) { $cpu.Sensors | Where-Object { $_.Type -eq 'Temperature' -and $_.Text -match '^(CPU |[PE]-)?Core #\d+$' } })
# Intel-Hybrid mit Hyper-Threading: P-Kerne haben zwei Threads, E-Kerne einen. Dann die Sensoren je Thread aufführen,
# sonst je Kern (der Skin teilt die Threads gleichmäßig auf)
$physical = $cores.Count
$pc = @($cores | Where-Object { $_.Text -match '^P-' }); $ec = @($cores | Where-Object { $_.Text -match '^E-' })
$perThread = $pc.Count -and $ec.Count -and $Threads -eq 2 * $pc.Count + $ec.Count
if ($perThread) { $cores = @(@($pc | ForEach-Object { $_; $_ }) + $ec) }
$v['lhmPerThread'] = [int]$perThread
$v['LHM-CPU0-Cores'] = $physical
for ($i = 0; $i -lt 32; $i++) {
    $t = $(if ($i -lt $cores.Count) { $cores[$i] } else { $null })
    $n = $(if ($t) { [regex]::Escape($t.Text) } else { "(CPU )?Core #$($i + 1)" })
    $vid = Find-Sensor $cpu @('Voltage') @("^$n VID$", "^$n$")
    # AMD Zen meldet keine Temperatur je Kern: dann die Gesamttemperatur zeigen
    $v["LHM-CPU0-Core$($i)Temp"] = Get-Rx $(if ($t) { $t } else { $pkg })
    $v["LHM-CPU0-Core$($i)Vid"] = Get-Rx $(if ($vid) { $vid } else { $cpuVolt })
}
$v['LHM-CPU0-RingClock'] = Get-Rx (Find-Sensor $cpu @('Clock') @('^(CPU |P-)?Core #1$', '^Cores \(Average\)$', '^(?!Bus).+'))
# TjMax: Intel = Kerntemperatur + Abstand zu TjMax, AMD Zen 95 °C, sonst 100 °C
$dist = Get-Raw (Find-Sensor $cpu @('Temperature') @('^(CPU |P-)?Core #1 Distance to TjMax$'))
$core1 = Get-Raw (Find-Sensor $cpu @('Temperature') @('^(CPU |P-)?Core #1$'))
$v['LHM-CPU0-TjMax'] = $(if ($null -ne $dist -and $null -ne $core1) { [math]::Round($core1 + $dist) } elseif ($cpu -and $cpu.Id -match 'amd') { 95 } else { 100 })
$v['lhmCpuName'] = $(if ($cpu) { $cpu.Name -replace '[\r\n#\[\]"]', ' ' } else { '' })

$fans = @($hw | Where-Object { $_.Id -match '^/(lpc|motherboard|ec)' } | ForEach-Object { $_.Sensors } | Where-Object { $_.Type -eq 'Fan' })
$fan = ($fans | Where-Object { $_.Text -match 'CPU' } | Select-Object -First 1)
if (-not $fan) { $fan = ($fans | Where-Object { (Get-Raw $_) -gt 0 } | Select-Object -First 1) }
if (-not $fan) { $fan = $fans | Select-Object -First 1 }
$v['LHM-MOBO-CPUFan'] = Get-Rx $fan

$gpus = @($hw | Where-Object { $_.Id -match '^/gpu-' })
for ($g = 0; $g -lt 4; $g++) {
    $h = $(if ($g -lt $gpus.Count) { $gpus[$g] } else { $null })
    $p = "LHM-GPU$g-"
    $v[$p + 'Name'] = $(if ($h) { $h.Name -replace '[\r\n#\[\]"]', ' ' } else { '' })
    $v[$p + 'Clock'] = Get-Rx (Find-Sensor $h @('Clock') @('^GPU Core$', '^GPU Graphics$', '^GPU'))
    $v[$p + 'Temp'] = Get-Rx (Find-Sensor $h @('Temperature') @('^GPU Core$', '^GPU'))
    $v[$p + 'CoreLoad'] = Get-Rx (Find-Sensor $h @('Load') @('^GPU Core$', '^D3D 3D$', '^GPU'))
    $v[$p + 'MemoryClock'] = Get-Rx (Find-Sensor $h @('Clock') @('^GPU Memory$'))
    $mem = Find-Sensor $h @('SmallData', 'Data') @('^GPU Memory Used$', '^D3D Dedicated Memory Used$')
    $v[$p + 'MemoryAlloc'] = Get-Rx $mem
    # Sonder rechnet in MB: SmallData ist schon MB, Data ist GB
    $v[$p + 'MemoryAllocMB'] = $(if ($mem -and $mem.Type -eq 'Data') { 1024 } else { 1 })
    $v[$p + 'MemoryUsage'] = Get-Rx (Find-Sensor $h @('Load') @('^GPU Memory$', '^D3D Dedicated Memory$'))
    $v[$p + 'FanSpeed'] = Get-Rx (Find-Sensor $h @('Fan') @('.'))
    $v[$p + 'FanUsage'] = Get-Rx (Find-Sensor $h @('Control') @('.'))
    $v[$p + 'VideoClock'] = Get-Rx (Find-Sensor $h @('Clock') @('^GPU Video$', '^GPU Shader$'))
    $v[$p + 'MemController'] = Get-Rx (Find-Sensor $h @('Load') @('^GPU Memory Controller$', '^GPU Bus$'))
    $v[$p + 'CoreVoltage'] = Get-Rx (Find-Sensor $h @('Voltage') @('^GPU Core( Voltage)?$', '^GPU'))
}

# Laufwerke: Buchstabe -> Datenträgernummer -> Speicher-Hardware /<typ>/<nummer>
$byNum = @{}
foreach ($h in $hw) { if ($h.Id -match '^/(ata|scsi|nvme|usb|sd|mmc|raid|sas|ahci|virtual|disk|hdd|ssd)/(\d+)$') { $byNum[[int]$Matches[2]] = $h } }
$letters = @{}; $noLetters = $false
try { foreach ($pt in Get-Partition -ErrorAction Stop | Where-Object { $_.DriveLetter }) { $letters[[string]$pt.DriveLetter] = [int]$pt.DiskNumber } } catch { $noLetters = $true }
foreach ($c in [char[]]'ABCDEFGHIJKLMNOPQRSTUVWXYZ') {
    $h = $(if ($letters.ContainsKey([string]$c)) { $byNum[$letters[[string]$c]] } else { $null })
    $v["LHM-SMART-Disk$($c)Temp"] = Get-Rx (Find-Sensor $h @('Temperature') @('^Temperature$', '^Temperature #1$', '.'))
}

# System und System erweitert erkennen beim ersten Start gleichzeitig: nacheinander lesen und schreiben
$mx = New-Object Threading.Mutex $false, 'Local\SonderLhmSensors'
try { [void]$mx.WaitOne(15000) } catch { }
$old = $(if (Test-Path $Out) { [IO.File]::ReadAllText($Out) } else { '' })
# Von Hand eingetragene SensorId behalten, solange die Erkennung dort nichts findet und es den Sensor gibt (Laufwerke: nur ohne eigenen Treffer, wenn kein anderes den Sensor hat und er nicht von hier stammt, denn ihre Nummern wechseln)
$known = @{}; foreach ($h in $hw) { foreach ($s in $h.Sensors) { $known[[string]$s.SensorId] = 1; $known[(Get-Rx $s)] = 1 } }
# lhmAutoDisks: selbst erkannte Zuordnungen (C=<SensorId>;...), alles andere in der Datei ist von Hand. "?" oder fehlt (ältere Version): alle gelten als selbst erkannt
$autoOld = $(if ($old -match '(?m)^lhmAutoDisks=([^\r\n]*)') { $Matches[1] } else { '?' })
$v['lhmAutoDisks'] = $(if ($noLetters) { $autoOld } else { @(foreach ($c in [char[]]'ABCDEFGHIJKLMNOPQRSTUVWXYZ') { $a = $v["LHM-SMART-Disk$($c)Temp"]; if ($a -ne 'none') { "$c=$a" } }) -join ';' })
foreach ($k in @($v.Keys)) {
    if ($k -match '^LHM-SMART-Disk(\w)Temp$' -and -not $noLetters) {
        $c = $Matches[1]
        if (-not $letters.ContainsKey($c) -or $autoOld -eq '?' -or ($old -match "(?m)^$k=(\S+)\s*$" -and ($autoOld -split ';') -contains "$c=$($Matches[1])")) { continue }
    }
    if ($v[$k] -eq 'none' -and $old -match "(?m)^$([regex]::Escape($k))=(\S+)\s*$" -and $known.ContainsKey($Matches[1]) -and ($k -notlike 'LHM-SMART-*' -or $noLetters -or @($v.Values) -notcontains $Matches[1])) { $v[$k] = $Matches[1] }
}
if ($v['LHM-CPU0-PackageTemp'] -ne 'none') { $v['lhmFound'] = 1 }

if ($DisksOnly -and $old) {
    if ($old -notmatch '(?m)^lhmAutoDisks=') { $old = $old -replace '(?m)^\[Variables\](\r?\n)', '[Variables]$1lhmAutoDisks=$1' }
    $text = [regex]::Replace($old, '(?m)^(LHM-SMART-Disk\wTemp|lhmAutoDisks)=[^\r\n]*', [Text.RegularExpressions.MatchEvaluator] { param($m) "$($m.Groups[1].Value)=$($v[$m.Groups[1].Value])" })
} else {
    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine('; Von LhmSensors.ps1 erzeugt (LibreHardwareMonitor). Neu erkennen: Einstellungen -> System erweitert -> Sensoren erkennen.')
    [void]$sb.AppendLine('[Variables]')
    foreach ($k in $v.Keys) { [void]$sb.AppendLine("$k=$($v[$k])") }
    $text = $sb.ToString()
}
$none = $(if ($v['lhmFound']) { '' } else { ' none' })
# lhmStamp: Zeit der letzten Änderung. Hat der Skin (-Stamp) einen älteren Stand geladen, meldet auch eine unveränderte Datei "ok"
$rx = '(?m)^lhmStamp=(\d*)[^\n]*\n'
$oldStamp = $(if ($old -match $rx -and $Matches[1]) { $Matches[1] } else { '0' })
$plain = $text -replace $rx, ''
if (($old -replace $rx, '') -eq $plain) {
    if ($Stamp -and $Stamp -notmatch '^\d+$') { $Stamp = '0' }
    "$(if ($Stamp -and $Stamp -ne $oldStamp) { 'ok' } else { 'same' })$none"; exit 0
}
$text = $plain -replace '(?m)^\[Variables\](\r?\n)', "[Variables]`$1lhmStamp=$([DateTime]::UtcNow.Ticks)`$1"
[IO.File]::WriteAllText($Out, $text, [Text.Encoding]::Unicode)
"ok$none"
