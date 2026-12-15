# DVD Bounce

A DVD-style screensaver for Glasshouse on rooted LG webOS TVs. The wordmark
starts at a random position and changes color as it bounces off the edges.
It runs locally and silently.

## Install

In Glasshouse, open **Screensaver → Community** and use the option to test
from a URL. Enter `https://github.com/rutgerrrrr/dvd-bounce` if the repository
is publicly accessible. You can also use the ZIP or copy the QML, manifest and PNG assets
over SSH. On webOS versions where Glasshouse marks custom screensavers
experimental, enable them in the **Screensaver** tab first.

For SSH installation, run these commands from the source directory, replacing
`TV_IP` with the TV's address. The `-O` option uses legacy SCP, which is useful
when the TV's SSH server does not offer SFTP.

```sh
ssh root@TV_IP 'mkdir -p /var/lib/tvweb/screensavers/dvd-bounce'
scp -O main.qml saver.json logo-*.png preview.png root@TV_IP:/var/lib/tvweb/screensavers/dvd-bounce/
```

Select **DVD Bounce** in **Screensaver**, then click **Start screen saver**.
Select LG's default saver in the same tab to switch back.

[Glasshouse installation documentation](https://rorygallagher2024.github.io/glasshouse/dashboard/screen-savers/)

## Version 1.1.0

Uses the supplied DVD vector logo, rasterized at 864 pixels wide for sharp
edges at its displayed size, with 30% faster movement. Glasshouse's native
screensaver window remains 1920 × 1080, as required by its QML integration,
and the TV scales that window to the panel.

DVD artwork source: [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:DVD_logo.svg).
The DVD logo is a trademark of its respective owners.

## Version 1.1.1

Uses transparent 864-pixel PNG assets rendered from the supplied vector,
with eight bounce colors and Glasshouse brightness support.
The logo is 40% larger than version 1.1.0.
