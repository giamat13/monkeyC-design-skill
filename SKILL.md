---
name: monkeyc-design
description: Upgrade the graphics and UI of Garmin Connect IQ (Monkey C) apps, watch faces and games using only Dc drawing calls, then verify the result in the simulator. Use automatically, without being asked for the skill, whenever a task draws or changes anything on screen in a Monkey C project (.mc files, monkey.jungle) - a new game or view, graphics, UI, layout, colors, animation, or making a screen look better.
---

# Monkey C design

Make a Connect IQ screen look finished without bitmaps and without breaking small watches.

## Workflow

1. Read the view, its delegate and the build config (`monkey.jungle`, memory tiers, annotations). Note shared drawing code: changing it changes every screen that uses it.
2. Keep behaviour. Change drawing and layout only; if a change would alter gameplay (hit box size, speed), ask first.
3. Redraw using the recipes below. Ready functions are in `references/DesignKit.mc`; copy only the ones you need.
4. Build, then look at it in the simulator (see Verify). Fix clipping and overlaps and look again.

## What makes it look good

- **Depth:** shadow, then highlight, then face, each offset by a few pixels (tiles, buttons, cards). A dark 1px edge separates stacked items.
- **Background:** a lit surface (2 or 3 concentric circles) or pure black with thin court lines. On round screens add a rim ring.
- **Glow:** a larger dim shape under a bright one. A moving object gets a tail drawn backwards along its velocity, so no history is stored.
- **Feedback:** flash what was just hit for a few frames; slide pieces instead of teleporting them.
- **Color carries meaning:** one color per player; change a piece's color when it is correct or placed.
- **UI:** a short header and footer centered in the free space around the content; a selection cursor that contrasts with everything under it.

## Rules

- **Colors:** MIP screens show 64 colors (each channel 00, 55, AA or FF). Other shades snap to these, so make sure the design still reads when close shades merge. Black backgrounds suit AMOLED.
- **Layout:** size everything from `dc.getWidth()` / `getHeight()`. On a round screen the largest centered square is about 70% of the diameter. Center text with `TEXT_JUSTIFY_CENTER | TEXT_JUSTIFY_VCENTER`.
- **Anti-aliasing:** `if (dc has :setAntiAlias) { dc.setAntiAlias(true); }` (API 3.2+).
- **Reset state:** set the pen width back to 1 after using it.
- **Animation:** a `Timer` of 50 ms or more, a few frames, stopped when the animation ends and in `onHide`.
- **Buttons:** every screen that works with touch must also work with keys, with a visible cursor.
- **Memory:** vector drawing is cheap but not free. If old watches are near their limit, keep their plain `onUpdate` under one annotation and the new one under another, and exclude them in `monkey.jungle`.

## Verify

Build for one AMOLED, one MIP and the smallest supported device, and read the memory total:

    monkeyc -f monkey.jungle -d <device> -o bin/app.prg -y <key> --build-stats 0

To see one screen directly, temporarily make `getInitialView` return it (restore the file right after the build). Then, on Windows:

    simulator                      (from the SDK bin folder, keep it running)
    monkeydo bin/app.prg <device>
    powershell -NoProfile -File scripts/screenshot.ps1 C:\full\path\shot.png

Open the image and check: nothing clipped by the round edge, text not overlapping art, cursor visible. A still image does not prove animations or win screens work; say what you did not see.
