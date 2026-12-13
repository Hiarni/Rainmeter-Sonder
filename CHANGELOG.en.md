<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <a href="CHANGELOG.md">Deutsch</a> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <b>English</b>

# Changes

**Everything new in Sonder for Rainmeter, newest version first.**

[README](README.en.md)

</div>

## 26.12.1

- Settings fully translatable: more than 500 formerly hard-coded English labels now come from the language file (complete in German and English)
- New **Local radar** skin: rain radar of the last 2 hours around your location, scroll to zoom, double-click opens the live map
- **24 h** below the forecast: temperature curve with precipitation bars and icons for the next 24 hours
- UV index and pollen in the info line, only when it matters (UV from 3, pollen from moderate, Europe), can be turned off
- New layout **Sonder - Wald** with the arrangement from the title image, also in Theme Presets
- Narrow skins and the settings are tidied up: nothing is cut off or covered any more
- New look for the project page: a whole Sonder desktop as header, plus weather, 15-day list, settings and world map

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-4.svg" alt="4 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | In narrow skins (Time+, Weather) the source line is no longer cut off on the left, it wraps |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Long rain texts end with "…" instead of running out of the skin, the full text is in the tooltip |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The German tabs fit into the bar again (shorter names instead of a cut-off label) |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The weather service suggestion no longer covers the TIME+ and WEATHER variant buttons |

</details>

## 26.12.0

- Choose your weather service: Open-Meteo automatic, 14 national weather services (GeoSphere, DWD, MeteoSchweiz, Météo-France …), MET Norway or Weather.com with your own key
- The weather settings suggest the right service for your location's country; one click uses it
- Official severe weather warnings for Austria, Germany and the US
- Works without an API key; weather texts in German or English
- Info line below the weather: coloured warning band (click opens the warning page), "rain from 14:45" with bars for the next 2 hours, data source and time; each part can be turned off, aligned left, centre or right
- Forecast up to 15 days: "+ 10 days" opens a list with temperature bars (EXTD, EXTD2, EXTD3)
- Free fonts instead of commercial ones: 30 fonts without redistribution rights replaced by similar free fonts, licenses in `Fonts/FONTS.md`
- Day texts ("Today: …") and tooltips show weather, high/low and precipitation again

<details>
<summary><picture><img align="absmiddle" src="docs/badges/fix-en-10.svg" alt="10 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather no longer stays empty: the bundled Weather.com key was blocked, data now comes without a key |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | If the weather service is briefly down, the last values stay instead of disappearing |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather.com now takes your own key; the broken automatic key lookup is gone |
| <picture><img src="https://img.shields.io/badge/Location-10B981?style=flat-square" alt="Location"></picture> | Auto-Detect Location finds your place again (it used a Google search that no longer works) |
| <picture><img src="https://img.shields.io/badge/Location-10B981?style=flat-square" alt="Location"></picture> | Location search returns results again (OpenStreetMap rejected the old request) |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | The rain radar on the world map shows data again and lines up with the countries |
| <picture><img src="https://img.shields.io/badge/ISS-8B5CF6?style=flat-square" alt="ISS"></picture> | The ISS crew is up to date again |
| <picture><img src="https://img.shields.io/badge/ISS-8B5CF6?style=flat-square" alt="ISS"></picture> | The ISS pass times, whose service was shut down, no longer show junk |
| <picture><img src="https://img.shields.io/badge/Privacy-EF4444?style=flat-square" alt="Privacy"></picture> | No more Google Analytics when opening calendar, weather, system and settings |
| <picture><img src="https://img.shields.io/badge/Updates-F59E0B?style=flat-square" alt="Updates"></picture> | The update check looks at this repo instead of the old original |

</details>

## 22.1.0

- Starting point: [Sonder v22.1.0](https://github.com/mpurses/Sonder/releases) by mpurses
