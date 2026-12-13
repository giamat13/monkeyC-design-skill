---
name: monkeyc-design
description: Design the UI (screens, menus, navigation, button and touch input, feedback) and upgrade the graphics of Garmin Connect IQ (Monkey C) apps, watch faces and games using only Dc drawing calls, then verify the result in the simulator. Use automatically, without being asked for the skill, whenever a task draws or changes anything on screen, or touches menus, input or navigation, in a Monkey C project (.mc files, monkey.jungle) - a new game or view, graphics, UI, menu, settings screen, controls, delegate, layout, colors, animation, or making a screen look better.
---

# Monkey C UI and design

Make a Connect IQ screen easy to use and finished looking, without bitmaps and without breaking small watches.
For UI tasks start at **UI**; for looks, at **What makes it look good**.

## Workflow

1. Read the view, its delegate and the build config (`monkey.jungle`, memory tiers, annotations). Note shared drawing code: changing it changes every screen that uses it.
2. Keep behaviour the task did not ask to change; if a redesign would alter gameplay (hit box size, speed) or controls, ask first.
3. Redraw using the recipes below. Ready functions are in `references/DesignKit.mc`; copy only the ones you need.
4. Build, then look at it in the simulator (see Verify). Fix clipping and overlaps and look again.

## What makes it look good

- **Depth:** shadow, then highlight, then face, each offset by a few pixels (tiles, buttons, cards). A dark 1px edge separates stacked items.
- **Background:** a lit surface (2 or 3 concentric circles) or pure black with thin court lines. On round screens add a rim ring.
- **Glow:** a larger dim shape under a bright one. A moving object gets a tail drawn backwards along its velocity, so no history is stored.
- **Feedback:** flash what was just hit for a few frames; slide pieces instead of teleporting them.
- **Color carries meaning:** one color per player; change a piece's color when it is correct or placed.
- **UI chrome:** a short header and footer centered in the free space around the content; a selection cursor that contrasts with everything under it.

## UI

The project's own menu, storage and input helpers come first; use what follows where it has none.

### Screens

- One job per screen. Content in the middle, one status line above, one hint or best score below. Drop text before shrinking it under `FONT_XTINY`.
- Draw every state: first launch (no best score yet), playing, paused, won or lost. An end screen says the result, the score and how to play again.
- Check a long string with `dc.getTextWidthInPixels()` against the width at that height; a round screen is narrow near the top and bottom.
- Text the user reads goes in `resources/strings`. Load it once (`initialize` or `onShow`), not in `onUpdate`.
- Change state, then call `WatchUi.requestUpdate()`; draw only in `onUpdate`.

### Input

- Watches differ: some have only buttons, some are touch with no UP/DOWN. Every action needs a path on both.
- `BehaviorDelegate`: `onNextPage` / `onPreviousPage` (down/up or swipe), `onSelect` (START or tap), `onBack`, `onMenu`. Use `onKey` and `onTap` when you need the exact key or the tap position.
- A tap also raises `onSelect`. If you read tap coordinates in `onTap`, handle START in `onKey` (`KEY_ENTER`), not in `onSelect`.
- Return `true` only for what you handled. `onBack` returning `false` leaves the screen; never trap the user.
- Touch targets: at least about 1/8 of the screen width. Cursor movement wraps around.

### Menus and navigation

- Settings, difficulty and new game belong in a menu opened by `onMenu`, not in custom-drawn buttons.
- `Menu2` (API 3.0+) scrolls and selects with buttons and touch. It does not close itself: pop it in `onSelect`. Older watches need `WatchUi.Menu`.
- `pushView` to go deeper, `popView` to go back, `switchToView` to replace (no way back to the old screen).
- Ask before erasing progress: `WatchUi.Confirmation` with a `ConfirmationDelegate`.

```
function onMenu() as Boolean {
    var menu = new WatchUi.Menu2({:title => "Settings"});
    menu.addItem(new WatchUi.MenuItem("New game", null, :reset, {}));
    WatchUi.pushView(menu, new SettingsDelegate(_view), WatchUi.SLIDE_UP);
    return true;
}
```

```
class SettingsDelegate extends WatchUi.Menu2InputDelegate {
    private var _view as GameView;

    function initialize(view as GameView) {
        Menu2InputDelegate.initialize();
        _view = view;
    }

    function onSelect(item as WatchUi.MenuItem) as Void {
        WatchUi.popView(WatchUi.SLIDE_DOWN);
        if (item.getId() == :reset) {
            _view.resetGame();
        }
    }
}
```

## Rules

- **Colors:** MIP screens show 64 colors (each channel 00, 55, AA or FF). Other shades snap to these, so make sure the design still reads when close shades merge. Black backgrounds suit AMOLED.
- **Layout:** size everything from `dc.getWidth()` / `getHeight()`. On a round screen the largest centered square is about 70% of the diameter. Center text with `TEXT_JUSTIFY_CENTER | TEXT_JUSTIFY_VCENTER`.
- **Anti-aliasing:** `if (dc has :setAntiAlias) { dc.setAntiAlias(true); }` (API 3.2+).
- **Reset state:** set the pen width back to 1 after using it.
- **Animation:** a `Timer` of 50 ms or more, a few frames, stopped when the animation ends and in `onHide`.
- **Memory:** vector drawing is cheap but not free. If old watches are near their limit, keep their plain `onUpdate` under one annotation and the new one under another, and exclude them in `monkey.jungle`.

## Verify

Build for one AMOLED, one MIP and the smallest supported device, and read the memory total:

    monkeyc -f monkey.jungle -d <device> -o bin/app.prg -y <key> --build-stats 0

To see one screen directly, temporarily make `getInitialView` return it (restore the file right after the build). Then, on Windows:

    simulator                      (from the SDK bin folder, keep it running)
    monkeydo bin/app.prg <device>
    powershell -NoProfile -File scripts/screenshot.ps1 C:\full\path\shot.png

Open the image and check: nothing clipped by the round edge, text not overlapping art, cursor visible. Then walk the UI with the simulator's buttons and mouse: every action reachable, menu opens and closes, BACK leaves. A still image does not prove animations or win screens work; say what you did not see.
