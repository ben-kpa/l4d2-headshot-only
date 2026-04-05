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

## Installation

1. Install Metamod:Source and SourceMod to your `left4dead2/` folder
2. Copy `headshot_only.smx` to `left4dead2/addons/sourcemod/plugins/`
3. Start L4D2 and host a game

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
