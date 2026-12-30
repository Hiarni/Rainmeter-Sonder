<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <a href="README.md">Deutsch</a> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <b>English</b>

<img src="docs/icon.png" width="112" alt="Sonder">

# Sonder for Rainmeter

**Clean desktop skins for time, weather, calendar, system and world map, brought up to date.**

Choose your weather service · coloured weather warnings · "rain from 14:45" · 15 days and 24 hours · rain radar · no API key · no tracking

![Version](https://img.shields.io/github/v/release/Hiarni/Rainmeter-Sonder?label=Version&color=5b6cff)
![Windows](https://img.shields.io/badge/Windows-10%2F11-0078d4?logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyNCAyNCcgZmlsbD0nd2hpdGUnPjxwYXRoIGQ9J00zIDNoMThhMSAxIDAgMCAxIDEgMXYxMmExIDEgMCAwIDEtMSAxaC03djJoM3YySDd2LTJoM3YtMkgzYTEgMSAwIDAgMS0xLTFWNGExIDEgMCAwIDEgMS0xem0xIDJ2MTBoMTZWNXonLz48L3N2Zz4%3D&logoColor=white)
![Rainmeter](https://img.shields.io/badge/Rainmeter-5.0%2B-1a8fe3?logo=rainmeter&logoColor=white)
![License](https://img.shields.io/badge/License-CC_BY--NC--SA_3.0-f5a623)

[**Download**](../../releases/latest) · [**All versions**](../../releases) · [**Changelog**](CHANGELOG.en.md)

<sub>Windows 10 (1903 or later, 64-bit)/11 · <a href="https://www.rainmeter.net">Rainmeter</a> 5.0 or newer · German and English interface · continued from <a href="https://github.com/mpurses/Sonder">Sonder v22.1.0</a> by mpurses</sub>

</div>

<img src="docs/screenshots/desktop.png" width="100%" alt="Sonder desktop with clock, calendar and weather">

<table>
<tr>
<td width="50%"><img src="docs/screenshots/wetter.png" alt="Weather with warning band, rain preview and source"></td>
<td width="50%"><img src="docs/screenshots/wetter-liste.png" alt="24 hours and forecast up to 15 days opened"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/radar-vor-ort.png" alt="Rain radar around your location"></td>
<td width="50%"><img src="docs/screenshots/weltkarte-radar.png" alt="World map with rain radar and day/night shadow"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/wetter-einstellungen.png" alt="Weather settings with the service list (German UI)"></td>
<td width="50%"><img src="docs/screenshots/einstellungen-allgemein.png" alt="General settings (German UI)"></td>
</tr>
</table>

## Quick start

1. Install [Rainmeter](https://www.rainmeter.net) 5.0 or newer.
2. Double-click **`Sonder-v….rmskin`** from the [releases](../../releases/latest) and load the **Sonder Layout** (the title image is **Sonder - Wald**). Your settings are kept when updating.
3. Click the temperature: enter your place or let it be detected, and pick the weather service under **Data: …**. The one recommended for your country is right below it, marked ★.

## Features

| Area | What Sonder does |
|:--|:--|
| **Weather** | 17 services and national models to choose from, up to 15 days on demand, 24-hour curve, info box with every value on hover, times in the local time of the weather location |
| **Warnings** | official warnings in the colour of their level, "rain from 14:45" for the next 2 hours, UV and pollen |
| **Radar and world map** | rain radar of the last 2 hours around your place, world map with radar, day/night shadow, ISS, rocket launches and the time in your own places |
| **Clock and calendar** | 12/24 h, world time, calendar, habit calendar with streak counter and note |
| **System** | CPU, RAM, GPU, temperatures and fans via [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor), network, recycle bin, visualizer, shut down and restart with confirmation |
| **Customise** | size, colours, fonts, info box (text size, transparency, colour), fetch every 5–30 minutes, save your own themes, switch between a day and a night theme, German and English |

## What works and what doesn't

- No API key needed; only Weather.com needs your own.
- Official warnings exist for Austria, Germany and the USA, not elsewhere.
- MET Norway covers about 9 days, Weather.com gives 12 hours.
- Temperatures and fans need LibreHardwareMonitor: run it as administrator, turn on the web server under Options → Remote Web Server (port 8085), then click "Detect sensors" under Advanced system in Sonder.
- ISS pass times are gone because the service was shut down.
- Needs Rainmeter 5.0, that is 64-bit Windows 10 version 1903 or later, or Windows 11.

## Reliability

If a service fails, the last data stays and the reason is in `@Resources\Weather\Data\last-error.txt`. If the warning service cannot be reached, the source line shows "⚠ warnings unavailable", so an outage never looks like "no warning". **Always follow official sources for severe weather warnings.**

## Which servers Sonder talks to

Only coordinates or your search term are sent; there is no tracking.

| Purpose | Server |
|:--|:--|
| Weather | [Open-Meteo](https://open-meteo.com) with the models of GeoSphere, DWD, MeteoSwiss, Météo-France, ItaliaMeteo, KNMI, DMI, MET Nordic, Met Office, NOAA, Environment Canada, JMA, BOM and ECMWF; [MET Norway](https://api.met.no); Weather.com only with your own key |
| Moonrise and moonset | MET Norway, even when Open-Meteo is selected |
| Warnings | GeoSphere Austria, DWD via [Bright Sky](https://brightsky.dev), NWS (api.weather.gov) |
| UV, pollen, rain in the next 2 h | Open-Meteo (Air Quality: CAMS, Copernicus) |
| Radar | [RainViewer](https://www.rainviewer.com), map from tile.openstreetmap.org |
| Location | Nominatim (OpenStreetMap), [GeoJS](https://www.geojs.io) for automatic detection |
| World map | open-notify and corquaid.github.io (ISS), rocketlaunch.live, TimeZoneDB |
| Other | checkip.dyndns.org (public IP in the network skin), api.github.com (update notice), LibreHardwareMonitor on 127.0.0.1 |

## License

- Sonder is by [mpurses](https://github.com/mpurses/Sonder) with parts by xxenium, lilshizzy, Kaelri, raiguard and XukaKun. License: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/), see [LICENSE.md](LICENSE.md). You may share and change it with attribution and under the same license; commercial use only with the authors' permission.
- Provided without warranty.
- Bundled under their own terms: free fonts (SIL OFL, GUST, Apache 2.0, see [`FONTS.md`](Skins/Sonder/@Resources/Fonts/FONTS.md)), the Rainmeter plugins in `Plugins` and NirCmd (freeware by NirSoft) for the eyedropper.
- Data: Open-Meteo and MET Norway under CC BY 4.0, maps © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (ODbL). Weather.com is a trademark of The Weather Company; Sonder is not affiliated with any of the services.

## Building

Sonder is not compiled. To try it, copy `Skins\Sonder` into your Rainmeter skins folder. Rainmeter builds an install package under Manage → **Create .rmskin package** from the skin `Sonder`, the layouts in `Layouts` and the plugins in `Plugins` (64-bit).
