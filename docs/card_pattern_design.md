# Wallet Card Patterns — Design Document

Two `CustomPainter` patterns to replace `wallet_card_pattern.png`.
Both render as white strokes/fills at low opacity over the card gradient.

---

## Integration point

```dart
// wallet_card_carousel.dart ~line 182
Positioned.fill(
  child: CustomPaint(
    painter: AxumPatternPainter(),   // or LalibelaPatternPainter()
    // replaces Image.asset(..., opacity: 0.30)
  ),
),
```

The painter is `RepaintBoundary`-friendly and `shouldRepaint → false` since it
is pure geometry with no animation.

---

## Pattern 1 — Axum (Aksumite Stele)

### Reference
The Axum stelae are carved to resemble multi-storey buildings.
Each "storey" consists of:
1. A **beam band** — a thick horizontal bar running edge-to-edge
2. **Monkey heads** — round beam-end circles that sit proud of the band at
   regular intervals, like a row of rivets
3. A **false-window panel** — a rectangular frame below each monkey head,
   representing a recessed window in the stone

### Tile geometry

```
Tile: 28 × 36  (portrait — taller than wide so windows have room)

  y=0  ┌──────────────────────────┐
       │░░░░░░░░░░░░░░░░░░░░░░░░░░│  ← beam band  (h = 4)
  y=4  │          ●               │  ← monkey head circle c=(14,4) r=3.5
       │                          │
       │  ┌──────────────────┐    │  ← false window rect
       │  │                  │    │    inset: l=5 r=5 t=9 b=6
       │  │                  │    │
       │  │                  │    │
       │  └──────────────────┘    │
  y=30 │                          │
       │░░░░░░░░░░░░░░░░░░░░░░░░░░│  ← beam band  (h = 4, shared with
  y=34 └──────────────────────────┘    next tile's top beam via tileH=34)
```

Key measurements (all in logical px, design width 390):

| Element           | Value              |
|-------------------|--------------------|
| tileW             | 28                 |
| tileH             | 34                 |
| beamH             | 4                  |
| monkeyHead center | (tileW/2, beamH/2) |
| monkeyHead radius | 3.5                |
| windowInsetH      | 5  (left & right)  |
| windowTop         | beamH + 5          |
| windowBottom      | tileH - beamH - 4  |
| windowCornerR     | 2                  |

### Rendering rules

- **Beam band**: filled rect, full tile width, `Paint.style = fill`
- **Monkey head**: filled circle, centered on top edge of beam band
- **False window**: stroked rounded-rect, `strokeWidth = 1`, no fill
- All paint color: `Colors.white`, opacity handled by painter's `Paint.color`
- Global opacity: `0.18` (lower than the PNG's 0.30 — geometry is crisper)

### How it tiles

```
28px repeat horizontally (one monkey head + one window per column)
34px repeat vertically   (one storey)

Across a 390dp card:  390/28 ≈ 13.9  → ~14 columns
Card height ~220dp:   220/34 ≈  6.5  → ~6–7 rows
```

---

## Pattern 2 — Lalibela (Rock-Hewn Church Window Lattice)

### Reference
The church windows at Lalibela (esp. Bete Maryam) are carved equal-armed
crosses where arms meet at the tile edge — so tiling them produces a
continuous lattice of cross-shaped channels separated by small square voids
in each corner.

### Tile geometry

```
Tile: 20 × 20  (square — cross is perfectly symmetrical)

armWidth = tileSize / 3  →  ≈ 6.67, round to 7

  0   7   13  20
  ┌───┬───────┬───┐  0
  │   │███████│   │
  │   │███████│   │
  ├───┤███████├───┤  7
  │███████████████│
  │███████████████│
  ├───┤███████├───┤  13
  │   │███████│   │
  │   │███████│   │
  └───┴───────┴───┘  20

  ████ = cross arm (filled)
  void corners = 7×7 squares (empty)
```

The cross path has 12 vertices (clockwise from top-left of top arm):

```
(a, 0) → (b, 0) → (b, a) → (tileW, a) →
(tileW, b) → (b, b) → (b, tileH) → (a, tileH) →
(a, b) → (0, b) → (0, a) → (a, a) → close

where a = (tileW - armW) / 2
      b = (tileW + armW) / 2
```

### Rendering rules

- **Cross shape**: `Path` using the 12 vertices above, `Paint.style = stroke`
- `strokeWidth = 0.9` — hairline-ish, keeps it subtle
- The stroke is centered on the path edge, so arm channels appear `armW - 0.9` wide
- Paint color: `Colors.white`
- Global opacity: `0.22`

**Alternative fill mode** (bolder look):
- `Paint.style = fill` fills the cross arms solid
- Opacity drops to `0.12` to compensate for the larger white area

Recommendation: **stroke** for dark card themes, **fill** for mid-tone themes.

### How it tiles

```
20px repeat both axes

Across 390dp card:  390/20 = 19.5 → ~19 full crosses + partial
Card height ~220dp: 220/20 = 11   → 11 rows
```

---

## Painter class structure

```dart
// One shared base, two subclasses
abstract class _CardPatternPainter extends CustomPainter {
  const _CardPatternPainter(this.color, this.opacity);
  final Color color;
  final double opacity;

  void paintTile(Canvas canvas, Size tileSize);  // override in each

  @override
  void paint(Canvas canvas, Size size) {
    final tileW = tileSize.width;
    final tileH = tileSize.height;
    final cols = (size.width  / tileW).ceil() + 1;
    final rows = (size.height / tileH).ceil() + 1;

    for (var row = 0; row < rows; row++) {
      for (var col = 0; col < cols; col++) {
        canvas.save();
        canvas.translate(col * tileW, row * tileH);
        paintTile(canvas, tileSize);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(_CardPatternPainter old) =>
      old.color != color || old.opacity != opacity;
}

class AxumPatternPainter   extends _CardPatternPainter { ... }
class LalibelaPatternPainter extends _CardPatternPainter { ... }
```

---

## Open questions before coding

1. **Axum monkey head** — should the circle be **hollow** (stroke) or **solid**
   (fill)? Solid reads better at small sizes. Hollow is more faithful to
   beam-end cavities. → Suggest: solid.

2. **Lalibela arm width** — `tileSize/3` gives a bold lattice. `tileSize/4`
   is finer. Which weight suits the card better?
   → Suggest: `/3` for fill mode, `/4` for stroke mode.

3. **Tile size scaling** — should tile sizes use `dp` (fixed) or scale with
   `flutter_screenutil` `.r`? Since `CustomPainter` receives physical `Size`,
   using `.r` requires passing scaled values from the widget layer.
   → Suggest: pass `tileSize` as a constructor param computed with `.r`
   at widget build time, keep painter pure.

4. **Which pattern per card theme?**
   - Dark navy card (physical) → Axum (architectural, bold)
   - Mid-tone card (virtual)   → Lalibela (delicate lattice)
   - Or use the same pattern on both with different opacity.

---

## Decision needed

Review the geometry above and confirm:
- Tile sizes feel right
- Opacity values (0.18 Axum / 0.22 Lalibela) vs current 0.30 PNG
- Stroke vs fill preference for Lalibela
- Which card gets which pattern (or same for both)

Then implementation is a single file, ~120 lines.
