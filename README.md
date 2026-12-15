# DVD Bounce

A DVD-style screensaver for Glasshouse on rooted LG webOS TVs. The wordmark
starts at a random position and changes color as it bounces off the edges.
It runs locally and silently.

## Install

In Glasshouse, open **Screensaver → Community** and use the option to test
from a URL. Enter `https://github.com/rutgerrrrr/dvd-bounce` if the repository
is publicly accessible. You can also use the ZIP or copy the two source files
over SSH. On webOS versions where Glasshouse marks custom screensavers
experimental, enable them in the **Screensaver** tab first.

For SSH installation, run these commands from the source directory, replacing
`TV_IP` with the TV's address. The `-O` option uses legacy SCP, which is useful
when the TV's SSH server does not offer SFTP.

```sh
ssh root@TV_IP 'mkdir -p /var/lib/tvweb/screensavers/dvd-bounce'
scp -O main.qml saver.json root@TV_IP:/var/lib/tvweb/screensavers/dvd-bounce/
```

Select **DVD Bounce** in **Screensaver**, then click **Start screen saver**.
Select LG's default saver in the same tab to switch back.

[Glasshouse installation documentation](https://rorygallagher2024.github.io/glasshouse/dashboard/screen-savers/)
