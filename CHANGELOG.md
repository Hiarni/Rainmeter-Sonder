<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <b>Deutsch</b> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <a href="CHANGELOG.en.md">English</a>

# Änderungen

**Alle Neuerungen in Sonder für Rainmeter, die neueste Version zuerst.**

[README](README.md)

</div>

## 26.12.16

- Für Rainmeter 5.0 angepasst: setzt jetzt Rainmeter 5.0 voraus (Windows 10 ab 1903 mit 64 Bit oder Windows 11), das mitgelieferte Mouse-Plugin entfällt, weil Rainmeter die Maus-Messung jetzt selbst mitbringt

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-6.svg" alt="6 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Visualizer-14B8A6?style=flat-square" alt="Visualizer"></picture> | Der Ruhezustand-Helfer reagiert jetzt auf jede Wiedergabe unter Windows (Spotify, Browser, andere Player) und entlädt den Visualizer auch bei Pause; vorher erkannte er nur Spotify und keine Pause |
| <picture><img src="https://img.shields.io/badge/Visualizer-14B8A6?style=flat-square" alt="Visualizer"></picture> | Der Visualizer lädt sich beim ersten Start oder nach einem Bildschirmwechsel selbst einmal neu, statt jede Sekunde einen Skriptfehler zu melden, bis man ihn von Hand zweimal neu lädt |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Der Skin „Temp-Hourly“ passt die Schriftgröße der Wetterbeschreibung wieder an; Rainmeter 5.0 hatte die Ersetzungsregel dafür jede Sekunde als ungültig abgelehnt |
| <picture><img src="https://img.shields.io/badge/Radar-0EA5E9?style=flat-square" alt="Radar"></picture> | Das Radar versucht beim ersten Start kein Bild mehr zu laden, bevor das erste Radarbild da ist (keine Fehlermeldungen mehr im Log) |
| <picture><img src="https://img.shields.io/badge/Kalender-D946EF?style=flat-square" alt="Kalender"></picture> | Habit-Kalender (Monat, minimiert) und Kalender-Einstellungen melden keine fehlenden Tagesfelder mehr im Log |
| <picture><img src="https://img.shields.io/badge/Einstellungen-64748B?style=flat-square" alt="Einstellungen"></picture> | Weltkarten-Einstellungen melden beim Öffnen kein ungültiges Datum mehr, und der minimierte Farbwähler findet seine Symbole (er suchte sie auf dem PC des Original-Autors) |

</details>

## 26.12.15

- Infokasten der 15-Tage-Liste bleibt bei allen Zeilen unter der Maus

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-1.svg" alt="1 Fehlerbehebung – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Der Infokasten der 15-Tage-Liste steht jetzt bei jeder Zeile unter der Maus, auch bei den unteren; nur am Bildschirmrand klappt er nach oben |

</details>

## 26.12.14

- Warnungs-Ausfall sichtbar, Notizen leerbar, WLAN-Umschalten wieder intakt, 2000 Zeilen Altlasten entfernt

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-5.svg" alt="5 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/System-EF4444?style=flat-square" alt="System"></picture> | WLAN ein/aus funktioniert wieder: 26.12.11 hatte dafür nötige Hilfsdateien versehentlich entfernt |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Ist der Warndienst nicht erreichbar, steht „⚠ Warnungen fehlen“ in der Quellzeile, statt dass das Warnband still verschwindet |
| <picture><img src="https://img.shields.io/badge/Kalender-D946EF?style=flat-square" alt="Kalender"></picture> | Eine Notiz lässt sich leeren: leeres Feld und Enter löscht den Text (vorher kam der alte Text zurück) |
| <picture><img src="https://img.shields.io/badge/Kalender-D946EF?style=flat-square" alt="Kalender"></picture> | Der Knopf für die kleine Serienanzeige in den Kalender-Einstellungen öffnet sie wieder |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Rund 2000 Zeilen ungenutzter Code aus dem Original entfernt (Animations-Bibliothek, doppelte Audioliste, altes Grafikskript) |

</details>

## 26.12.13

- Niederschlag an Schneetagen korrekt, Radar-Karte bleibt je Zoomstufe gespeichert, 1,25 MB Altlasten entfernt

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-3.svg" alt="3 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | An Schneetagen zählt die Niederschlagsmenge jetzt auch den Schnee mit (vorher z. B. 0,1 mm bei 3 cm Schnee), in Infofenster und Grafik |
| <picture><img src="https://img.shields.io/badge/Radar-0EA5E9?style=flat-square" alt="Radar"></picture> | Beim Hin- und Herzoomen holt das Radar die Karte nicht mehr jedes Mal neu von OpenStreetMap |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | 13 ungenutzte Wetterdateien aus dem Original entfernt (1,25 MB); die Kommentare in den Skins verwiesen auf sie, ohne sie würde das Wetter nicht mehr abgerufen |

</details>

## 26.12.12

- Wetter-Aktualisierung einstellbar (5, 10, 15 oder 30 Min., Standard 10): der Abruf läuft zur vollen Uhrzeit plus eine Minute, so sind die neuen Daten der Dienste schon da

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-1.svg" alt="1 Fehlerbehebung – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Der Hinweis „automatisch alle 10 Min.“ stimmte nicht (es waren 11 Minuten); die tatsächliche Zeit steht jetzt in den Wetter-Einstellungen |

</details>

## 26.12.11

- Infofenster: Transparenz und Hintergrundfarbe jetzt einstellbar (Wetter-Einstellungen), passend zur Schriftgröße
- Pipette im Farbwähler repariert, Habit-Serie über Neujahr, robustere Update-Prüfung

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-5.svg" alt="5 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die Pipette im Farbwähler funktioniert wieder: das Hilfsprogramm nircmd fehlte im Paket |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Ungültige Koordinaten zeigen jetzt einen Hinweis in der Quellzeile, statt still das alte Wetter stehen zu lassen |
| <picture><img src="https://img.shields.io/badge/Kalender-10B981?style=flat-square" alt="Kalender"></picture> | Die Habit-Serie läuft über Neujahr weiter, statt am 1. Jänner bei 1 neu zu beginnen |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die Update-Prüfung bricht nicht mehr ab, wenn GitHub eine leere Liste, eine Fehlermeldung oder ein Release ohne Paket liefert |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Aufgeräumt: rund 13 MB ungenutzte Bilder, alte Plugin-Versionen, tote Skripte und doppelte Abschnitte entfernt |

</details>

## 26.12.10

- Temperaturen, Lüfter und Takt durchgängig über LibreHardwareMonitor, CoreTemp und SpeedFan entfernt

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-7.svg" alt="7 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Der einfache System-Skin zeigt die CPU-Temperatur jetzt über LibreHardwareMonitor (vorher CoreTemp) |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Temperatur, Lüfter, Takt und GPU-Werte ohne „.0“ (52 °C statt 52.0°C, 4600 MHz statt 4600.0 MHz) |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Fehlt ein Sensor in LibreHardwareMonitor, schreibt System erweitert nicht mehr jede Sekunde „Not enough substrings“ ins Log |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Liniengrafik: Die Temperatur nutzt die richtige Skala, bei 48 und 64 Kernen fehlte die Lüfterlinie |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Reste von CoreTemp, SpeedFan und HWiNFO entfernt (Einstellungen, Texte, Messungen), alles läuft über LibreHardwareMonitor |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Allgemein: „braucht LibreHardwareMonitor“ steht in eigener Zeile unter „Temp.“ und wird nicht mehr abgeschnitten |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: Die Anleitung für LibreHardwareMonitor liegt ganz im Kasten, mit gleichen Abständen |

</details>

## 26.12.9

- Trennlinie im Infofenster steht sofort an ihrem Platz

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-1.svg" alt="1 Fehlerbehebung – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Die Trennlinie im Infofenster sprang nach dem Einblenden von unten an ihren Platz, jetzt steht sie sofort richtig |

</details>

## 26.12.8

- Schriftgröße der Infofenster beim Wetter einstellbar (Wetter-Einstellungen, 80–150 %), der Kasten wächst in Breite und Höhe mit

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-4.svg" alt="4 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Infofenster gestochen scharf: in der kleinen Sonder-Schrift fehlten i-Punkte, T-Balken und der Strich der 7 (jetzt Montserrat) |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Infofenster mit mehr Luft zum oberen Rand, die Trennlinie steht mittig zwischen Überschrift und Text |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Keine Umbrüche mitten in Angaben mehr: Sonne, Schnee und Nacht stehen in eigenen Zeilen |
| <picture><img src="https://img.shields.io/badge/Einstellungen-8B5CF6?style=flat-square" alt="Einstellungen"></picture> | Wetter-Einstellungen: neue Zeile „Schriftgröße der Infofenster“ mit − und + |

</details>

## 26.12.7

- Korrektur für 26.12.6: die neuen Infofenster der Wetter-Skins funktionieren jetzt auch nach der Installation aus dem Paket

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-3.svg" alt="3 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Im Paket 26.12.6 fehlte der Infokasten (WeatherHover.inc): keine Infofenster und jede Sekunde Fehler im Rainmeter-Log |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Kein Fehler „MouseX is unknown“ mehr: der Kasten verschwindet nach dem Verlassen zuverlässig, ohne die Mausposition zu brauchen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Warnung: hinter der Überschrift steht kein „\n\n“ mehr |

</details>

## 26.12.6

- Alle Infofenster beim Wetter im selben Stil: aktuelles Wetter, 5-Tage-Reihe, Tagesliste, 24 Stunden, Warnung, Regen-Vorschau, Quelle und Mond zeigen statt des Windows-Tooltips einen dunklen Kasten mit farbigen Bezeichnungen (Temperatur, Niederschlag, Wind, UV, Sonne) und einer Akzentlinie, bei Warnungen in der Warnfarbe
- Der Kasten erscheint sofort und folgt der Maus ohne Verzögerung

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-5.svg" alt="5 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Beim Neuladen springt der Skin nicht mehr an den Bildschirmrand (das Fenster war kurz über 7000 px breit, „Auf dem Bildschirm halten“ hat es verschoben) |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | 24 Stunden: der Infokasten zieht rechts nicht mehr verzögert nach |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Kein Aufblitzen mehr beim Wechsel von Stunde zu Stunde oder Tag zu Tag |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Infofenster brechen nicht mehr mitten in „88 km/h“ oder „100 %“ um: Böen, Sonne und UV stehen in eigenen Zeilen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Wettersymbole reagieren auf der ganzen Fläche, nicht nur auf ihren dünnen Linien |

</details>

## 26.12.5

- 24 Stunden: Fährst du mit der Maus darüber, springt ein Band von Stunde zu Stunde mit, daneben zeigt ein Kasten sofort alle Werte dieser Stunde (Wetter, Temperatur und gefühlt, Niederschlag mit Wahrscheinlichkeit, Wind und Böen, Luftfeuchte, Bewölkung, UV)
- Tagesliste und 24 Stunden sind größer: größere Schrift, Symbole und Zeilen, höhere Temperaturkurve und Regenbalken

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-3.svg" alt="3 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | EXTD und EXTD2: unter „Heute“ steht wieder das Datum statt „%2 %3“ |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Regen-Vorschau: Balken und Text stehen auf einer Höhe, die Quellzeile hat Abstand darunter |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Tagesliste: das Wettersymbol hat auch bei englischen Tagesnamen Abstand zum Text |

</details>

## 26.12.4

- Wetter und System erweitert schreiben keine Fehler mehr ins Rainmeter-Log: weder vor dem ersten Wetterabruf noch wenn LibreHardwareMonitor nicht läuft

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-4.svg" alt="4 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Keine Formelfehler mehr im Rainmeter-Log, solange die Tagesliste und die 24 Stunden noch nicht geladen sind (z. B. direkt nach dem Start) |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Keine „Division durch 0“ mehr bei den Regenbalken der 24 Stunden, wenn kein Regen erwartet wird |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Fehlende Symbole vor dem ersten Abruf zeigen das Symbol „unbekannt“ statt eine Fehlermeldung zu erzeugen |
| <picture><img src="https://img.shields.io/badge/System-10B981?style=flat-square" alt="System"></picture> | System erweitert und seine Einstellungen fragen LibreHardwareMonitor nur noch ab, wenn es läuft, statt das Log mit Verbindungsfehlern zu füllen |

</details>

## 26.12.3

- Einstellungen passen auch bei 100 % Schriftgröße: Info-Symbole, Eingabefelder und Hinweise bleiben in ihren Kacheln, Kacheln und Fenster wachsen mit dem Inhalt
- Wetter: Tagesname und Datum haben in jeder Größe sauberen Abstand, die Regen-Vorschau bricht in schmalen Skins um statt abgeschnitten zu werden

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-7.svg" alt="7 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: die Info-Symbole bei „Durchschnittliche CPU-Last“, „Laufwerke ausblenden“ und „Elemente ausblenden“ stehen bei 100 % nicht mehr über dem Kachelrand |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Visualizer: „Vorschaumodus“ und „Ruhezustand-Helfer“ bleiben samt Info-Symbol in der Kachel, egal wie breit die Reiter werden |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Wetter-Einstellungen: das Standortfeld ist breiter, Orte wie „Annaberg, Salzburg“ werden nicht mehr gekürzt |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Weltkarte: die Kachel „Weltzeit“ und das Fenster wachsen mit dem Inhalt, „Zeitzonen“ sitzt nicht mehr auf dem Rand |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Allgemein: die Hinweise unter Netzwerk und Design-Vorlagen brechen sauber innerhalb der Kachel um |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | EXTD, EXTD2, EXTD3 und Live: Tagesname und Datum berühren sich bei kleiner Größe nicht mehr |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Die Regen-Vorschau („Leichter Schnee ab 23:30“) bricht in schmalen Skins auf zwei Zeilen um statt mit „…“ abgeschnitten zu werden |

</details>

## 26.12.2

- Ausführliche Tooltips beim Wetter: aktuell mit gefühlter Temperatur, Wind und Böen, Luftfeuchte, Taupunkt, Luftdruck, Sicht, UV und Sonnenzeiten; je Tag Tag- und Nachtwetter, Niederschlag mit Wahrscheinlichkeit, Schnee, Wind, UV und Sonne, auch für die Tage 6 bis 15 in der Liste
- **LibreHardwareMonitor statt HWiNFO:** Temperaturen, Takt, Lüfter und VRAM kommen aus dem freien LibreHardwareMonitor (mit PawnIO); Sonder erkennt die Sensoren selbst, das HWiNFO-Plugin ist entfernt
- Schriftgröße der Einstellungen einstellbar (70–100 %, Vorgabe 90 %) unter Allgemein → Fenster; alle Werte, Kacheln und Abstände wachsen mit
- Einstellungen aufgeräumt: Reiter mittig beschriftet und gleich breit, Überschriften, Kacheln und Zeilen mit Luft zum Rand, Werte mittig in ihren Feldern, Kacheln so hoch wie ihr Inhalt
- Wetter: Symbol und Temperatur stehen als Gruppe mittig unter dem Bogen, Inhalt und Infozeile mittig übereinander; System-Skin mit mehr Zeilenabstand
- Update-Hinweis zeigt die Neuerungen aus dem Release dieses Repos in deiner Sprache; Spenden- und DeviantArt-Links ersetzt durch den Link zum Projekt auf GitHub

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-25.svg" alt="25 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Beim Ändern der Größe überlappen sich die Temperaturen der 24-Stunden-Kurve nicht mehr mit Linie und Symbolen; Werte an Tiefpunkten stehen unter der Kurve |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Die Stunden-Beschriftung der 24-Stunden-Ansicht hat links und rechts gleich viel Rand |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Das Mouse-over mit den Stunden unter EXTD, EXTD2 und EXTD3 ist weg, es störte beim Klick auf „+ 10 Tage“ und „24 Std.“ |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Wetterdienst-Auswahl und Empfehlung ragen nicht mehr aus dem Fenster |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Zahnrad-Symbol bei „Bei Hover zeigen“ verdeckt den Text nicht mehr |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Weltkarten-Link, „Grenzen“ und die Überschrift „Weltzeit“ sitzen im richtigen Abstand, die Pfeile unten werden nicht mehr abgeschnitten |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: RAM-, LibreHardwareMonitor- und SpeedFan-Überschriften überlappen die Kästen nicht mehr, der Hinweis bei fehlendem LibreHardwareMonitor passt in seinen Kasten |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | „Zweite GPU: Ändern“ und das Hilfe-Symbol überlappen sich nicht mehr |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Sonnen- und Mondfarben haben die gleiche Schriftgröße wie die übrigen Zeilen |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: „°C“ und „RPM“ ragen nicht mehr aus der CPU-Kachel, CPU-, GPU-, RAM- und Disk-Kacheln sind so hoch wie ihr Inhalt |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Visualizer: Werte nicht mehr übergroß, nichts ragt aus den Kacheln, das Info-Symbol neben „Ruhezustand-Helfer“ bleibt im Fenster, Zeilen mit Abstand |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Allgemein: die Kacheln wachsen mit ihrem Inhalt, die zweite Reihe rutscht nach, Text unter Feldern hat Abstand |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Wetter-Einstellungen: Koordinaten mit Abstand unter dem Ort, Ortsname mittig im Feld, kein leerer Rand unten |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Weltkarte, Gewohnheits-Kalender, Sprachen und Designs: Fenstertitel mit Abstand zum oberen Rand, Untertitel der Designs überlappt den Titel nicht mehr |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Hervorgehobene Zahlen (Visualizer, Extras, Allgemein, Weltkarte) wachsen jetzt mit der Schriftgröße der Einstellungen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Live: der Text unter der Trennlinie hat Abstand zur Linie, die Tagesnamen stehen auf einer Höhe |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Die Knöpfe „+ 10 Tage“/„weniger“ und „24 Std.“ stehen als Paar mittig, der Text sitzt mittig im Knopf, sie überlappen sich bei großer Skin-Größe nicht mehr |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Zwischen 24-Stunden-Ansicht, Tagesliste, Knöpfen und Warnband ist Abstand |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: Abstand zwischen den einzelnen Laufwerken und zwischen ihren Zeilen, ohne Temperatur steht kein einzelnes „°C“ mehr |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: CPU- und GPU-Name werden gekürzt („8-Core Processor“, „NVIDIA“) und brechen bei Bedarf um statt mit „…“ abgeschnitten zu werden; ohne LibreHardwareMonitor stehen Striche statt leerer Einheiten |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: Die Meldung „LibreHardwareMonitor fehlt“ passt in den Skin und ist übersetzt |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Netzwerk: SSID, LAN- und WAN-Adresse werden nicht mehr abgeschnitten, Zeilen mit Abstand und größerer Schrift |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Designs: Tag-/Nacht-Design, „Diesen Skin aus dem Layout entfernen“ und die Layoutnamen überlappen sich nicht mehr und werden nicht abgeschnitten |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Extras und Weltkarte: erste Zeile jeder Kachel mit Abstand zum oberen Rand, Überschriften rutschen mit, die Pfeile unten bleiben im Fenster |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: der Hinweis bei fehlendem LibreHardwareMonitor ersetzt die Überschrift sauber statt sie zu überdecken |

</details>

## 26.12.1

- Einstellungen komplett auf Deutsch: über 500 bisher fest englische Beschriftungen kommen jetzt aus der Sprachdatei (andere Sprachen zeigen Englisch)
- Neuer Skin **Radar vor Ort**: Regenradar der letzten 2 Stunden rund um deinen Ort, Mausrad zoomt, Doppelklick öffnet die Live-Karte
- **24 Std.** unter der Vorhersage: Temperaturkurve mit Niederschlags-Balken und Symbolen für die nächsten 24 Stunden
- UV-Index und Pollenflug in der Infozeile, nur wenn es zählt (UV ab 3, Pollen ab mäßig, Europa), abschaltbar
- Neues Layout **Sonder - Wald** mit der Anordnung vom Titelbild, auch in den Theme Presets
- Schmale Skins und die Einstellungen sind aufgeräumt: nichts wird mehr abgeschnitten oder überdeckt
- Neuer Auftritt der Projektseite: ganzer Sonder-Desktop als Titelbild, dazu Wetter, 15-Tage-Liste, Einstellungen und Weltkarte

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-de-19.svg" alt="19 Fehlerbehebungen – Liste anzeigen"></picture></summary>

<br>

| Bereich | Was jetzt besser ist |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | MET Norway: Regenmengen ab dem dritten Tag waren immer 0, jetzt stimmen sie für alle Tage |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | MET Norway: Regenwahrscheinlichkeit kann nicht mehr über 100 % liegen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | MET Norway: kein leerer letzter Tag mit „0°/0°“ mehr in der Liste |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Météo-France, ItaliaMeteo, MeteoSchweiz und andere Regionalmodelle: Tage nach deren Reichweite sind nicht mehr leer, das allgemeine Modell füllt sie |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Koordinaten mit Komma (47,5) legten das Wetter still, jetzt werden sie angenommen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Fehler beim Abruf (z. B. fehlender Weather.com-Schlüssel) stehen mit ⚠ in der Quellzeile statt still alte Daten zu zeigen |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Der zweite Regenbalken der 2-Stunden-Vorschau sitzt wieder im richtigen Abstand |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Wetterdaten werden nur nach jedem Abruf eingelesen statt alle 5 Sekunden (weniger Last) |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | In schmalen Skins passen Regen- und Quellzeile wieder in eine Zeile |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | Lange Regen-Texte enden mit „…“ statt aus dem Skin zu ragen, der volle Text steht im Tooltip |
| <picture><img src="https://img.shields.io/badge/Wetter-3B82F6?style=flat-square" alt="Wetter"></picture> | 24 Std.: Temperaturen berühren die Symbole nicht mehr, der Knopf nennt die echte Stundenzahl (Weather.com: 12) |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Der Schalter für Wetterwarnungen wirkt sofort im Wetter-Skin |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die deutschen Reiter passen wieder in die Leiste (Allgemein, Extras statt abgeschnittenem „Die…“) |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Die Empfehlung für den Wetterdienst verdeckt die Varianten-Knöpfe TIME+ und WEATHER nicht mehr |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | Zu lange deutsche Beschriftungen gekürzt: Designs, System erweitert, Weltkarte, Extras, Gewohnheits-Kalender, Visualizer-Vorlagen |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | „Schatten | Glühen“ überlappt nicht mehr, Papierkorb-Hinweis und „Mit Hintergrund“ sind übersetzt |
| <picture><img src="https://img.shields.io/badge/Einstellungen-EC4899?style=flat-square" alt="Einstellungen"></picture> | System erweitert: RAM- und SpeedFan-Kasten ragen nicht mehr unten aus dem Fenster |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | Radar vor Ort und Weltkarten-Radar nehmen auch Koordinaten mit Komma an |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Date Global, Date Weekday+Time und die Weltkarte nutzten nie definierte Schriftvariablen, jetzt die Sonder-Schrift |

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
