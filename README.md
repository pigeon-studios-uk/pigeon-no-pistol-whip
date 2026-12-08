<div align="center">
  <img src=".github/banner.png" alt="Pigeon No Pistol Whip" width="100%" />

  <h1>Pigeon No Pistol Whip</h1>

  <p><strong>Stops players hitting people with the gun in their hand, by blocking melee attacks while they hold one.</strong></p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-no-pistol-whip/releases/latest"><img src="https://img.shields.io/github/v/release/pigeon-studios-uk/pigeon-no-pistol-whip?label=release&color=2ea043" alt="Latest release" /></a>
    <a href="LICENSE.md"><img src="https://img.shields.io/badge/licence-Pigeon%20Studios%20Free-6f42c1" alt="Licence: Pigeon Studios Free Licence" /></a>
    <a href="https://discord.gg/2NFVWEUmDF"><img src="https://img.shields.io/badge/support-Discord-5865F2?logo=discord&logoColor=white" alt="Discord support" /></a>
    <img src="https://img.shields.io/badge/FiveM-resource-F40552" alt="FiveM resource" />
  </p>

  <p>
    <a href="https://github.com/pigeon-studios-uk/pigeon-no-pistol-whip/releases/latest"><strong>Download</strong></a> ·
    <a href="https://pigeonstudios.co.uk/free/pigeon-no-pistol-whip/">Website</a> ·
    <a href="#installation">Install</a> ·
    <a href="#configuration">Configure</a> ·
    <a href="CHANGELOG.md">Changelog</a> ·
    <a href="https://discord.gg/2NFVWEUmDF">Support</a>
  </p>
</div>

---

## Contents

- [Overview](#overview)
- [Features](#features)
- [Requirements](#requirements)
- [Installation](#installation)
- [Updating](#updating)
- [Configuration](#configuration)
- [How it works](#how-it-works)
- [Update checker](#update-checker)
- [Performance](#performance)
- [Security](#security)
- [Troubleshooting](#troubleshooting)
- [FAQ](#faq)
- [Support](#support)
- [Contributing](#contributing)
- [Licence](#licence)
- [Credits](#credits)

## Overview

Pigeon No Pistol Whip is a free resource by [Pigeon Studios](https://pigeonstudios.co.uk) that stops players hitting people with their gun. In GTA, a player holding a gun close to someone can press the melee key and strike them with it. The hit is quick, hard to avoid and does a lot of damage, so players use it instead of shooting, or to knock someone down before a robbery has even started.

With this resource, a gun is only for shooting. Players who want to fight up close put the gun away or use a melee weapon.

## Features

- **No pistol whipping.** Melee attacks are blocked while holding any gun.
- **Shooting and reloading work.** Only the melee controls are blocked.
- **Melee weapons untouched.** Fists, bats, knives and other melee weapons work as normal.
- **Configurable.** Choose which controls are blocked.
- **Standalone.** No framework or other resources needed.

## Requirements

| Requirement | Version | Notes |
|---|---|---|
| FXServer | A [recommended artifact](https://runtime.fivem.net/artifacts/) | |

**Frameworks:** none needed. It works the same on standalone servers, ESX Legacy, QBCore, Qbox and ox_core.

## Installation

1. **Download** `pigeon-no-pistol-whip.zip` from the [latest release](https://github.com/pigeon-studios-uk/pigeon-no-pistol-whip/releases/latest). Don't use the green **Code** button; release zips are the tested builds.
2. **Extract** it into your server's `resources` folder. The folder must be called `pigeon-no-pistol-whip`.
3. **Start it** by adding this to `server.cfg`:

   ```cfg
   ensure pigeon-no-pistol-whip
   ```

4. **Configure** it in `configuration/config.lua` if you want to change anything. The defaults work as they are.
5. **Restart** your server. The console shows one line from the update checker:

   ```text
   [Pigeon Studios] Pigeon No Pistol Whip v1.0.0 is up to date.
   ```

## Updating

1. Read the [changelog](CHANGELOG.md) for every version between yours and the latest, especially any **Upgrade notes**.
2. Back up your `configuration/` folder.
3. Replace the `pigeon-no-pistol-whip` folder with the new release.
4. Copy your changed settings into the new `configuration/config.lua`. Don't copy the old file over the new one; new versions can add settings.
5. Restart the resource.

## Configuration

All settings are in `configuration/config.lua`, each explained by a comment next to it.

| Setting | Default | What it does |
|---|---|---|
| `Config.BlockedControls` | `{ 140, 141, 142, 263, 264 }` | GTA's melee attack controls, blocked while holding a gun. The full list is in the [FiveM controls reference](https://docs.fivem.net/docs/game-references/controls/) |

## How it works

Four times a second, the resource checks whether the player is on foot and holding a gun or throwable. While they are, the controls in `Config.BlockedControls` are disabled every frame, so the melee keys do nothing. Shooting (`INPUT_ATTACK`) and reloading (`INPUT_RELOAD`) are separate controls, even though they share keys with melee, so they keep working.

It only affects the player's own character, so every player needs it running, which FiveM does automatically for client scripts.

## Update checker

When it starts, Pigeon No Pistol Whip checks our public [version registry](https://github.com/pigeon-studios-uk/pigeon-versions) once and prints one line in the server console saying whether it's up to date. If there's an update, it shows what's new and where to get it. The check is a single request to GitHub and sends nothing about your server or players.

Control it for every Pigeon Studios resource at once in `server.cfg`:

```cfg
set pigeon_update_check "on"      # default: one line per resource
set pigeon_update_check "quiet"   # only when there's an update or a problem
set pigeon_update_check "off"     # never check
```

## Performance

Without a gun in hand it checks four times a second and does nothing else. Holding a gun, it disables five controls a frame, which costs almost nothing. Nothing runs on the server apart from the update check at start-up.

## Security

- It runs only in each player's own game and only blocks that player's own controls.
- It has no commands, exports or network events, so there is nothing other players, other resources or the server can send it.
- The only network request is the update check at start-up, from the server to GitHub. It sends nothing about your server or players.
- Like every rule that runs in the player's game, a player with a modified game could get around it. It's a gameplay rule, not an anti-cheat; pair it with your anti-cheat if that matters on your server.

Found a problem? Please don't open a public issue. Use the **Report a vulnerability** button in this repository's **Security** tab, or follow our [Security Policy](https://github.com/pigeon-studios-uk/.github/blob/main/SECURITY.md).

## Troubleshooting

**Players can still pistol whip.**
Check the resource is started and there are no errors in the F8 console. If your server uses custom keybinds for melee, add those controls' IDs to `Config.BlockedControls`.

**Players can't reload.**
Reloading is a separate control. If it stops working, another resource is blocking it: stop this one and test again.

**The console says "isn't in the version registry" or "couldn't check for updates".**
Your server couldn't reach GitHub, or the check is blocked by a firewall. The resource works normally either way. Turn the check off with `set pigeon_update_check "off"`.

## FAQ

**Is it really free?**
Yes. Use it on as many servers as you like, including ones that take donations. You just can't reupload, resell or bundle it. See [Licence](#licence).

**Does it affect fists and melee weapons?**
No. Only guns and throwables are checked.

**Does it affect NPCs?**
No. It only changes what players can do.

**Does it stop melee in vehicles?**
It only runs on foot, because GTA has no pistol whip in vehicles.

## Support

Read [Troubleshooting](#troubleshooting) first, then ask in the support channels of our [Discord](https://discord.gg/2NFVWEUmDF). Please include your Pigeon No Pistol Whip version, FXServer artifact and any errors from the console. See [Getting help](https://github.com/pigeon-studios-uk/.github/blob/main/SUPPORT.md).

Found a bug? Open a [bug report](https://github.com/pigeon-studios-uk/pigeon-no-pistol-whip/issues/new/choose).

## Contributing

Fixes, improvements and translations are welcome. Please read the [contributing guide](https://github.com/pigeon-studios-uk/.github/blob/main/CONTRIBUTING.md) first, and open a feature request before working on anything big.

## Licence

Pigeon No Pistol Whip is free to use under the **[Pigeon Studios Free Licence](LICENSE.md)**.

- ✅ Use it on any number of servers, including monetised ones
- ✅ Change it for your own servers
- ✅ Show it in videos and streams
- ❌ Don't reupload, share or mirror the files; link to this repository instead
- ❌ Don't sell it, bundle it in packs, or put it behind escrow
- ❌ Don't remove the credits

This summary isn't the licence; [LICENSE.md](LICENSE.md) is. Third-party notices are in [NOTICE.md](NOTICE.md).

## Credits

Made by [Pigeon Studios](https://pigeonstudios.co.uk).

<sub>Not affiliated with or endorsed by Rockstar Games, Take-Two Interactive or Cfx.re.</sub>
