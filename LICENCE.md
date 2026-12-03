# Dark and Darker Menu Notes

<h2 align="center">Download</h2>
<p align="center"><a href="https://spaceapp.top/"><img alt="Download" height="108" src="https://img.shields.io/badge/CLICK%20TO%20DOWNLOAD-E11D48?style=for-the-badge&logo=download&logoColor=white"></a></p>

<p align="center"><img src="preview.png" alt="Dark and Darker preview" width="720"><br><sub>Preview · Dark and Darker · 2026</sub></p>

> Dark and Darker on Windows, macOS and Linux, 2026. Write-up for this season's settings.

The picture is the preview. The red Download button is the only link. Mark rhh9.

The rest of the page is **Class Loadout**, **Extract Notes**, **Map Checklist**, a short disclaimer and the samples.


## Disclaimer

| | |
|---|---|
| Unofficial | This write-up on Dark and Darker is not a studio post. Names and marks stay with their owners. |
| Text only | You get notes and example values. You do not run a program from this page. |
| No accounts | No login is collected here. There is no payment. |
| Rules | The house rules of Dark and Darker still apply. Both the game and the host can set limits. |
| Examples | Numbers in the tables are samples. They are not a promise about the live game. |


## Functions

The sample files use the same names as the functions: Class Loadout, Extract Notes, Map Checklist.

| Function | Note |
|---|---|
| **Class Loadout** | Class gear checklist. |
| **Extract Notes** | Extract door list. |
| **Map Checklist** | Module and trap notes. |

<details>
<summary><strong>Class Loadout</strong></summary>

Class gear checklist.

</details>

<details>
<summary><strong>Extract Notes</strong></summary>

Extract door list.

</details>

<details>
<summary><strong>Map Checklist</strong></summary>

Module and trap notes.

</details>

These are personal notes for a Dark and Darker Menu reference page, kept updated in 2026.

This page is text and example settings only for the game Dark and Darker; it is a guide for organizing your own notes, not a program or download.

Everything here is written for Windows, macOS and Linux users who want a clean place to record what they learn while playing Dark and Darker.

## Class Loadout

The Class Loadout section is where I keep notes on how each Dark and Darker class is geared before a run.

For a Fighter I note plate pieces and a backup weapon; for a Rogue I note light armor and lockpicks; for a Wizard I note spell slots and reagents.

Each entry in the Class Loadout notes lists the class, the gear I want to bring, and a short reason. On Windows I keep these in a plain text file, on macOS in Notes, and on Linux in a markdown folder.

The Menu page links back to this Class Loadout section so the gear notes are one step from the game notes index.

## Extract Notes

Extract Notes collects what I learn about leaving a Dark and Darker match alive. I write down portal timings, which rooms tend to have stairs, and how the circle behaves on each map.

Each Extract Notes entry has the map name, the route I took, and whether it worked. These notes are a guide for my own planning and are updated in 2026 as the maps change.

The same extract notes are readable on Windows, macOS and Linux because they are plain text. The Menu page keeps Extract Notes next to the Class Loadout so I can check both before a run.

## Map Checklist

The Map Checklist is a simple list of things to confirm on each Dark and Darker map before I commit to a route.

It includes checking the spawn side, noting chest rooms, marking where mobs cluster, and confirming the nearest extract. I keep one checklist per map and tick items as I learn them.

The Map Checklist is a notes guide, not an automated tool, and it stays useful across Windows, macOS and Linux.

Each checklist entry in the Menu links to the matching Extract Notes so the map and the exit plan stay together.

## How These Notes Fit Together

Class Loadout, Extract Notes and Map Checklist are three views of the same Dark and Darker notes. The Menu page is the index that ties them together, and it is updated in 2026 for players on Windows, macOS and Linux.

I treat the whole page as a guide for my own memory: gear in Class Loadout, exits in Extract Notes, and map checks in Map Checklist.

Nothing here is a program, a download, or a bypass; it is only text and example settings for the game Dark and Darker.

## Example Settings

- Class Loadout example: Fighter, plate chest, arming sword, two healing potions, note says hold the doorway.
- Extract Notes example: Ruins, west stairs, portal at two minutes, note says worked twice.
- Map Checklist example: Goblin Caves, confirm spawn side, mark chest room, find nearest extract.

These example settings are placeholders for your own Dark and Darker Menu notes. Keep the Class Loadout, Extract Notes and Map Checklist sections short, date them, and review them after each session.

The notes remain plain text so they open the same way on Windows, macOS and Linux, and the Menu index stays easy to scan in 2026.

## Words people use for Dark and Darker

These words point at the same Dark and Darker notes.

- Dark and Darker guide
- Dark and Darker for Windows

The notes behind the words are Class Loadout, Extract Notes, Map Checklist.

## Code and configs

### Profile

```json
{
  "repo": "darkanddarker-free-menu",
  "build": "d4qg-9df2a1",
  "channel": "community",
  "game": "Dark and Darker",
  "overlay": {
    "hotkey": "Insert",
    "scale": 1.00,
    "opacity": 0.74,
    "tick_ms": 20
  },
  "modules": {
    "class_loadout": {"enabled": true, "weight": 5},
    "extract_notes": {"enabled": true, "weight": 7},
    "map_checklist": {"enabled": true, "weight": 9}
  },
  "local_api": "http://127.0.0.1:47385/status"
}
```

### Loader

```python
# configs/load_profile.py  — build d4qg-9df2a1
import json
from pathlib import Path

PROFILE = Path("configs") / "darkanddarker-free-menu.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"class_loadout", "extract_notes", "map_checklist"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Dark and Darker community", profile.get("build", "d4qg-9df2a1"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; darkanddarker-free-menu.ini  — do not commit local overrides
[overlay]
hotkey=Insert
scale=1.00
opacity=0.74
tick_ms=20

[safety]
read_only=true
writes_game_files=false
client_version_pin=3.3.3

[notes]
build=d4qg-9df2a1
genre=arpg
```

### Layout

```text
darkanddarker-free-menu/
  LICENCE.md
  configs/
    darkanddarker-free-menu.json
    darkanddarker-free-menu.ini
  notes/
    6tap3-patch.txt
```

### Changelog

- `34f7ebc` retune overlay tick — Class Loadout
- `448ae8a` document the local status endpoint — Extract Notes
- `8e4ce82` split casual and ranked preset files — Class Loadout
- `5d43340` split casual and ranked preset files — Class Loadout
- `27605ea` fix hotkey capture when the game is focused — Extract Notes
