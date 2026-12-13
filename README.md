# monkeyC-design-skill

A [Claude Code](https://claude.com/claude-code) skill that upgrades the graphics and UI of Garmin Connect IQ (Monkey C) screens. Vector drawing only, no image assets.

| Solitaire | 15 Puzzle | Pong |
|---|---|---|
| ![Solitaire](images/solitaire.png) | ![15 Puzzle](images/slidepuzzle.png) | ![Pong](images/pong.png) |

## Install

    git clone https://github.com/GIAMAT13/monkeyC-design-skill ~/.claude/skills/monkeyc-design

## Use

Ask Claude Code something like "make this game screen look better", or run `/monkeyc-design`.

## Contents

- `SKILL.md`: workflow, design recipes and platform rules
- `references/DesignKit.mc`: ready-to-copy drawing functions
- `scripts/screenshot.ps1`: captures the simulator window (Windows)

Requires the Connect IQ SDK and a developer key. Not affiliated with Garmin.

## License

MIT
