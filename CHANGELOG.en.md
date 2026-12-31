<div align="center">

<img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1e9-1f1ea.svg" width="18" alt="DE"> <a href="CHANGELOG.md">Deutsch</a> &nbsp;·&nbsp; <img src="https://cdn.jsdelivr.net/gh/twitter/twemoji@14.0.2/assets/svg/1f1ec-1f1e7.svg" width="18" alt="GB"> <b>English</b>

# Changes

**Everything new in Sonder for Rainmeter, newest version first.**

[README](README.en.md)

</div>

## 26.12.32

- The rain line below the weather also tells you when long rain ends, up to 24 hours ahead
- Hover over the rain line to see the amount of rain, when it is heaviest and when it ends

## 26.12.31

- Habit calendar shows future days dimmed, so ticks from last year no longer look done
- Habit calendar counts correctly across the turn of the year, clicks hit the right day
- Theme Changer stays on and keeps a theme picked by hand until the next sunrise or sunset
- System shows a dash for missing or ended sensors instead of old or wrong values
- After an outage or a change of location, weather tells you when and where the data is from

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-30.svg" alt="30 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: after midnight and at the turn of the year, a click in the month view hits the right day |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: the streak counts beyond one year and is right in leap years too |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: turning a habit off or ticking it later no longer unticks finished days |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: a briefly wrong clock no longer clears all ticks |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: the mini view updates at once, the reminder opens the calendar only once |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits: "Reset" also clears habits 6 to 10 if you enabled them by hand |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Theme switcher: it stays on after the first change |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Theme switcher: a theme picked by hand stays until the next sunrise or sunset |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Theme switcher: brackets and other characters in names no longer cause constant switching, deleted themes no longer get in the way |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Themes with umlauts in the name or a solid background can be saved and loaded again |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Themes and visualizers also work when the Windows user name contains umlauts |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | The day and night theme lists show all themes with the mouse wheel |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Your own date format is kept when changing themes |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | If only the theme for the other half of the day is changed, the theme picked by hand stays |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | After an outage the source line shows how old the data is; old warnings and rain lines disappear |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | After changing the location, weather for the old place is no longer shown unnoticed, and the radar follows |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Regional services: if forecast days are missing, the last complete data stays |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Places without an address, such as at sea, show their coordinates instead of an empty name |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The recommended weather source is right immediately after changing the location |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Places without a complete regional forecast show the available days on the first request |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | If single forecast days are missing, the no-data sign appears instead of a cloud with empty values |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | When LibreHardwareMonitor ends, dashes appear instead of frozen values |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Missing sensors show a dash instead of 0 |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Drive temperatures belong to the right drive even after replugging |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Total video memory is right even at low use, voltages are shortened |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Manually entered sensors are kept |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The sensor search tells you when the CPU temperature is missing or the file cannot be written |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The CPU name appears at once when turned on, "Auto" relearns the maximum fan speed |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Both system cards pick up newly detected sensors at once, even when open together |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | A drive without its own temperature sensor no longer shows the temperature of another one |

</details>

## 26.12.29

- GPU reading stays at 100 % at most, even under full load
- Weather fetch reliable even on a busy PC

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-2.svg" alt="2 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | GPU usage no longer exceeds 100 % under full load, and its bar is scaled to 100 |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more "cannot create a file" message when two weather fetches overlap on a busy PC |

</details>

## 26.12.28

- Updates keep your settings: habits, CPU, graphics card, drives and visualizer
- Weather places in other time zones show sun, moon, rain and warnings in their local time
- System and network more accurate: right cores on new Intel CPUs, bit/s as your provider states them

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-33.svg" alt="33 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Updates-EF4444?style=flat-square" alt="Updates"></picture> | Updates keep habits, CPU, graphics card and drive settings |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Automatic location also finds ambiguous places correctly |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The weather warning info box shows the colour of the warning level instead of always yellow |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Days without moonrise or moonset no longer cause formula errors |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | "Today" in the info box shows the day's low and high instead of the last 24 hours |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Places in other time zones show sun, moon, rain and warning times in local time |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | MET Norway shows places in other time zones in local time |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | An interrupted download no longer leaves a broken radar image |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | The radar is fetched only once per cycle |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | The ISS no longer jumps to 0°/0° when the service fails |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Rocket launches after the next clock change show the right time |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Time travel shows the right hour just before the full hour |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Half and quarter hours at the places also get a plus sign |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Time zones are requested only for places you added, and the map reloads only once |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Clock changes are checked twice a day, after an error again after an hour at the earliest |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Two places added in quick succession both show the right time |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Turning VRAM off and on again shows the correct percentage |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Network drives no longer show a false 100% load |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Hiding drives also works with lowercase letters and while the skin is not loaded |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Maximum values for fans, temperature and VRAM only accept numbers above 0 |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Turning on the page file shows the amount only when it is selected |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | A custom VRAM maximum is calculated the same way for both graphics cards |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The throttling warning icon works again (CPU at its temperature limit) |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The DISK heading no longer slides into the second graphics card block |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Intel CPUs with P and E cores show temperature and voltage on the right core |
| <picture><img src="https://img.shields.io/badge/Network-64748B?style=flat-square" alt="Network"></picture> | The public IP address comes back within a minute after an error page |
| <picture><img src="https://img.shields.io/badge/Network-64748B?style=flat-square" alt="Network"></picture> | Bit/s are calculated with 1000 instead of 1024 (100 Mbit/s instead of 95) |
| <picture><img src="https://img.shields.io/badge/Network-64748B?style=flat-square" alt="Network"></picture> | The LAN address shows the connection in use instead of always the first adapter |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The German label of the swap memory switch is now "SWAP" |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The "Bluetooth Settings" menu entry is translated correctly in all languages |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The colour picker and hiding now also reach the network, weather and advanced system skins |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Switching themes by sun position also works for places in other time zones |
| <picture><img src="https://img.shields.io/badge/Visualizer-10B981?style=flat-square" alt="Visualizer"></picture> | The selected style survives an update |

</details>

## 26.12.27

- Shut down and restart ask first: the first click shows "OK?", only the second one runs it
- A theme only changes the look: language, units, places, habits and weather service stay
- All skins checked thoroughly, above all weather, habit calendar, world map and system

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-32.svg" alt="32 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Official warnings show their full text again, even when there is only one |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Rain and rain probability appear at the right hour (Open-Meteo, MET Norway) |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Sunrise and sunset stay correct after the clock change, for MET Norway without an extra request |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather skins loaded at the same time no longer disturb each other's download |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | After standby or midnight the weather is really fetched again |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Moon and rain of the 12th hour can be hidden, a long pollen line no longer covers anything |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | When the sun sets after midnight (far north), sun position and day/night theme are right |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The temperature in WeatherLive sits at the same height as in the other weather skins |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | Fast zooming no longer leaves broken radar images |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | A place without a match and "More places" no longer change your coordinates |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Weather size and rain chart apply at once, numbers with a comma are accepted |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The color picker keeps the opacity and recolors the weather skins at once |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Names with an apostrophe (Anna's PC) can be saved |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | A place without a match or the 16th place no longer overwrites an existing one |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Time zones update daily around the clock change and survive a failed request |
| <picture><img src="https://img.shields.io/badge/World_map-0EA5E9?style=flat-square" alt="World map"></picture> | Rocket launches show local time and the right year around New Year |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | A backup is really made before switching, the wallpaper is saved with the theme |
| <picture><img src="https://img.shields.io/badge/Themes-8B5CF6?style=flat-square" alt="Themes"></picture> | Special characters in the name and the first night theme with spaces work |
| <picture><img src="https://img.shields.io/badge/Visualizer-10B981?style=flat-square" alt="Visualizer"></picture> | Presets save what was just applied, frequency and FFT apply at once |
| <picture><img src="https://img.shields.io/badge/Visualizer-10B981?style=flat-square" alt="Visualizer"></picture> | Maximum Stargazer density no longer freezes Rainmeter |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits start empty in the new year instead of showing old check marks |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Habits added later or switched off count correctly for the streak |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Your own reminder time is kept, even after switching it off, and only triggers at the right time |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | A PC clock that is briefly wrong no longer clears check marks |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | 26 July, 30 September and 12 December react to clicks at once |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Year in the handwriting date and Google Calendar links are right after the change |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | Title, months, names and streak number follow the chosen font color |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | P and E cores of newer Intel processors are recognized with LibreHardwareMonitor |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | CPU temperature in percent, second graphics card and page file show correct values |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The Wi-Fi button shows the Wi-Fi state and reacts to every click |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Temperature and WAN address return quickly after a failed connection |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Volume, brightness and recycle bin show and set the right state |

</details>

## 26.12.17

- Safer and leaner: no location sent to retired services, encrypted world clock, package 1.2 MB smaller

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-3.svg" alt="3 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Privacy-EF4444?style=flat-square" alt="Privacy"></picture> | The world map no longer sends your location to the retired ISS pass service (it ran hourly and unencrypted whenever the ISS was switched on) |
| <picture><img src="https://img.shields.io/badge/Privacy-EF4444?style=flat-square" alt="Privacy"></picture> | The world clock queries TimeZoneDB over an encrypted connection |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | If the moon and sun times service hangs, the weather still arrives; before, Rainmeter stopped the fetch after 90 seconds and the weather silently stayed old |

</details>

## 26.12.16

- Updated for Rainmeter 5.0 (now needs 64-bit Windows 10 1903 or later, or Windows 11)

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-6.svg" alt="6 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Visualizer-14B8A6?style=flat-square" alt="Visualizer"></picture> | The Sleep Helper now reacts to any playback in Windows (Spotify, browser, other players) and also unloads the Visualizer on pause; before, it only saw Spotify and missed pauses |
| <picture><img src="https://img.shields.io/badge/Visualizer-14B8A6?style=flat-square" alt="Visualizer"></picture> | On first start or after a screen change, the Visualizer reloads itself once instead of logging a script error every second until reloaded twice by hand |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The “Temp-Hourly” skin sizes the weather description again; Rainmeter 5.0 rejected its substitute rule as invalid every second |
| <picture><img src="https://img.shields.io/badge/Radar-0EA5E9?style=flat-square" alt="Radar"></picture> | The radar no longer tries to show a frame before the first one is downloaded (no more log errors on first start) |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | The habit calendars (month, minimized) and calendar settings no longer log missing day fields |
| <picture><img src="https://img.shields.io/badge/Settings-64748B?style=flat-square" alt="Settings"></picture> | The world map settings no longer log an invalid date when opened, and the minimized color picker finds its icons (it looked on the original author’s PC) |

</details>

## 26.12.15

- Info box of the 15-day list stays below the mouse on every row

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-1.svg" alt="1 bug fix – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The info box of the 15-day list now sits below the mouse for every row, including the lower ones; it only flips up at the screen edge |

</details>

## 26.12.14

- Warning service outages shown, notes can be cleared, Wi-Fi toggle fixed

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-5.svg" alt="5 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/System-EF4444?style=flat-square" alt="System"></picture> | Wi-Fi on/off works again: 26.12.11 had removed helper files it needs by mistake |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | If the warning service can't be reached, the source line shows "⚠ warnings unavailable" instead of the warning band silently disappearing |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | A note can be cleared: an empty field plus Enter removes the text (before, the old text came back) |
| <picture><img src="https://img.shields.io/badge/Calendar-D946EF?style=flat-square" alt="Calendar"></picture> | The button for the small streak display in the calendar settings opens it again |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Removed about 2000 lines of unused code from the original (animation library, duplicate audio list, old graph script) |

</details>

## 26.12.13

- Correct precipitation on snow days, radar map kept per zoom level

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-3.svg" alt="3 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | On snow days the precipitation amount now includes the snow (before e.g. 0.1 mm with 3 cm of snow), in the info box and the graph |
| <picture><img src="https://img.shields.io/badge/Radar-0EA5E9?style=flat-square" alt="Radar"></picture> | Zooming back and forth no longer makes the radar fetch the map from OpenStreetMap again every time |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Removed 13 unused weather files from the original (1.25 MB); comments in the skins pointed to them, using them would have stopped weather updates |

</details>

## 26.12.12

- Weather fetch interval: every 5, 10, 15 or 30 minutes

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-1.svg" alt="1 bug fix – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The note “updates every 10 minutes” was wrong (it was 11 minutes); the real interval is now shown in the weather settings |

</details>

## 26.12.11

- Info box with adjustable transparency and colour
- Eyedropper fixed, habit streak carries on past New Year

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-5.svg" alt="5 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The eyedropper in the color picker works again: the helper program nircmd was missing from the package |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Invalid coordinates now show a notice in the source line instead of silently keeping the old weather |
| <picture><img src="https://img.shields.io/badge/Calendar-10B981?style=flat-square" alt="Calendar"></picture> | The habit streak continues over New Year instead of restarting at 1 on January 1 |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The update check no longer stops when GitHub returns an empty list, an error message or a release without a package |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Cleaned up: about 13 MB of unused images, old plugin versions, dead scripts and duplicate sections removed |

</details>

## 26.12.10

- Temperatures, fans and clocks only via LibreHardwareMonitor

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-7.svg" alt="7 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | The simple System skin now shows the CPU temperature via LibreHardwareMonitor (was CoreTemp) |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Temperature, fan, clock and GPU values without “.0” (52 °C instead of 52.0°C, 4600 MHz instead of 4600.0 MHz) |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | If a sensor is missing in LibreHardwareMonitor, System Advanced no longer writes “Not enough substrings” to the log every second |
| <picture><img src="https://img.shields.io/badge/System-F59E0B?style=flat-square" alt="System"></picture> | Line graph: the temperature uses the right scale, with 48 and 64 cores the fan line was missing |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Leftovers of CoreTemp, SpeedFan and HWiNFO removed (settings, texts, measures), everything runs via LibreHardwareMonitor |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | General: “requires LibreHardwareMonitor” sits on its own line below “Temp.” and is no longer cut off |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | System Advanced: the LibreHardwareMonitor steps sit fully inside their box, evenly spaced |

</details>

## 26.12.9

- Info box divider in place right away

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-1.svg" alt="1 bug fix – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The divider in the info box jumped up into place after appearing, now it is right from the start |

</details>

## 26.12.8

- Info box text size adjustable (80–150 %)

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-4.svg" alt="4 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Info boxes are crisp: the small Sonder font lost i dots, T bars and the stroke of the 7 (now Montserrat) |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Info boxes have more room at the top, the divider sits midway between heading and text |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more breaks in the middle of values: sun, snow and night are on their own lines |
| <picture><img src="https://img.shields.io/badge/Settings-8B5CF6?style=flat-square" alt="Settings"></picture> | Weather settings: new row “Text size of info boxes” with − and + |

</details>

## 26.12.7

- Info box also works when installed from the package

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-3.svg" alt="3 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The 26.12.6 package was missing the info box (WeatherHover.inc): no info boxes and errors in the Rainmeter log every second |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more “MouseX is unknown” errors: the box reliably disappears after leaving, without needing the mouse position |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Warning: no more “\n\n” after the heading |

</details>

## 26.12.6

- One shared info box with colours for all weather displays
- Box appears instantly and follows the mouse

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-5.svg" alt="5 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Refreshing no longer makes the skin jump to the screen edge (the window was briefly over 7000 px wide and “Keep on screen” moved it) |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | 24 hours: the info box no longer lags behind on the right side |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more flicker when moving from hour to hour or day to day |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Info boxes no longer break inside “88 km/h” or “100 %”: gusts, sun and UV have their own lines |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather icons react over their whole area, not just their thin lines |

</details>

## 26.12.5

- 24 hours with an info box per hour on hover
- Bigger day list and 24 hours

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-3.svg" alt="3 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | EXTD and EXTD2: “Today” shows its date again instead of “%2 %3” |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Rain preview: bars and text are level, the source line has room below |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Day list: the weather icon keeps its distance to the text with English day names too |

</details>

## 26.12.4

- No more errors in the Rainmeter log (weather, advanced system)

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-4.svg" alt="4 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more formula errors in the Rainmeter log while the day list and the 24 hours are not loaded yet (e.g. right after starting) |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | No more “division by 0” in the rain bars of the 24 hours when no rain is expected |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Missing icons before the first update show the “unknown” icon instead of logging an error |
| <picture><img src="https://img.shields.io/badge/System-10B981?style=flat-square" alt="System"></picture> | Advanced system and its settings only query LibreHardwareMonitor while it is running instead of filling the log with connection errors |

</details>

## 26.12.3

- Settings fit at 100 % font size
- Weather: clean spacing at every size

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-7.svg" alt="7 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Advanced system: the info icons next to “Average CPU usage”, “Hide drives” and “Hide elements” no longer stick out of the card at 100 % |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Visualizer: “Preview mode” and “Sleep helper” stay inside the card together with their info icon, however wide the tabs get |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Weather settings: the location field is wider, places like “Annaberg, Salzburg” are no longer shortened |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | World map: the “World time” card and the window grow with their content, “Time zones” no longer sits on the edge |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | General: the hints under Network and Theme presets wrap cleanly inside their card |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | EXTD, EXTD2, EXTD3 and Live: day name and date no longer touch at small sizes |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The rain preview (“Light snow from 23:30”) wraps onto two lines in narrow skins instead of being cut off with “…” |

</details>

## 26.12.2

- LibreHardwareMonitor instead of HWiNFO
- Detailed weather info on hover
- Settings tidied up, font size adjustable (70–100 %)

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-25.svg" alt="25 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | When the size changes, the 24-hour temperatures no longer overlap the line and icons; values at low points sit below the curve |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The hour labels of the 24-hour view have equal margins on both sides |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The hourly mouse-over under EXTD, EXTD2 and EXTD3 is gone, it got in the way of “+ 10 days” and “24 h” |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather service picker and recommendation no longer stick out of the window |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Gear icon at “Show on hover” no longer covers the text |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | World map link, “Borders” and the “World time” heading sit at the right spacing, the arrows at the bottom are no longer cut off |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Advanced system: RAM, LibreHardwareMonitor and SpeedFan headings no longer overlap the boxes, the missing-LibreHardwareMonitor notice fits its box |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | “Second GPU: Edit” and the help icon no longer overlap |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Sun and moon colours use the same font size as the other rows |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Advanced system: “°C” and “RPM” no longer stick out of the CPU card, CPU, GPU, RAM and disk cards are as tall as their content |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Visualizer: values no longer oversized, nothing sticks out of the cards, the info icon next to “Sleep helper” stays inside the window, rows have spacing |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Main settings: cards grow with their content, the second row moves down accordingly, text below fields has spacing |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Weather settings: coordinates spaced below the location, location name centred in its field, no empty space at the bottom |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | World map, habit calendar, languages and designs: window titles spaced from the top edge, the designs subtitle no longer overlaps the title |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Highlighted numbers (visualizer, extras, main settings, world map) now grow with the settings font size |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Live: the text below the divider has room to the line, the day names are level |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The “+ 10 days”/“less” and “24 h” buttons are centred as a pair, their text sits centred in the button, and they no longer overlap at large skin sizes |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | There is spacing between the 24-hour view, the day list, the buttons and the warning band |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: spacing between the individual drives and their rows, without a temperature no lone “°C” is shown |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: CPU and GPU names are shortened (“8-Core Processor”, “NVIDIA”) and wrap when needed instead of being cut off with “…”; without LibreHardwareMonitor dashes replace empty units |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | System: the “LibreHardwareMonitor missing” notice fits the skin and is translated |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Network: SSID, LAN and WAN addresses are no longer cut off, rows have spacing and a larger font |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Designs: day/night design, “Remove this skin from the layout” and the layout names no longer overlap or get cut off |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Extras and world map: the first row of every card is spaced from the top edge, headings move along, the arrows at the bottom stay inside the window |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Advanced system: the missing-LibreHardwareMonitor notice cleanly replaces the heading instead of covering it |

</details>

## 26.12.1

- New **Local radar** skin
- **24 h** below the forecast, UV and pollen in the info line
- Settings fully translated
- New layout **Sonder - Wald**

<details>
<summary><picture><img align="absmiddle" src="https://cdn.jsdelivr.net/gh/Hiarni/Rainmeter-Sonder@main/docs/badges/fix-en-19.svg" alt="19 bug fixes – Show list"></picture></summary>

<br>

| Area | What is better now |
|:--|:--|
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | MET Norway: rain amounts from day three on were always 0, now they are right for every day |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | MET Norway: chance of rain can no longer go above 100 % |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | MET Norway: no more empty last day with "0°/0°" in the list |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Météo-France, ItaliaMeteo, MeteoSwiss and other regional models: days past their range are no longer empty, the general model fills them |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Coordinates with a comma (47,5) stopped the weather, now they are accepted |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Fetch errors (e.g. a missing Weather.com key) show with ⚠ in the source line instead of silently keeping old data |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | The second rain bar of the 2-hour preview has the right spacing again |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Weather data is read after each fetch instead of every 5 seconds (less load) |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | In narrow skins the rain and source lines fit on one line again |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | Long rain texts end with "…" instead of sticking out of the skin, the full text is in the tooltip |
| <picture><img src="https://img.shields.io/badge/Weather-3B82F6?style=flat-square" alt="Weather"></picture> | 24 h: temperatures no longer touch the icons, the button shows the real hour count (Weather.com: 12) |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The weather alerts switch takes effect in the weather skin at once |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The German tabs fit the bar again (Allgemein, Extras instead of a cut-off "Die…") |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | The weather service recommendation no longer covers the TIME+ and WEATHER variant buttons |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | Too long German labels shortened: Themes, System Advanced, World Map, Utilities, Habit Calendar, Visualizer presets |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | "Shadow | Glow" no longer overlaps, the recycle bin hint and "Include wallpaper" are translated |
| <picture><img src="https://img.shields.io/badge/Settings-EC4899?style=flat-square" alt="Settings"></picture> | System Advanced: RAM and SpeedFan boxes no longer stick out below the window |
| <picture><img src="https://img.shields.io/badge/Radar-14B8A6?style=flat-square" alt="Radar"></picture> | Local radar and world map radar also accept coordinates with a comma |
| <picture><img src="https://img.shields.io/badge/Skins-64748B?style=flat-square" alt="Skins"></picture> | Date Global, Date Weekday+Time and the world map used font variables that never existed, now the Sonder font |

</details>

## 26.12.0

- Choose your weather service, suggested per country, no API key
- Official warnings (AT, DE, US) and "rain from 14:45"
- Forecast up to 15 days
- Free fonts instead of commercial ones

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
