<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <b>Deutsch</b> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <a href="README.en.md">English</a>

<img src="docs/icon.png" width="112" alt="Sonder">

# Sonder für Rainmeter

**Schlichte Desktop-Skins für Uhrzeit, Wetter, Kalender, System und Weltkarte, auf aktuellen Stand gebracht.**

Wetterdienst frei wählbar · nationale Wetterdienste je Land empfohlen · farbige Unwetterwarnungen · „Regen ab 14:45“ · bis 15 Tage Vorhersage · 24-Stunden-Kurve mit Infokasten · Regenradar auf der Weltkarte · kein API-Schlüssel nötig · ohne Tracking

[Download](../../releases/latest) · [So gehts](#so-gehts) · [Warnung, Regen, Vorhersage](#warnung-regen-und-15-tage) · [Wetterdienste](#wetterdienste) · [Häufige Fragen](#häufige-fragen) · [Änderungen](CHANGELOG.md)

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

## So gehts

1. [Rainmeter](https://www.rainmeter.net) (5.0 oder neuer) installieren.
2. Aus den [Releases](../../releases/latest) **`Sonder-v….rmskin`** laden und doppelklicken. Bei der ersten Installation das Layout **Sonder Layout** laden lassen. Die Anordnung vom Titelbild gibt es als Layout **Sonder - Wald** (Rainmeter → Verwalten → Layouts, oder in den Einstellungen unter Theme Presets).
   Bei einem Update bleiben deine Einstellungen in `Variables.inc` erhalten.
3. Auf die aktuelle Temperatur klicken: die Wetter-Einstellungen öffnen sich. Ort eintragen oder **Standort automatisch erkennen** einschalten.
4. Neben „Sprache/Einheiten“ steht **Daten: …**. Ein Klick öffnet die Liste der Wetterdienste; darunter steht, welcher Dienst für dein Land empfohlen ist (Klick übernimmt ihn).

## Warnung, Regen, 24 Stunden und 15 Tage

Unter der Vorhersage steht eine Infozeile:

- **Warnband** in der Farbe der Warnstufe (Gelb, Orange, Rot, Violett). Ein Klick öffnet die Warnseite des Wetterdienstes.
- **Regen in den nächsten 2 Stunden**, etwa „Leichter Regen ab 14:45“, mit einem kleinen Balken je Viertelstunde. Erscheint nur, wenn etwas kommt.
- **UV und Pollen**: UV-Index ab 3 und Pollen ab mäßiger Belastung (Erle, Birke, Gräser, Beifuß, Ambrosia, Olive; Europa). Sonst bleibt die Zeile weg.
- **Datenquelle und Stand**, klein darunter. Ist der Warndienst nicht erreichbar, steht dort „⚠ Warnungen fehlen“, damit ein Ausfall nicht wie „keine Warnung“ aussieht.

In den Wetter-Einstellungen lässt sich jedes Teil abschalten und die Ausrichtung (links, mittig, rechts) wählen.

In den Varianten **EXTD**, **EXTD2** und **EXTD3** klappt **+ 10 Tage** unter der Reihe eine Liste bis Tag 15 auf, mit Temperatur-Balken wie in Handy-Wetter-Apps. Sonder merkt sich, ob sie offen ist. MET Norway liefert etwa 9 Tage.

Daneben öffnet **24 Std.** die nächsten 24 Stunden als Temperaturkurve mit Niederschlags-Balken und Symbolen alle 3 Stunden (Weather.com liefert 12 Stunden). Fährst du mit der Maus darüber, springt ein Band von Stunde zu Stunde mit, und ein Kasten daneben zeigt sofort Wetter, Temperatur und gefühlte Temperatur, Niederschlag mit Wahrscheinlichkeit, Wind und Böen, Luftfeuchte, Bewölkung und UV dieser Stunde. Denselben Kasten zeigen auch das aktuelle Wetter, die Tage, die 15-Tage-Liste, die Warnung und die Regen-Vorschau, wenn du mit der Maus darüberfährst: beim aktuellen Wetter zusätzlich Taupunkt, Luftdruck, Sicht und Sonnenzeiten, je Tag auch Nachtwetter, Niederschlag mit Wahrscheinlichkeit und Schnee, bei der Warnung den vollen Warntext. Schriftgröße (80–150 %), Transparenz (0–80 %) und Hintergrundfarbe des Kastens stellst du in den Wetter-Einstellungen ein, ebenso wie oft das Wetter neu geholt wird (5, 10, 15 oder 30 Minuten, immer zur vollen Uhrzeit plus eine Minute).

## Radar vor Ort

Der Skin **Radar** zeigt das Regenradar der letzten 2 Stunden rund um deinen Ort als Animation (RainViewer auf einer abgedunkelten OpenStreetMap-Karte). Mausrad zoomt, Doppelklick öffnet die Live-Karte im Browser. Ein- und ausschalten in den Wetter-Einstellungen unter **Radar vor Ort …**.

## Wetterdienste

| Auswahl | Quelle | Gebiet |
|:--|:--|:--|
| Open-Meteo · automatisch | bestes Modell für den Ort | weltweit |
| GeoSphere Austria | Österreichs Wetterdienst | AT |
| Deutscher Wetterdienst | ICON | DE |
| MeteoSchweiz | ICON-CH | CH · LI |
| Météo-France | AROME / ARPEGE | FR |
| ItaliaMeteo | ICON-2I | IT |
| KNMI | HARMONIE | NL · BE |
| DMI | HARMONIE | DK |
| MET Nordic | MET Norway über Open-Meteo | NO · SE · FI |
| Met Office | UKMO | GB · IE |
| NOAA | GFS | US |
| Environment Canada | GEM | CA |
| JMA | Japans Wetterdienst | JP |
| BOM | ACCESS | AU |
| ECMWF | IFS | weltweit |
| MET Norway API | direkt von api.met.no | weltweit |
| Weather.com | braucht einen eigenen API-Schlüssel | weltweit |

Die nationalen Modelle kommen über [Open-Meteo](https://open-meteo.com). Liegt ein Ort außerhalb des Gebiets eines Modells, nimmt Sonder automatisch das beste Modell für den Ort.
Amtliche Unwetterwarnungen gibt es für Österreich (GeoSphere), Deutschland (DWD über Bright Sky) und die USA (NWS).

Das Wetter holt `@Resources\Weather\SonderWeather.ps1` (PowerShell, je nach Einstellung alle 5 bis 30 Minuten) und legt es in `@Resources\Weather\Data` ab. Fällt ein Dienst aus, bleiben die letzten Daten stehen; der Grund steht in `Data\last-error.txt`.

## Weitere Skins

- **Uhrzeit und Datum**: 12/24 h, waagrecht oder senkrecht, Handschrift- und Groß-Varianten, Weltzeit.
- **Kalender** und **Gewohnheits-Kalender** mit Serienzähler, der über Neujahr weiterzählt, und Notizfeld.
- **Radar vor Ort** für deine Umgebung.
- **Weltkarte** mit Regenradar (RainViewer), Tag-Nacht-Schatten, ISS-Position und Besatzung, Raketenstarts und Weltuhr.
- **System** (CPU, RAM, GPU, Temperaturen, Takt, Lüfter und VRAM über das freie [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor)), **Netzwerk**, **Papierkorb**, **Visualizer** (der Ruhezustand-Helfer lädt ihn nur, solange Windows eine Wiedergabe meldet, egal aus welchem Player).

## Häufige Fragen

**Die Schrift in den Einstellungen ist mir zu groß oder zu klein.**
Unter Allgemein → Fenster stellst du sie mit − und + zwischen 70 und 100 % ein.

**Wie bekomme ich CPU- und GPU-Temperaturen in den System-Skin?**
Installiere das kostenlose [LibreHardwareMonitor](https://github.com/LibreHardwareMonitor/LibreHardwareMonitor/releases/latest) (bringt den Treiber PawnIO mit), starte es als Administrator und schalte unter Optionen → Remote Web Server den Webserver ein (Port 8085). Danach unter System erweitert → LibreHardwareMonitor auf „Sensoren erkennen“ klicken. HWiNFO wird nicht mehr gebraucht.

**Ich habe noch Rainmeter 4.5.**
Sonder braucht ab 26.12.16 Rainmeter 5.0 (kostenloses Update auf [rainmeter.net](https://www.rainmeter.net)). Rainmeter 5.0 läuft nur auf 64-Bit-Windows 10 ab Version 1903 oder Windows 11.

**Brauche ich einen API-Schlüssel?**
Nein. Nur für Weather.com ist ein eigener Schlüssel nötig; die Auswahl fragt dann danach.

**Das Wetter zeigt nichts an.**
Mittelklick auf den Wetter-Skin lädt neu. Hilft das nicht, steht der Grund in `Skins\Sonder\@Resources\Weather\Data\last-error.txt`.
PowerShell muss Skripte starten dürfen; Sonder ruft sie mit `-ExecutionPolicy Bypass` nur für dieses eine Skript auf.

**Warum sehen manche Schriften anders aus als früher?**
Das Original enthielt kommerzielle Schriften ohne Weitergaberecht. Sie sind durch freie, ähnlich aussehende Schriften ersetzt (Liste mit Lizenzen in `@Resources\Fonts\FONTS.md`). Nach dem Update wird die Schrift-Auswahl einmal auf den Standard gesetzt.

**Warum gibt es keine ISS-Überflugzeiten mehr?**
Der frühere Dienst (open-notify) ist abgeschaltet. Position und Besatzung der ISS funktionieren weiter.

**Sendet Sonder Daten an Dritte?**
Die Google-Analytics-Aufrufe des Originals sind entfernt. Für Wetter, UV und Pollen, Ortssuche, Radar, Kartenkacheln und ISS werden nur die jeweiligen Dienste mit Koordinaten oder Suchbegriff abgefragt.

## Lizenz und Rechtliches

- Sonder stammt von [mpurses](https://github.com/mpurses/Sonder) und enthält Teile von xxenium (AstroWeather), lilshizzy (Elegance), Kaelri (Enigma), raiguard (Modern Gadgets) und XukaKun. Lizenz laut Skins: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/deed.de), siehe [LICENSE.md](LICENSE.md).
- Wetterdaten: [Open-Meteo](https://open-meteo.com) (CC BY 4.0) mit den Modellen der genannten Wetterdienste, [MET Norway](https://api.met.no) (CC BY 4.0), Warnungen von GeoSphere Austria, DWD über [Bright Sky](https://brightsky.dev) und NWS. UV und Pollen: Open-Meteo Air Quality (CAMS, Copernicus). Radar: [RainViewer](https://www.rainviewer.com), Karte für Radar vor Ort © [OpenStreetMap](https://www.openstreetmap.org/copyright)-Mitwirkende (ODbL). Ortssuche: © [OpenStreetMap](https://www.openstreetmap.org/copyright)-Mitwirkende (Nominatim). IP-Ortung: [GeoJS](https://www.geojs.io).
- Schriften: freie Schriften unter SIL Open Font License, GUST Font License und Apache 2.0, je Schrift aufgeführt in [`FONTS.md`](Skins/Sonder/@Resources/Fonts/FONTS.md).
- Bereitgestellt ohne Gewähr. Für Unwetterwarnungen immer die offiziellen Stellen beachten.
- Weather.com ist eine Marke von The Weather Company; Rainmeter-Sonder steht in keiner Verbindung zu den genannten Diensten.
