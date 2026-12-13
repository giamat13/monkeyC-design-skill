import Toybox.Graphics;
import Toybox.Lang;

// Drawing recipes. Colors are 0xRRGGBB; sizes come from the caller.
module DesignKit {

    // Surface lit from the middle.
    function drawFelt(dc as Graphics.Dc) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        dc.setColor(0x005500, 0x005500);
        dc.clear();
        dc.setColor(0x08602A, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx, cy, dc.getWidth() * 2 / 5);
        dc.setColor(0x107034, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(cx, cy, dc.getWidth() / 4);
    }

    // Two-tone ring along the edge of a round screen.
    function drawRim(dc as Graphics.Dc, outer as Number, inner as Number) as Void {
        var cx = dc.getWidth() / 2;
        var cy = dc.getHeight() / 2;
        var rim = dc.getWidth() / 40 + 1;
        dc.setPenWidth(rim);
        dc.setColor(outer, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, cx - rim / 2);
        dc.setPenWidth(2);
        dc.setColor(inner, Graphics.COLOR_TRANSPARENT);
        dc.drawCircle(cx, cy, cx - rim);
        dc.setPenWidth(1);
    }

    // Raised square tile: shadow, highlight, face.
    function drawTile(dc as Graphics.Dc, x as Number, y as Number, size as Number,
            shadow as Number, light as Number, face as Number) as Void {
        var r = size / 6;
        var lift = size / 14 + 1;
        dc.setColor(shadow, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x, y, size, size, r);
        dc.setColor(light, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x, y, size - lift, size - lift, r);
        dc.setColor(face, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x + lift / 2, y + lift / 2, size - lift * 3 / 2, size - lift * 3 / 2, r);
    }

    // Bar with a soft glow around it.
    function drawGlowBar(dc as Graphics.Dc, x as Number, y as Number, w as Number, h as Number,
            color as Number, glow as Number) as Void {
        dc.setColor(glow, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x - 3, y - 3, w + 6, h + 6, 6);
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.fillRoundedRectangle(x, y, w, h, 3);
    }

    // Ball with a tail; vx, vy are its movement per frame.
    function drawComet(dc as Graphics.Dc, x as Float, y as Float, vx as Float, vy as Float, r as Number,
            tail as Number, color as Number, core as Number) as Void {
        dc.setColor(tail, Graphics.COLOR_TRANSPARENT);
        for (var i = 3; i > 0; i--) {
            dc.fillCircle((x - vx * i * 1.5).toNumber(), (y - vy * i * 1.5).toNumber(), r - i);
        }
        dc.setColor(color, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x.toNumber(), y.toNumber(), r);
        dc.setColor(core, Graphics.COLOR_TRANSPARENT);
        dc.fillCircle(x.toNumber(), y.toNumber(), r / 2);
    }

}
