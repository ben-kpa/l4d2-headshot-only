# L4D2 Headshot Only Zombies

A SourceMod plugin for Left 4 Dead 2 that makes common infected only killable by headshots.

## Features

- Common infected can **only** be killed by headshots (body shots do nothing)
- Tanks and special infected (Hunter, Smoker, Boomer, etc.) take normal damage
- Fire, explosions, and melee still work normally
- Announces headshot-only rules to all players on round start and when new players join
- Toggle on/off in-game

## Requirements

- [Metamod:Source](https://www.sourcemm.net/downloads.php?branch=stable) (Windows, L4D2)
- [SourceMod](https://www.sourcemod.net/downloads.php?branch=stable) (Windows, L4D2)
- L4D2 must be launched with `-insecure` (see Step 4 below)

## Installation (Step by Step)

### 1. Install Metamod:Source
- Download from [Metamod:Source](https://www.sourcemm.net/downloads.php?branch=stable) (get the **Windows** version)
- Extract the zip file
- Copy the `addons` folder into your L4D2 game folder:
  `Steam\steamapps\common\Left 4 Dead 2\left4dead2\`
- Click "Yes" to merge when prompted

### 2. Install SourceMod
- Download from [SourceMod](https://www.sourcemod.net/downloads.php?branch=stable) (get the **Windows** version)
- Extract the zip file
- Copy the `addons` and `cfg` folders into the same `left4dead2\` folder
- Click "Yes" to merge when prompted

### 3. Install the Plugin
- Download `headshot_only.smx` from the [Releases page](https://github.com/ben-kpa/l4d2-headshot-only/releases/latest)
- Place it in: `left4dead2\addons\sourcemod\plugins\`

### 4. Set Launch Options
- Open Steam, right-click **Left 4 Dead 2** > **Properties**
- In **Launch Options**, add: `-insecure`
- **Note:** This prevents joining VAC-secured servers. Remove it when you want to play on official servers.

### 5. Play
- Start L4D2 and host a game
- The plugin loads automatically - headshot-only mode is ON by default

## Console Commands

| Command | Access | Description |
|---------|--------|-------------|
| `sm_headshot` | Admin | Toggle headshot-only mode on/off |
| `sm_headshot_status` | Anyone | Check if mode is enabled |
| `sm_headshot_only 0/1` | Console | Enable/disable via ConVar |

## Compiling from Source

1. Go to [SourceMod Online Compiler](https://spider.limetech.io/)
2. Paste the contents of `headshot_only.sp`
3. Click Compile and download the `.smx` file

## Config

After first run, a config file is created at:
`left4dead2/cfg/sourcemod/headshot_only.cfg`

Set `sm_headshot_only "0"` to disable by default.

## Disabling / Enabling the Plugin

You don't need to delete the plugin to disable it.

**To disable:** Move `headshot_only.smx` from `plugins\` to `plugins\disabled\`:
```
left4dead2\addons\sourcemod\plugins\disabled\headshot_only.smx
```

**To enable:** Move it back to `plugins\`:
```
left4dead2\addons\sourcemod\plugins\headshot_only.smx
```

Restart the game after moving the file.

## Playing on Official Servers

This plugin requires the `-insecure` launch option, which prevents you from joining VAC-secured servers. To play on official servers again:

1. Right-click **Left 4 Dead 2** in Steam > **Properties**
2. Remove `-insecure` from Launch Options
3. Restart the game
