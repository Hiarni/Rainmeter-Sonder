<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <b>Deutsch</b> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <a href="README.en.md">English</a>

# Sonder für Rainmeter

**Schlichte Desktop-Skins für Uhrzeit, Wetter, Kalender, System und Weltkarte, auf aktuellen Stand gebracht.**

Wetterdienst frei wählbar · nationale Wetterdienste je Land empfohlen · farbige Unwetterwarnungen · „Regen ab 14:45“ · bis 15 Tage Vorhersage · Regenradar auf der Weltkarte · kein API-Schlüssel nötig · ohne Tracking

[Download](../../releases/latest) · [So gehts](#so-gehts) · [Warnung, Regen, Vorhersage](#warnung-regen-und-15-tage) · [Wetterdienste](#wetterdienste) · [Häufige Fragen](#häufige-fragen) · [Änderungen](CHANGELOG.md)

<sub>Windows 10/11 · <a href="https://www.rainmeter.net">Rainmeter</a> 4.5 oder neuer · Oberfläche Deutsch und Englisch · weiterentwickelt aus <a href="https://github.com/mpurses/Sonder">Sonder v22.1.0</a> von mpurses</sub>

</div>

![Wetter-Skin mit 5-Tage-Vorhersage, Sonnen- und Mondbahn](docs/screenshots/wetter.png)

## So gehts

1. [Rainmeter](https://www.rainmeter.net) (4.5 oder neuer) installieren.
2. Aus den [Releases](../../releases/latest) **`Sonder-v….rmskin`** laden und doppelklicken. Bei der ersten Installation das Layout **Sonder Layout** laden lassen.
   Bei einem Update bleiben deine Einstellungen in `Variables.inc` erhalten.
3. Auf die aktuelle Temperatur klicken: die Wetter-Einstellungen öffnen sich. Ort eintragen oder **Auto-Detect Location** einschalten.
4. Neben „Language/Units“ steht **Daten: …**. Ein Klick öffnet die Liste der Wetterdienste; darunter steht, welcher Dienst für dein Land empfohlen ist (Klick übernimmt ihn).

![Wetter-Einstellungen mit geöffneter Dienst-Auswahl](docs/screenshots/wetter-einstellungen.png)

## Warnung, Regen und 15 Tage

<img src="docs/screenshots/wetter-liste.png" width="340" align="right" alt="Wetter mit aufgeklappter 15-Tage-Liste, Warnband, Regen-Vorschau und Quelle">

Unter der Vorhersage steht eine Infozeile:

- **Warnband** in der Farbe der Warnstufe (Gelb, Orange, Rot, Violett). Ein Klick öffnet die Warnseite des Wetterdienstes.
- **Regen in den nächsten 2 Stunden**, etwa „Leichter Regen ab 14:45“, mit einem kleinen Balken je Viertelstunde. Erscheint nur, wenn etwas kommt.
- **Datenquelle und Stand**, klein darunter.

In den Wetter-Einstellungen lässt sich jedes Teil abschalten und die Ausrichtung (links, mittig, rechts) wählen.

In den Varianten **EXTD**, **EXTD2** und **EXTD3** klappt **+ 10 Tage** unter der Reihe eine Liste bis Tag 15 auf, mit Temperatur-Balken wie in Handy-Wetter-Apps. Sonder merkt sich, ob sie offen ist. MET Norway liefert etwa 9 Tage.

<br clear="right">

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

Das Wetter holt `@Resources\Weather\SonderWeather.ps1` (PowerShell, alle 10 Minuten) und legt es in `@Resources\Weather\Data` ab. Fällt ein Dienst aus, bleiben die letzten Daten stehen; der Grund steht in `Data\last-error.txt`.

## Weitere Skins

- **Uhrzeit und Datum**: 12/24 h, waagrecht oder senkrecht, Handschrift- und Groß-Varianten, Weltzeit.
- **Kalender** und **Gewohnheits-Kalender** mit Serienzähler.
- **Weltkarte** mit Regenradar (RainViewer), Tag-Nacht-Schatten, ISS-Position und Besatzung, Raketenstarts und Weltuhr.
- **System** (CPU, RAM, GPU, Temperaturen über HWiNFO oder CoreTemp), **Netzwerk**, **Papierkorb**, **Visualizer**.

![Weltkarte mit Regenradar und Tag-Nacht-Schatten](docs/screenshots/weltkarte-radar.png)

## Häufige Fragen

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
Die Google-Analytics-Aufrufe des Originals sind entfernt. Für Wetter, Ortssuche, Radar und ISS werden nur die jeweiligen Dienste mit Koordinaten oder Suchbegriff abgefragt.

## Lizenz und Rechtliches

- Sonder stammt von [mpurses](https://github.com/mpurses/Sonder) und enthält Teile von xxenium (AstroWeather), lilshizzy (Elegance), Kaelri (Enigma), raiguard (Modern Gadgets) und XukaKun. Lizenz laut Skins: [CC BY-NC-SA 3.0](https://creativecommons.org/licenses/by-nc-sa/3.0/deed.de), siehe [LICENSE.md](LICENSE.md).
- Wetterdaten: [Open-Meteo](https://open-meteo.com) (CC BY 4.0) mit den Modellen der genannten Wetterdienste, [MET Norway](https://api.met.no) (CC BY 4.0), Warnungen von GeoSphere Austria, DWD über [Bright Sky](https://brightsky.dev) und NWS. Radar: [RainViewer](https://www.rainviewer.com). Ortssuche: © [OpenStreetMap](https://www.openstreetmap.org/copyright)-Mitwirkende (Nominatim). IP-Ortung: [GeoJS](https://www.geojs.io).
- Schriften: freie Schriften unter SIL Open Font License, GUST Font License und Apache 2.0, je Schrift aufgeführt in [`FONTS.md`](Skins/Sonder/@Resources/Fonts/FONTS.md).
- Bereitgestellt ohne Gewähr. Für Unwetterwarnungen immer die offiziellen Stellen beachten.
- Weather.com ist eine Marke von The Weather Company; Rainmeter-Sonder steht in keiner Verbindung zu den genannten Diensten.
