<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <a href="README.md">Deutsch</a> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <b>English</b>

<img src="docs/icon.png" width="112" alt="Sonder">

# Sonder for Rainmeter

**Clean desktop skins for time, weather, calendar, system and world map, brought up to date.**

Choose your weather service · national services suggested per country · coloured weather warnings · "rain from 14:45" · up to 15-day forecast · 24-hour curve with info box · rain radar on the world map · no API key needed · no tracking

[Download](../../releases/latest) · [How it works](#how-it-works) · [Warning, rain, forecast](#warning-rain-and-15-days) · [Weather services](#weather-services) · [FAQ](#faq) · [Changes](CHANGELOG.en.md)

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

## How it works

1. Install [Rainmeter](https://www.rainmeter.net) (5.0 or newer).
2. Download **`Sonder-v….rmskin`** from the [releases](../../releases/latest) and double-click it. On a first install, let it load the **Sonder Layout**. The arrangement from the title image is the layout **Sonder - Wald** (Rainmeter → Manage → Layouts, or Theme Presets in the settings).
   When updating, your settings in `Variables.inc` are kept.
3. Click the current temperature to open the weather settings. Enter a location or turn on **Auto-Detect Location**.
4. Next to "Language/Units" you see **Data: …**. Click it to pick a weather service; below it Sonder shows the service suggested for your country (click to use it).

## Warning, rain, 24 hours and 15 days

Below the forecast there is an info line:

- **Warning band** in the colour of the warning level (yellow, orange, red, purple). Click it to open the weather service's warning page.
- **Rain in the next 2 hours**, e.g. "Light rain from 14:45", with a small bar per quarter hour. Only shown when something is coming.
- **UV and pollen**: UV index from 3 and pollen from moderate levels (alder, birch, grass, mugwort, ragweed, olive; Europe). Otherwise the line stays hidden.
- **Data source and time**, small below. If the warning service cannot be reached, it shows "⚠ warnings unavailable", so an outage never looks like "no warning".

In the weather settings you can turn each part off and choose the alignment (left, centre, right).

In the **EXTD**, **EXTD2** and **EXTD3** variants, **+ 10 days** below the row opens a list up to day 15 with temperature bars, like phone weather apps. Sonder remembers whether it is open. MET Norway gives about 9 days.

Next to it, **24 h** opens the next 24 hours as a temperature curve with precipitation bars and icons every 3 hours (Weather.com gives 12 hours). Move the mouse over it and a band follows you from hour to hour, while a box next to it instantly shows the weather, temperature and feels-like, precipitation with chance, wind and gusts, humidity, cloud cover and UV for that hour. The current weather, the days, the 15-day list, the warning and the rain preview show the same box when you move the mouse over them: for the current weather also dew point, pressure, visibility and sun times, per day also the night weather, precipitation with chance and snow, and for a warning its full text. Set its text size (80–150 %), transparency (0–80 %) and background color in the weather settings, as well as how often the weather is fetched (5, 10, 15 or 30 minutes, always on the clock plus one minute).

## Local radar

The **Radar** skin animates the rain radar of the last 2 hours around your location (RainViewer on a darkened OpenStreetMap map). Scroll to zoom, double-click opens the live map in the browser. Turn it on or off in the weather settings under **Local radar...**.

## Weather services

| Choice | Source | Area |
|:--|:--|:--|
| Open-Meteo · automatic | best model for the location | worldwide |
| GeoSphere Austria | Austria's weather service | AT |
| Deutscher Wetterdienst | ICON | DE |
| MeteoSchweiz | ICON-CH | CH · LI |
| Météo-France | AROME / ARPEGE | FR |
| ItaliaMeteo | ICON-2I | IT |
| KNMI | HARMONIE | NL · BE |
| DMI | HARMONIE | DK |
| MET Nordic | MET Norway via Open-Meteo | NO · SE · FI |
| Met Office | UKMO | GB · IE |
| NOAA | GFS | US |
| Environment Canada | GEM | CA |
| JMA | Japan's weather service | JP |
| BOM | ACCESS | AU |
| ECMWF | IFS | worldwide |
| MET Norway API | straight from api.met.no | worldwide |
| Weather.com | needs your own API key | worldwide |

The national models come through [Open-Meteo](https://open-meteo.com). If a location lies outside a model's area, Sonder falls back to the best model for that location.
Official severe weather warnings are available for Austria (GeoSphere), Germany (DWD via Bright Sky) and the US (NWS).

`@Resources\Weather\SonderWeather.ps1` (PowerShell, every 5 to 30 minutes as set) fetches the weather and stores it in `@Resources\Weather\Data`. If a service fails, the last data stays; the reason is in `Data\last-error.txt`.

## More skins

- **Time and date**: 12/24 h, horizontal or vertical, handwritten and large variants, world time.
- **Calendar** and **habit calendar** with a streak counter that carries on past New Year, and a notes field.
- **Local radar** for your area.
- **World map** with rain radar (RainViewer), day/night shadow, ISS position and crew, rocket launches and world clock.
- **System** (CPU, RAM, GPU, temperatures, clocks, fans and VRAM via the free [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor)), **network**, **recycle bin**, **visualizer** (the sleep helper loads it only while Windows reports media playing, from any player).

## FAQ

**The settings text is too big or too small for me.**
Under Main settings → Windows, set it between 70 and 100 % with − and +.

**How do I get CPU and GPU temperatures into the System skin?**
Install the free [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases/latest) (it ships the PawnIO driver), run it as administrator and turn on the web server under Options → Remote Web Server (port 8085). Then click “Detect sensors” under Advanced system → LibreHardwareMonitor. HWiNFO is no longer needed.

**I still have Rainmeter 4.5.**
From 26.12.16, Sonder needs Rainmeter 5.0 (free update at [rainmeter.net](https://www.rainmeter.net)). Rainmeter 5.0 runs only on 64-bit Windows 10 version 1903 or later, or Windows 11.

**Do I need an API key?**
No. Only Weather.com needs your own key; the service list asks for it.

**The weather shows nothing.**
Middle-click the weather skin to reload. If that does not help, the reason is in `Skins\Sonder\@Resources\Weather\Data\last-error.txt`.
PowerShell must be able to run scripts; Sonder uses `-ExecutionPolicy Bypass` for this one script only.

**Why do some fonts look different?**
The original shipped commercial fonts without redistribution rights. They are replaced by free fonts that look alike (list with licenses in `@Resources\Fonts\FONTS.md`). After the update the font choice is reset to the default once.

**Why are there no more ISS pass times?**
The old service (open-notify) was shut down. ISS position and crew still work.

**Does Sonder send data to third parties?**
The original's Google Analytics calls are removed. Weather, UV and pollen, location search, radar, map tiles and ISS only query the respective services with coordinates or the search term.

## License and legal

- Sonder is by [mpurses](https://github.com/mpurses/Sonder) and contains parts by xxenium (AstroWeather), lilshizzy (Elegance), Kaelri (Enigma), raiguard (Modern Gadgets) and XukaKun. License per the skins: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/), see [LICENSE.md](LICENSE.md).
- Weather data: [Open-Meteo](https://open-meteo.com) (CC BY 4.0) with the models of the services listed, [MET Norway](https://api.met.no) (CC BY 4.0), warnings from GeoSphere Austria, DWD via [Bright Sky](https://brightsky.dev) and NWS. UV and pollen: Open-Meteo Air Quality (CAMS, Copernicus). Radar: [RainViewer](https://www.rainviewer.com), map for the local radar © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (ODbL). Location search: © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (Nominatim). IP location: [GeoJS](https://www.geojs.io).
- Fonts: free fonts under the SIL Open Font License, GUST Font License and Apache 2.0, each listed in [`FONTS.md`](Skins/Sonder/@Resources/Fonts/FONTS.md).
- Provided without warranty. Always follow official sources for severe weather warnings.
- Weather.com is a trademark of The Weather Company; Rainmeter-Sonder is not affiliated with any of the services named.
