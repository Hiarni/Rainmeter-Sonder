<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <b>Deutsch</b> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <a href="README.en.md">English</a>

<img src="docs/icon.png" width="112" alt="Sonder">

# Sonder für Rainmeter

**Schlichte Desktop-Skins für Uhrzeit, Wetter, Kalender, System und Weltkarte, auf aktuellen Stand gebracht.**

Wetterdienst frei wählbar · farbige Unwetterwarnungen · „Regen ab 14:45“ · 15 Tage und 24 Stunden · Regenradar · kein API-Schlüssel · ohne Tracking

![Version](https://img.shields.io/github/v/release/Hiarni/Rainmeter-Sonder?label=Version&color=5b6cff)
![Windows](https://img.shields.io/badge/Windows-10%2F11-0078d4?logo=data:image/svg%2Bxml;base64,PHN2ZyB4bWxucz0naHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmcnIHZpZXdCb3g9JzAgMCAyNCAyNCcgZmlsbD0nd2hpdGUnPjxwYXRoIGQ9J00zIDNoMThhMSAxIDAgMCAxIDEgMXYxMmExIDEgMCAwIDEtMSAxaC03djJoM3YySDd2LTJoM3YtMkgzYTEgMSAwIDAgMS0xLTFWNGExIDEgMCAwIDEgMS0xem0xIDJ2MTBoMTZWNXonLz48L3N2Zz4%3D&logoColor=white)
![Rainmeter](https://img.shields.io/badge/Rainmeter-5.0%2B-1a8fe3?logo=rainmeter&logoColor=white)
![Lizenz](https://img.shields.io/badge/Lizenz-CC_BY--NC--SA_3.0-f5a623)

[**Herunterladen**](../../releases/latest) · [**Alle Versionen**](../../releases) · [**Änderungen**](CHANGELOG.md)

<sub>Windows 10 (ab 1903, 64-Bit)/11 · <a href="https://www.rainmeter.net">Rainmeter</a> 5.0 oder neuer · Oberfläche Deutsch und Englisch · weiterentwickelt aus <a href="https://github.com/mpurses/Sonder">Sonder v22.1.0</a> von mpurses</sub>

</div>

<img src="docs/screenshots/desktop.png" width="100%" alt="Sonder-Desktop mit Uhr, Kalender und Wetter">

<table>
<tr>
<td width="50%"><img src="docs/screenshots/wetter.png" alt="Wetter mit Warnband, Regen-Vorschau und Quelle"></td>
<td width="50%"><img src="docs/screenshots/wetter-liste.png" alt="24 Stunden und Vorhersage bis 15 Tage aufgeklappt"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/radar-vor-ort.png" alt="Regenradar rund um den eigenen Ort"></td>
<td width="50%"><img src="docs/screenshots/weltkarte-radar.png" alt="Weltkarte mit Regenradar und Tag-Nacht-Schatten"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/wetter-einstellungen.png" alt="Wetter-Einstellungen mit Dienst-Auswahl"></td>
<td width="50%"><img src="docs/screenshots/einstellungen-allgemein.png" alt="Einstellungen Allgemein auf Deutsch"></td>
</tr>
</table>

## Schnellstart

1. [Rainmeter](https://www.rainmeter.net) 5.0 oder neuer installieren.
2. **`Sonder-v….rmskin`** aus den [Releases](../../releases/latest) doppelklicken und das Layout **Sonder Layout** laden (das Titelbild ist **Sonder - Wald**). Bei Updates bleiben deine Einstellungen erhalten.
3. Auf die Temperatur klicken: Ort eintragen oder erkennen lassen, unter **Daten: …** den Wetterdienst wählen. Der für dein Land empfohlene steht mit ★ direkt darunter.

## Funktionen

| Bereich | Was Sonder kann |
|:--|:--|
| **Wetter** | 17 Dienste und nationale Modelle zur Wahl, bis 15 Tage aufklappbar, 24-Stunden-Kurve, Infokasten mit allen Werten beim Überfahren, Zeiten in der Ortszeit des Wetterorts |
| **Warnungen** | amtliche Warnungen in der Farbe der Stufe, „Regen ab 14:45“ für die nächsten 2 Stunden, UV und Pollen |
| **Radar und Weltkarte** | Regenradar der letzten 2 Stunden rund um deinen Ort, Weltkarte mit Radar, Tag-Nacht-Schatten, ISS, Raketenstarts und Uhrzeit eigener Orte |
| **Uhr und Kalender** | 12/24 h, Weltzeit, Kalender, Gewohnheits-Kalender mit Serienzähler und Notiz |
| **System** | CPU, RAM, GPU, Temperaturen und Lüfter über [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor), Netzwerk, Papierkorb, Visualizer, Ausschalten und Neustart mit Rückfrage |
| **Anpassen** | Größe, Farben, Schriften, Infokasten (Schrift, Transparenz, Farbe), Abruf alle 5–30 Minuten, eigene Designs speichern, Wechsel zwischen Tag- und Nacht-Design, Deutsch und Englisch |

## Was geht und was nicht

- Kein API-Schlüssel nötig, nur Weather.com braucht einen eigenen.
- Amtliche Warnungen gibt es für Österreich, Deutschland und die USA, anderswo nicht.
- MET Norway rechnet etwa 9 Tage, Weather.com liefert 12 Stunden.
- Temperaturen und Lüfter nur mit LibreHardwareMonitor: als Administrator starten, unter Optionen → Remote Web Server den Webserver einschalten (Port 8085), dann in Sonder unter System erweitert „Sensoren erkennen“.
- ISS-Überflugzeiten gibt es nicht mehr, weil der Dienst abgeschaltet wurde.
- Braucht Rainmeter 5.0, also 64-Bit-Windows 10 ab 1903 oder Windows 11.

## Verlässlichkeit

Fällt ein Dienst aus, bleiben die letzten Daten stehen, der Grund steht in `@Resources\Weather\Data\last-error.txt`. Ist der Warndienst nicht erreichbar, zeigt die Quellzeile „⚠ Warnungen fehlen“, damit ein Ausfall nicht wie „keine Warnung“ aussieht. **Für Unwetterwarnungen immer die offiziellen Stellen beachten.**

## Mit welchen Servern Sonder spricht

Gesendet werden nur Koordinaten oder der Suchbegriff, es gibt kein Tracking.

| Zweck | Server |
|:--|:--|
| Wetter | [Open-Meteo](https://open-meteo.com) mit den Modellen von GeoSphere, DWD, MeteoSchweiz, Météo-France, ItaliaMeteo, KNMI, DMI, MET Nordic, Met Office, NOAA, Environment Canada, JMA, BOM und ECMWF; [MET Norway](https://api.met.no); Weather.com nur mit eigenem Schlüssel |
| Mondauf- und -untergang | MET Norway, auch wenn Open-Meteo gewählt ist |
| Warnungen | GeoSphere Austria, DWD über [Bright Sky](https://brightsky.dev), NWS (api.weather.gov) |
| UV, Pollen, Regen der nächsten 2 h | Open-Meteo (Air Quality: CAMS, Copernicus) |
| Radar | [RainViewer](https://www.rainviewer.com), Karte von tile.openstreetmap.org |
| Ort | Nominatim (OpenStreetMap), [GeoJS](https://www.geojs.io) für die automatische Erkennung |
| Weltkarte | open-notify und corquaid.github.io (ISS), rocketlaunch.live, TimeZoneDB |
| Sonstiges | checkip.dyndns.org (öffentliche IP im Netzwerk-Skin), api.github.com (Update-Hinweis), LibreHardwareMonitor auf 127.0.0.1 |

## Lizenz

- Sonder stammt von [mpurses](https://github.com/mpurses/Sonder) mit Teilen von xxenium, lilshizzy, Kaelri, raiguard und XukaKun. Lizenz: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/deed.de), siehe [LICENSE.md](LICENSE.md). Weitergeben und ändern ist mit Namensnennung und unter gleicher Lizenz erlaubt, kommerzielle Nutzung nur mit Erlaubnis der Urheber.
- Bereitgestellt ohne Gewähr.
- Mitgeliefert und unter eigenen Bedingungen: freie Schriften (SIL OFL, GUST, Apache 2.0, siehe [`FONTS.md`](Skins/Sonder/@Resources/Fonts/FONTS.md)), die Rainmeter-Plugins in `Plugins` und NirCmd (Freeware von NirSoft) für die Pipette.
- Daten: Open-Meteo und MET Norway unter CC BY 4.0, Karten © [OpenStreetMap](https://www.openstreetmap.org/copyright)-Mitwirkende (ODbL). Weather.com ist eine Marke von The Weather Company, Sonder steht mit keinem der Dienste in Verbindung.

## Bauen

Sonder wird nicht kompiliert. Zum Ausprobieren `Skins\Sonder` in den Rainmeter-Skins-Ordner kopieren. Ein Installationspaket erstellt Rainmeter unter Verwalten → **Skin-Paket erstellen** mit dem Skin `Sonder`, den Layouts aus `Layouts` und den Plugins aus `Plugins` (64 Bit).
