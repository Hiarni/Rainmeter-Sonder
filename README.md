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
<td width="50%"><img src="docs/screenshots/weltkarte-radar.png" alt="Weltkarte mit Regenradar, ISS, Weltzeit und Tag-Nacht-Schatten"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/wetter-einstellungen.png" alt="Wetter-Einstellungen mit Dienst-Auswahl"></td>
<td width="50%"><img src="docs/screenshots/einstellungen-allgemein.png" alt="Einstellungen Allgemein auf Deutsch"></td>
</tr>
</table>

## Schnellstart

1. [Rainmeter](https://www.rainmeter.net) 5.0 oder neuer installieren.
2. **`Sonder-v….rmskin`** aus den [Releases](../../releases/latest) doppelklicken und das Layout **Sonder Layout** laden (das Titelbild ist **Sonder - Wald**). Bei Updates bleiben deine Einstellungen erhalten; damit auch die Anordnung auf dem Desktop bleibt, im Installationsfenster den Haken zum Anwenden des Layouts („Apply included layout“) entfernen. War er gesetzt, liegt die alte Anordnung in Rainmeter unter Layouts als **@Backup**.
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

<details>
<summary><b>Alle Funktionen im Einzelnen</b></summary>

**Wetter**

- Acht Varianten vom kleinen Temperaturwert, der beim Überfahren aufklappt, bis zur Fünf-Tage-Vorhersage mit Sonnen- und Mondbahn. Ein Doppelklick wechselt zur nächsten.
- Wetterdienst frei wählbar aus 17 Diensten und nationalen Modellen, mit Empfehlung (★) für dein Land.
- „+ 10 Tage“ klappt die Vorhersage bis 15 Tage auf, „24 Std.“ zeigt Temperaturkurve und Regen je Stunde.
- Der Infokasten folgt der Maus und zeigt alle Werte je Tag und je Stunde. Schriftgröße (80–150 %), Transparenz und Farbe sind einstellbar.
- Liegt der Wetterort in einer anderen Zeitzone, stehen Sonne, Mond, Regen und Warnungen in der Ortszeit dort.
- Das Warnband hat die Farbe der Warnstufe, ein Klick öffnet die amtliche Seite.
- Die Infozeile meldet Regen der nächsten 2 Stunden samt Uhrzeit, wann er beginnt oder aufhört, dazu UV und Pollen (Pollen nur in Europa). Mit der Maus darüber siehst du Menge und stärksten Zeitpunkt. Jeder Teil lässt sich ausblenden.
- Abruf alle 5, 10, 15 oder 30 Minuten.

**Radar und Weltkarte**

- Radar vor Ort zeigt den Regen der letzten 2 Stunden rund um deinen Ort. Das Mausrad ändert den Zoom, ein Doppelklick öffnet die Live-Karte.
- Die Weltkarte zeigt Tag-Nacht-Schatten, Stadtlichter, Regenradar, die ISS mit der Zahl der Menschen im All und die nächsten fünf Raketenstarts mit Countdown.
- Weltzeit für bis zu 15 eigene Orte direkt auf der Karte.
- Zeitreise: durch Ziehen oder mit dem Mausrad Tageszeit und Datum der Karte ändern.

**Uhr, Datum und Kalender**

- Uhr waagrecht oder senkrecht, 12 oder 24 Stunden, 23 Schriften, frei dreh- und neigbar.
- Sieben Datums-Stile, auch in Handschrift oder mit großer Tageszahl.
- Der Monatskalender hat eine Notizliste: Klick auf den Monatsnamen klappt sie auf. Auf Wunsch öffnet ein Klick auf einen Tag Google Kalender.
- Gewohnheits-Kalender für bis zu fünf Gewohnheiten mit Jahres- und Monatsansicht, Serienzähler auch über Neujahr und Erinnerung zu fester Uhrzeit. Künftige Tage sind blass, damit Haken vom Vorjahr nicht wie erledigt aussehen.

**System und Netzwerk**

- System zeigt CPU, RAM, Auslagerungsdatei, GPU und Temperatur, ein Klick auf den Titel öffnet den Task-Manager.
- System erweitert zeigt dazu Takt, Spannung, Lüfter, Grafikspeicher und bis zu 10 Laufwerke mit Tempo und Belegung. Bei neuen Intel-CPUs werden die Leistungs- und Effizienzkerne richtig zugeordnet.
- Netzwerk zeigt WLAN, lokale und öffentliche IP und das Tempo, wahlweise in Bit/s wie beim Internetanbieter oder in Byte/s.
- Schalter für WLAN, Bluetooth, Lautstärke und Helligkeit. Mittelklick auf Bluetooth wechselt das Audiogerät.
- Sperren und Ruhezustand mit einem Klick. Ausschalten und Neustart fragen mit „OK?“ nach, erst der zweite Klick führt aus.
- Papierkorb mit Zahl der Dateien: Linksklick öffnet, Rechtsklick leert ihn.

**Visualizer**

- Fünf Arten, die sich zur Musik bewegen: Light, Wave, Centaur, Stargazer und Linear. Dazu sieben fertige Vorlagen und eigene.
- Der Ruhezustand-Helfer lädt den Visualizer nur, solange etwas abgespielt wird.

**Anpassen**

- Designs speichern Layout, Hintergrund und Aussehen mit einem Klick. Drei liegen bei: Sonder Layout, Lunar und Wald.
- Ein Design ändert nur das Aussehen: Sprache, Einheiten, Orte, Gewohnheiten und Wetterdienst bleiben.
- Der Design-Wechsler schaltet bei Sonnenauf- und -untergang zwischen Tag- und Nacht-Design um. Was du dazwischen von Hand wählst, bleibt bis zum nächsten Wechsel.
- Farben mit Regler, als RGB oder HEX, oder mit der Pipette vom Bildschirm. „Alle Akzentfarben“ ändert alle auf einmal.
- Einstellungen komplett auf Deutsch und Englisch, Zeit und Datum in rund 30 Sprachen. Schriftgröße der Fenster 70–100 %.
- Updates behalten deine Einstellungen: auch Gewohnheiten, CPU, Grafikkarte, Laufwerke und Visualizer.
- Der Update-Hinweis in den Einstellungen meldet neue Versionen und lässt sich abschalten.

</details>

<details>
<summary><b>Weitere Ansichten</b></summary>

<table>
<tr>
<td width="50%"><img src="docs/screenshots/system-erweitert.png" alt="System erweitert mit CPU, RAM, GPU und Laufwerk, daneben Netzwerk"></td>
<td width="50%"><img src="docs/screenshots/system-schalter.png" alt="System, Netzwerk, Papierkorb und die Schalter für WLAN, Bluetooth, Ruhezustand, Sperren, Neustart, Ausschalten, Lautstärke und Helligkeit"></td>
</tr>
</table>

<img src="docs/screenshots/regen-vorschau.png" width="100%" alt="Regenzeile unter dem Wetter: links „Regen bis 17:30“, rechts „Regen ab 14:00“ mit geöffnetem Infofeld">

<img src="docs/screenshots/wetter-varianten.png" width="100%" alt="Die acht Wetter-Varianten im Vergleich">

<img src="docs/screenshots/datum-stile.png" width="100%" alt="Drei der sieben Datums-Stile: Handschrift, große Tageszahl, Global">

<img src="docs/screenshots/visualizer.png" width="100%" alt="Visualizer-Arten Light, Wave und Stargazer">

<img src="docs/screenshots/gewohnheiten-monat.png" width="100%" alt="Gewohnheits-Kalender: Monatsansicht mit fünf Gewohnheiten">

<img src="docs/screenshots/gewohnheiten-jahr.png" width="100%" alt="Gewohnheits-Kalender: Jahresansicht mit Serienzähler">

<table>
<tr>
<td width="50%"><img src="docs/screenshots/designs.png" alt="Designs speichern und laden, Wechsel zwischen Tag und Nacht"></td>
<td width="50%"><img src="docs/screenshots/weltkarte-einstellungen.png" alt="Einstellungen der Weltkarte mit Weltzeit-Orten"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/system-einstellungen.png" alt="Einstellungen System erweitert"></td>
<td width="50%"><img src="docs/screenshots/extras-einstellungen.png" alt="Einstellungen Extras für Schalter und Energie-Optionen"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/visualizer-einstellungen.png" alt="Einstellungen des Visualizers"></td>
<td width="50%"><img src="docs/screenshots/visualizer-vorlagen.png" alt="Vorlagen für den Visualizer"></td>
</tr>
<tr>
<td width="50%"><img src="docs/screenshots/gewohnheiten-einstellungen.png" alt="Einstellungen des Gewohnheits-Kalenders"></td>
<td width="50%"><img src="docs/screenshots/farben-sprache.png" alt="Sprachauswahl und Farbwähler mit Pipette"></td>
</tr>
</table>

</details>

## Was geht und was nicht

- Kein API-Schlüssel nötig, nur Weather.com braucht einen eigenen.
- Amtliche Warnungen gibt es für Österreich, Deutschland und die USA, anderswo nicht.
- MET Norway rechnet etwa 9 Tage, Weather.com liefert 12 Stunden.
- Temperaturen und Lüfter nur mit LibreHardwareMonitor: als Administrator starten, unter Optionen → Remote Web Server den Webserver einschalten (Port 8085), dann in Sonder unter System erweitert „Sensoren erkennen“. Fehlt ein Sensor oder läuft LibreHardwareMonitor nicht, steht dort ein Strich.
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
