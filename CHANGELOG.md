<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <b>Deutsch</b> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <a href="CHANGELOG.en.md">English</a>

# Änderungen

**Alle Neuerungen in Sonder für Rainmeter, die neueste Version zuerst.**

[README](README.md)

</div>

## 26.12.1

- Einstellungen komplett auf Deutsch: über 500 bisher fest englische Beschriftungen kommen jetzt aus der Sprachdatei (andere Sprachen zeigen Englisch)
- Neuer Skin **Radar vor Ort**: Regenradar der letzten 2 Stunden rund um deinen Ort, Mausrad zoomt, Doppelklick öffnet die Live-Karte
- **24 Std.** unter der Vorhersage: Temperaturkurve mit Niederschlags-Balken und Symbolen für die nächsten 24 Stunden
- UV-Index und Pollenflug in der Infozeile, nur wenn es zählt (UV ab 3, Pollen ab mäßig, Europa), abschaltbar
- Neues Layout **Sonder - Wald** mit der Anordnung vom Titelbild, auch in den Theme Presets
- Schmale Skins und die Einstellungen sind aufgeräumt: nichts wird mehr abgeschnitten oder überdeckt
- Neuer Auftritt der Projektseite: ganzer Sonder-Desktop als Titelbild, dazu Wetter, 15-Tage-Liste, Einstellungen und Weltkarte

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-4.svg" alt="4 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | In schmalen Skins (Time+, Weather) wird die Quellzeile nicht mehr links abgeschnitten, sie bricht um |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Lange Regen-Texte enden mit „…“ statt aus dem Skin zu ragen, der volle Text steht im Tooltip |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die deutschen Reiter passen wieder in die Leiste (Allgemein, Extras statt abgeschnittenem „Die…“) |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die Empfehlung für den Wetterdienst verdeckt die Varianten-Knöpfe TIME+ und WEATHER nicht mehr |

</details>

## 26.12.0

- Wetterdienst frei wählbar: Open-Meteo automatisch, 14 nationale Wetterdienste (GeoSphere, DWD, MeteoSchweiz, Météo-France …), MET Norway oder Weather.com mit eigenem Schlüssel
- Die Wetter-Einstellungen empfehlen den passenden Dienst für das Land deines Orts, ein Klick übernimmt ihn
- Amtliche Unwetterwarnungen für Österreich, Deutschland und die USA
- Läuft ohne API-Schlüssel; Wettertexte in Deutsch oder Englisch
- Infozeile unter dem Wetter: farbiges Warnband (Klick öffnet die Warnseite), „Regen ab 14:45“ mit Balken für die nächsten 2 Stunden, Datenquelle und Stand; jedes Teil abschaltbar, Ausrichtung links, mittig oder rechts
- Vorhersage bis 15 Tage: „+ 10 Tage“ klappt eine Liste mit Temperatur-Balken auf (EXTD, EXTD2, EXTD3)
- Freie Schriften statt kommerzieller: 30 Schriften ohne Weitergaberecht durch ähnliche freie ersetzt, Lizenzen in `Fonts/FONTS.md`
- Tagestexte („Heute: …“) und Tooltips zeigen wieder Wetter, Höchst-/Tiefstwert und Niederschlag

<details>
<summary><picture><img align="absmiddle" src="docs/badges/fix-de-10.svg" alt="10 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Das Wetter bleibt nicht mehr leer: der mitgelieferte Weather.com-Schlüssel war gesperrt, jetzt kommen die Daten ohne Schlüssel |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Fällt der Wetterdienst kurz aus, bleiben die letzten Werte stehen statt zu verschwinden |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Weather.com nimmt jetzt einen eigenen Schlüssel an; der kaputte automatische Schlüssel-Abruf ist weg |
| <picture><img src="https://img.shields.io/badge/Ort-10B981?style=flat-square" alt="Ort"></picture> | Auto-Detect Location findet den Ort wieder (vorher über eine Google-Suche, die nicht mehr geht) |
| <picture><img src="https://img.shields.io/badge/Ort-10B981?style=flat-square" alt="Ort"></picture> | Die Ortssuche liefert wieder Treffer (OpenStreetMap lehnte die alte Abfrage ab) |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | Das Regenradar auf der Weltkarte zeigt wieder Daten und liegt genau auf den Ländern |
| <picture><img src="https://img.shields.io/badge/ISS-8B5CF6?style=flat-square" alt="ISS"></picture> | Die ISS-Besatzung ist wieder aktuell |
| <picture><img src="https://img.shields.io/badge/ISS-8B5CF6?style=flat-square" alt="ISS"></picture> | Die abgeschalteten ISS-Überflugzeiten zeigen keinen Unsinn mehr an |
| <picture><img src="https://img.shields.io/badge/Datenschutz-EF4444?style=flat-square" alt="Datenschutz"></picture> | Kein Google Analytics mehr beim Öffnen von Kalender, Wetter, System und Einstellungen |
| <picture><img src="https://img.shields.io/badge/Updates-F59E0B?style=flat-square" alt="Updates"></picture> | Die Update-Prüfung schaut auf dieses Repo statt auf das alte Original |

</details>

## 22.1.0

- Ausgangsstand: [Sonder v22.1.0](https://github.com/mpurses/Sonder/releases) von mpurses
