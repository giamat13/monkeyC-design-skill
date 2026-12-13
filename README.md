# monkeyC-design-skill

A [Claude Code](https://claude.com/claude-code) skill for the UI and graphics of Garmin Connect IQ (Monkey C) screens: menus, navigation, button and touch input, and drawing. Vector drawing only, no image assets.

| Solitaire | 15 Puzzle | Pong |
|---|---|---|
| ![Solitaire](images/solitaire.png) | ![15 Puzzle](images/slidepuzzle.png) | ![Pong](images/pong.png) |

## Install

    git clone https://github.com/GIAMAT13/monkeyC-design-skill ~/.claude/skills/monkeyc-design

## Use

Ask Claude Code something like "make this game screen look better" or "add a settings menu", or run `/monkeyc-design`.

## Contents

- `SKILL.md`: workflow, UI rules, design recipes and platform rules
- `references/DesignKit.mc`: ready-to-copy drawing functions
- `scripts/screenshot.ps1`: captures the simulator window (Windows)

Requires the Connect IQ SDK and a developer key. Not affiliated with Garmin.

## License

MIT
