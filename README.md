# DVD Bounce

A color-changing DVD logo screensaver for Glasshouse on rooted LG webOS TVs.

## Version 1.2.0

Draws the supplied SVG path using Qt Quick Shapes and PathSvg, with a direct
fill-color binding. Requires the TV to provide QtQuick.Shapes 1.0
(Qt 5.10 or later). LG's inclusion of that module needs verification on the TV.

The logo is 40% larger and movement is 30% faster than the original release.
Glasshouse uses a 1920 × 1080 screensaver window, scaled by the TV.

## Install

In Glasshouse, open Screensaver → Community and install from
https://github.com/rutgerrrrr/dvd-bounce, then select DVD Bounce again.

For SSH installation, replace TV_IP with the TV's address.

```sh
ssh root@TV_IP 'mkdir -p /var/lib/tvweb/screensavers/dvd-bounce'
scp -O main.qml DvdLogo.qml saver.json preview.png root@TV_IP:/var/lib/tvweb/screensavers/dvd-bounce/
```

Select DVD Bounce and press Start screen saver.

## Sources

- [Glasshouse screensaver documentation](https://rorygallagher2024.github.io/glasshouse/development/WRITING-SCREENSAVERS/)
- [DVD artwork](https://commons.wikimedia.org/wiki/File:DVD_logo.svg)
- [Qt Quick Shapes](https://doc.qt.io/qt-6/qtquick-shapes-qmlmodule.html)

The DVD logo is a trademark of its respective owners.

## Version 1.2.1

Enables four-sample antialiasing on a layer at the displayed logo size and
updates motion approximately 60 times per second. Movement speed remains
time-based. Multisampling requires support from the TV graphics driver.

## Version 1.3.1

Uses continuously looping native NumberAnimation phases for both axes.
Positions follow reflected paths without restarting animations at walls.
Preserves logo size, speed, random starts, bounce colors and edge smoothing.

## Version 1.4.0

Caches the vector logo in a ShaderEffectSource with live updates disabled.
The cache is refreshed at startup and when the logo color changes. Only the
cached texture moves. A double-resolution cache provides supersampled edge
smoothing, replacing the multisampled live layer. Motion, size and speed are
unchanged. This is a performance hypothesis awaiting testing on the TV.

## Version 1.4.1

Uses fixed movement increments on a 16 ms timer, following the timing
approach in [Toasters](https://github.com/mios01/Toasters/blob/main/Scene.qml).
The vector cache and supersampled edges remain in use. Late ticks do not
increase the next movement step. Actual movement speed depends on timer
delivery, so sustained delays slow the animation instead of catching up.
The timer interval is a target, not a measured display frame rate.

## Version 1.4.2

Catalog submission packaging adds an MIT license, artwork attribution and a
webOS 9 minimum for Qt Quick Shapes. The animation matches version 1.4.1.

## License

The screensaver code is MIT licensed. The DVD logo is sourced from Wikimedia
Commons, File:DVD_logo.svg, marked PD-textlogo. Trademark rights remain with
their respective owners. See THIRD_PARTY_NOTICES.txt.
