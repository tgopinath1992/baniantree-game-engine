# BanianTree Engine

Shared systems for BanianTree Games, as one Godot 4.7 addon: `addons/bt_engine`.

| Part | What it does |
|---|---|
| `core/` | Number text, economy maths, wallet, levelled purchases, automation, inventory, crafting, stats, missions, achievements, offline time, saves |
| `services/` | Settings and accessibility, languages, sound, vibration, analytics hook, monetization hook |
| `ui/` | Touch-friendly buttons, cards, bars, font weights |
| `testing/` | Small test runner used by every game |
| `tools/` | Project checks and cloud build setup |

Analytics and monetization are hooks only. They send nothing and show nothing by default.

## How games use it

Each game keeps its own copy, pinned in `engine.lock`. To move a game to another version:

    tools/sync_engine.sh v0.1.0

CI fails if a game's copy was edited by hand, and a new engine version never reaches a game by itself.

Games also call the workflows here (`game-ci.yml`, `game-release.yml`) at a fixed tag.

## Work on the engine

    godot --headless --path . --import
    godot --headless --path . -s tests/run_tests.gd

Then update `VERSION` in `bt.gd` and `CHANGELOG.md`, merge to `main`, and tag it.
