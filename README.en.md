<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <a href="README.md">Deutsch</a> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <b>English</b>

# Sonder for Rainmeter

**Clean desktop skins for time, weather, calendar, system and world map, brought up to date.**

Choose your weather service · national services suggested per country · official warnings · rain radar on the world map · no API key needed · no tracking

[Download](../../releases/latest) · [How it works](#how-it-works) · [Weather services](#weather-services) · [FAQ](#faq) · [Changes](CHANGELOG.en.md)

<sub>Windows 10/11 · <a href="https://www.rainmeter.net">Rainmeter</a> 4.5 or newer · German and English interface · continued from <a href="https://github.com/mpurses/Sonder">Sonder v22.1.0</a> by mpurses</sub>

</div>

![Weather skin with 5-day forecast, sun and moon path](docs/screenshots/wetter.png)

## How it works

1. Install [Rainmeter](https://www.rainmeter.net) (4.5 or newer).
2. Download **`Sonder-v….rmskin`** from the [releases](../../releases/latest) and double-click it. On a first install, let it load the **Sonder Layout**.
   When updating, your settings in `Variables.inc` are kept.
3. Click the current temperature to open the weather settings. Enter a location or turn on **Auto-Detect Location**.
4. Next to "Language/Units" you see **Data: …**. Click it to pick a weather service; below it Sonder shows the service suggested for your country (click to use it).

![Weather settings with the service list open](docs/screenshots/wetter-einstellungen.png)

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

`@Resources\Weather\SonderWeather.ps1` (PowerShell, every 10 minutes) fetches the weather and stores it in `@Resources\Weather\Data`. If a service fails, the last data stays; the reason is in `Data\last-error.txt`.

## More skins

- **Time and date**: 12/24 h, horizontal or vertical, handwritten and large variants, world time.
- **Calendar** and **habit calendar** with streak counter.
- **World map** with rain radar (RainViewer), day/night shadow, ISS position and crew, rocket launches and world clock.
- **System** (CPU, RAM, GPU, temperatures via HWiNFO or CoreTemp), **network**, **recycle bin**, **visualizer**.

![World map with rain radar and day/night shadow](docs/screenshots/weltkarte-radar.png)

## FAQ

**Do I need an API key?**
No. Only Weather.com needs your own key; the service list asks for it.

**The weather shows nothing.**
Middle-click the weather skin to reload. If that does not help, the reason is in `Skins\Sonder\@Resources\Weather\Data\last-error.txt`.
PowerShell must be able to run scripts; Sonder uses `-ExecutionPolicy Bypass` for this one script only.

**Why are there no more ISS pass times?**
The old service (open-notify) was shut down. ISS position and crew still work.

**Does Sonder send data to third parties?**
The original's Google Analytics calls are removed. Weather, location search, radar and ISS only query the respective services with coordinates or the search term.

## License and legal

- Sonder is by [mpurses](https://github.com/mpurses/Sonder) and contains parts by xxenium (AstroWeather), lilshizzy (Elegance), Kaelri (Enigma), raiguard (Modern Gadgets) and XukaKun. License per the skins: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/), see [LICENSE.md](LICENSE.md).
- Weather data: [Open-Meteo](https://open-meteo.com) (CC BY 4.0) with the models of the services listed, [MET Norway](https://api.met.no) (CC BY 4.0), warnings from GeoSphere Austria, DWD via [Bright Sky](https://brightsky.dev) and NWS. Radar: [RainViewer](https://www.rainviewer.com). Location search: © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors (Nominatim). IP location: [GeoJS](https://www.geojs.io).
- Provided without warranty. Always follow official sources for severe weather warnings.
- Weather.com is a trademark of The Weather Company; Rainmeter-Sonder is not affiliated with any of the services named.
