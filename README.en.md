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
<td width="50%"><img src="docs/screenshots/weltkarte-radar.png" alt="World map with rain radar, ISS, world time and day/night shadow"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/wetter-einstellungen.png" alt="Weather settings with the service list (German UI)"></td>
<td width="50%"><img src="docs/screenshots/einstellungen-allgemein.png" alt="General settings (German UI)"></td>
</tr>
</table>

## Quick start

1. Install [Rainmeter](https://www.rainmeter.net) 5.0 or newer.
2. Double-click **`Sonder-v….rmskin`** from the [releases](../../releases/latest) and load the **Sonder Layout** (the title image is **Sonder - Wald**). Your settings are kept when updating; to keep your desktop arrangement as well, untick “Apply included layout” in the installer window. If it was ticked, your old arrangement is in Rainmeter under Layouts as **@Backup**.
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

<details>
<summary><b>All features in detail</b></summary>

**Weather**

- Eight variants, from a small temperature that unfolds on hover to the five-day forecast with sun and moon path. A double-click switches to the next one.
- Pick the weather service from 17 services and national models, with a recommendation (★) for your country.
- "+ 10 days" opens the forecast up to 15 days, "24 h" shows the temperature curve and rain per hour.
- The info box follows the mouse and shows every value per day and per hour. Text size (80–150 %), transparency and colour are adjustable.
- If the weather location is in another time zone, sun, moon, rain and warnings are shown in its local time.
- The warning band has the colour of the warning level; a click opens the official page.
- The info line reports rain in the next 2 hours with the time it starts or ends, plus UV and pollen (pollen only in Europe). Hover over it to see the amount and when it is heaviest. Each part can be hidden.
- Fetch every 5, 10, 15 or 30 minutes.

**Radar and world map**

- Local radar shows the rain of the last 2 hours around your place. The mouse wheel changes the zoom, a double-click opens the live map.
- The world map shows the day/night shadow, city lights, rain radar, the ISS with the number of people in space, and the next five rocket launches with a countdown.
- World time for up to 15 places of your own right on the map.
- Time travel: change the time of day and the date of the map by dragging or with the mouse wheel.

**Clock, date and calendar**

- Clock horizontal or vertical, 12 or 24 hours, 23 fonts, free to rotate and skew.
- Seven date styles, including handwriting and a large day number.
- The month calendar has a notes list: click the month name to open it. If you like, a click on a day opens Google Calendar.
- Habit calendar for up to five habits with year and month view, a streak counter that carries on over New Year, and a reminder at a fixed time. Future days are dimmed, so ticks from last year do not look done.

**System and network**

- System shows CPU, RAM, page file, GPU and temperature; a click on the title opens Task Manager.
- Advanced system adds clock, voltage, fans, video memory and up to 10 drives with speed and usage. On recent Intel CPUs, performance and efficiency cores are matched correctly.
- Network shows Wi-Fi, local and public IP and the speed, either in bit/s like your internet provider or in byte/s.
- Switches for Wi-Fi, Bluetooth, volume and brightness. A middle click on Bluetooth changes the audio device.
- Lock and sleep with one click. Shut down and restart ask "OK?" first; only the second click carries it out.
- Recycle bin with the number of files: left click opens it, right click empties it.

**Visualizer**

- Five types that move to the music: Light, Wave, Centaur, Stargazer and Linear. Plus seven ready-made presets and your own.
- The sleep helper loads the visualizer only while something is playing.

**Customise**

- Themes save layout, wallpaper and look with one click. Three are included: Sonder Layout, Lunar and Wald.
- A theme changes only the look: language, units, places, habits and weather service stay as they are.
- The Theme Changer switches between a day and a night theme at sunrise and sunset. What you pick by hand in between stays until the next switch.
- Colours by slider, as RGB or HEX, or picked from the screen with the eyedropper. "All accent colours" changes them all at once.
- Settings completely in German and English, time and date in about 30 languages. Text size of the windows 70–100 %.
- Updates keep your settings: habits, CPU, graphics card, drives and visualizer included.
- The update notice in the settings reports new versions and can be turned off.

</details>

<details>
<summary><b>More views</b></summary>

<table>
<tr>
<td width="50%"><img src="docs/screenshots/system-erweitert.png" alt="Advanced system with CPU, RAM, GPU and drive, next to it the network skin"></td>
<td width="50%"><img src="docs/screenshots/system-schalter.png" alt="System, network, recycle bin and the switches for Wi-Fi, Bluetooth, sleep, lock, restart, shut down, volume and brightness"></td>
</tr>
</table>

<img src="docs/screenshots/regen-vorschau.png" width="100%" alt="Rain line below the weather: rain until 17:30 on the left, rain from 14:00 with the info box open on the right (German UI)">

<img src="docs/screenshots/wetter-varianten.png" width="100%" alt="The eight weather variants compared">

<img src="docs/screenshots/datum-stile.png" width="100%" alt="Three of the seven date styles: handwriting, large day number, global">

<img src="docs/screenshots/visualizer.png" width="100%" alt="Visualizer types Light, Wave and Stargazer">

<img src="docs/screenshots/gewohnheiten-monat.png" width="100%" alt="Habit calendar: month view with five habits">

<img src="docs/screenshots/gewohnheiten-jahr.png" width="100%" alt="Habit calendar: year view with streak counter">

<table>
<tr>
<td width="50%"><img src="docs/screenshots/designs.png" alt="Save and load themes, switch between day and night (German UI)"></td>
<td width="50%"><img src="docs/screenshots/weltkarte-einstellungen.png" alt="World map settings with world time places (German UI)"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/system-einstellungen.png" alt="Advanced system settings (German UI)"></td>
<td width="50%"><img src="docs/screenshots/extras-einstellungen.png" alt="Extras settings for switches and power options (German UI)"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/visualizer-einstellungen.png" alt="Visualizer settings (German UI)"></td>
<td width="50%"><img src="docs/screenshots/visualizer-vorlagen.png" alt="Visualizer presets (German UI)"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/gewohnheiten-einstellungen.png" alt="Habit calendar settings (German UI)"></td>
<td width="50%"><img src="docs/screenshots/farben-sprache.png" alt="Language selection and colour picker with eyedropper"></td>
</tr>
</table>

</details>

## What works and what doesn't

- No API key needed; only Weather.com needs your own.
- Official warnings exist for Austria, Germany and the USA, not elsewhere.
- MET Norway covers about 9 days, Weather.com gives 12 hours.
- Temperatures and fans need LibreHardwareMonitor: run it as administrator, turn on the web server under Options → Remote Web Server (port 8085), then click "Detect sensors" under Advanced system in Sonder. If a sensor is missing or LibreHardwareMonitor is not running, a dash is shown.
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
